{
  OWL WEAP JSON Exporter v1

  Read-only xEdit script for exporting WEAP records from selected plugins,
  groups, or records. This first version intentionally does not export LVLI
  or COBJ data and does not create patch records.
}

unit UserScript;

var
  Output: TStringList;
  SeenRecords: TStringList;
  ExportCount: Integer;
  FirstPluginName: String;

function JsonEscape(const s: String): String;
var
  i: Integer;
  ch: String;
begin
  Result := '';
  for i := 1 to Length(s) do begin
    ch := Copy(s, i, 1);
    if ch = '"' then
      Result := Result + '\"'
    else if ch = '\' then
      Result := Result + '\\'
    else if ch = #8 then
      Result := Result + '\b'
    else if ch = #9 then
      Result := Result + '\t'
    else if ch = #10 then
      Result := Result + '\n'
    else if ch = #12 then
      Result := Result + '\f'
    else if ch = #13 then
      Result := Result + '\r'
    else
      Result := Result + ch;
  end;
end;

function JsonString(const s: String): String;
begin
  Result := '"' + JsonEscape(s) + '"';
end;

function JsonStringOrNull(const s: String): String;
begin
  if s = '' then
    Result := 'null'
  else
    Result := JsonString(s);
end;

function JsonNumberOrNull(const s: String): String;
begin
  if s = '' then
    Result := 'null'
  else
    Result := s;
end;

function SanitizeFileName(const s: String): String;
var
  i: Integer;
  ch: String;
begin
  Result := '';
  for i := 1 to Length(s) do begin
    ch := Copy(s, i, 1);
    if (ch = '\') or (ch = '/') or (ch = ':') or (ch = '*') or
       (ch = '?') or (ch = '"') or (ch = '<') or (ch = '>') or
       (ch = '|') then
      Result := Result + '_'
    else
      Result := Result + ch;
  end;
end;

function LocalFormID(const e: IInterface): String;
var
  id: Integer;
begin
  id := FixedFormID(e) mod 16777216;
  Result := IntToHex(id, 1);
end;

function RecordKey(const e: IInterface): String;
begin
  Result := GetFileName(GetFile(e)) + '|' + LocalFormID(e);
end;

function RefJson(const e: IInterface): String;
begin
  if not Assigned(e) then begin
    Result := 'null';
    Exit;
  end;

  Result :=
    '{' +
    '"plugin":' + JsonString(GetFileName(GetFile(e))) + ',' +
    '"localFormId":' + JsonString(LocalFormID(e)) + ',' +
    '"signature":' + JsonString(Signature(e)) + ',' +
    '"editorId":' + JsonStringOrNull(EditorID(e)) + ',' +
    '"name":' + JsonStringOrNull(GetElementEditValues(e, 'FULL')) +
    '}';
end;

function LinkedRefJson(const container: IInterface; const path: String): String;
var
  elementRef: IInterface;
begin
  elementRef := LinksTo(ElementByPath(container, path));
  Result := RefJson(elementRef);
end;

function KeywordArrayJson(const weapon: IInterface; var weaponType, material: String): String;
var
  kwda, kw, linkedKeyword: IInterface;
  i: Integer;
  keywordEditorId: String;
begin
  Result := '[';
  weaponType := '';
  material := '';

  kwda := ElementByPath(weapon, 'KWDA');
  if not Assigned(kwda) then begin
    Result := Result + ']';
    Exit;
  end;

  for i := 0 to ElementCount(kwda) - 1 do begin
    kw := ElementByIndex(kwda, i);
    linkedKeyword := LinksTo(kw);
    if Assigned(linkedKeyword) then
      keywordEditorId := EditorID(linkedKeyword)
    else
      keywordEditorId := '';

    if i > 0 then
      Result := Result + ',';

    Result := Result + RefJson(linkedKeyword);

    if Pos('WeapType', keywordEditorId) = 1 then
      weaponType := keywordEditorId;

    if Pos('WeapMaterial', keywordEditorId) = 1 then
      material := keywordEditorId;
  end;

  Result := Result + ']';
end;

procedure ExportWeapon(const weapon: IInterface);
var
  key, weaponType, material, pluginName: String;
  recordJson: String;
begin
  key := RecordKey(weapon);
  if SeenRecords.IndexOf(key) <> -1 then
    Exit;

  SeenRecords.Add(key);
  pluginName := GetFileName(GetFile(weapon));

  if FirstPluginName = '' then
    FirstPluginName := pluginName;

  recordJson :=
    '  {' +
    '"plugin":' + JsonString(pluginName) + ',' +
    '"localFormId":' + JsonString(LocalFormID(weapon)) + ',' +
    '"signature":' + JsonString(Signature(weapon)) + ',' +
    '"editorId":' + JsonStringOrNull(EditorID(weapon)) + ',' +
    '"name":' + JsonStringOrNull(GetElementEditValues(weapon, 'FULL')) + ',' +
    '"keywords":' + KeywordArrayJson(weapon, weaponType, material) + ',' +
    '"weaponType":' + JsonStringOrNull(weaponType) + ',' +
    '"material":' + JsonStringOrNull(material) + ',' +
    '"animationType":' + JsonStringOrNull(GetElementEditValues(weapon, 'DNAM\Animation Type')) + ',' +
    '"damage":' + JsonNumberOrNull(GetElementEditValues(weapon, 'DATA\Damage')) + ',' +
    '"value":' + JsonNumberOrNull(GetElementEditValues(weapon, 'DATA\Value')) + ',' +
    '"weight":' + JsonNumberOrNull(GetElementEditValues(weapon, 'DATA\Weight')) + ',' +
    '"objectEffect":' + LinkedRefJson(weapon, 'EITM') + ',' +
    '"enchantmentAmount":' + JsonNumberOrNull(GetElementEditValues(weapon, 'EAMT')) +
    '}';

  if ExportCount > 0 then
    Output.Add(',');

  Output.Add(recordJson);
  Inc(ExportCount);
end;

procedure ScanElement(const element: IInterface);
var
  i: Integer;
  child: IInterface;
begin
  if not Assigned(element) then
    Exit;

  if Signature(element) = 'WEAP' then begin
    ExportWeapon(element);
    Exit;
  end;

  for i := 0 to ElementCount(element) - 1 do begin
    child := ElementByIndex(element, i);
    ScanElement(child);
  end;
end;

function Initialize: Integer;
begin
  Output := TStringList.Create;
  SeenRecords := TStringList.Create;
  SeenRecords.Sorted := True;
  SeenRecords.Duplicates := dupIgnore;

  ExportCount := 0;
  FirstPluginName := '';

  Output.Add('[');

  AddMessage('OWL WEAP JSON Exporter v1 initialized.');
  AddMessage('This script is read-only and exports WEAP records only.');

  Result := 0;
end;

function Process(e: IInterface): Integer;
begin
  ScanElement(e);
  Result := 0;
end;

function Finalize: Integer;
var
  outputPath, outputName, baseName: String;
begin
  Output.Add('');
  Output.Add(']');

  if FirstPluginName = '' then
    baseName := 'Selected'
  else
    baseName := ChangeFileExt(FirstPluginName, '');

  outputName := 'OWL_WEAP_Export_' + SanitizeFileName(baseName) + '.json';
  outputPath := ProgramPath + 'Edit Scripts\' + outputName;

  Output.SaveToFile(outputPath);

  AddMessage('Exported WEAP records: ' + IntToStr(ExportCount));
  AddMessage('Wrote JSON: ' + outputPath);

  Output.Free;
  SeenRecords.Free;

  Result := 0;
end;

end.
