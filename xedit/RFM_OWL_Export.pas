{
  OWL Integration JSON Exporter v2

  Read-only xEdit script for exporting WEAP and LVLI records from selected
  plugins, groups, or records. This version intentionally does not export COBJ
  data and does not create patch records.
}

unit UserScript;

var
  Output: TStringList;
  WeaponsOutput: TStringList;
  LeveledListsOutput: TStringList;
  SeenRecords: TStringList;
  WeaponCount: Integer;
  LeveledListCount: Integer;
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

function JsonStringArrayFromCommaText(const s: String): String;
var
  remaining, item: String;
  commaPos, itemCount: Integer;
begin
  Result := '[';
  remaining := Trim(s);
  itemCount := 0;

  if (remaining = '') or (remaining = 'None') then begin
    Result := Result + ']';
    Exit;
  end;

  while remaining <> '' do begin
    commaPos := Pos(',', remaining);
    if commaPos > 0 then begin
      item := Trim(Copy(remaining, 1, commaPos - 1));
      remaining := Trim(Copy(remaining, commaPos + 1, Length(remaining)));
    end else begin
      item := Trim(remaining);
      remaining := '';
    end;

    if item <> '' then begin
      if itemCount > 0 then
        Result := Result + ',';
      Result := Result + JsonString(item);
      Inc(itemCount);
    end;
  end;

  Result := Result + ']';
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
  key := Signature(weapon) + '|' + RecordKey(weapon);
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

  if WeaponCount > 0 then
    WeaponsOutput.Add(',');

  WeaponsOutput.Add(recordJson);
  Inc(WeaponCount);
end;

function LeveledListEntryJson(const entry: IInterface): String;
var
  referencedRecord: IInterface;
begin
  referencedRecord := LinksTo(ElementByPath(entry, 'LVLO\Reference'));

  Result :=
    '    {' +
    '"level":' + JsonNumberOrNull(GetElementEditValues(entry, 'LVLO\Level')) + ',' +
    '"count":' + JsonNumberOrNull(GetElementEditValues(entry, 'LVLO\Count')) + ',' +
    '"reference":' + RefJson(referencedRecord) +
    '}';
end;

function LeveledListEntriesJson(const listRecord: IInterface): String;
var
  entries, entry: IInterface;
  i, entryCount: Integer;
begin
  Result := '[';
  entryCount := 0;

  entries := ElementByPath(listRecord, 'Leveled List Entries');
  if not Assigned(entries) then begin
    Result := Result + ']';
    Exit;
  end;

  for i := 0 to ElementCount(entries) - 1 do begin
    entry := ElementByIndex(entries, i);
    if entryCount > 0 then
      Result := Result + ',';

    Result := Result + LeveledListEntryJson(entry);
    Inc(entryCount);
  end;

  Result := Result + ']';
end;

procedure ExportLeveledList(const listRecord: IInterface);
var
  key, pluginName, recordJson: String;
begin
  key := Signature(listRecord) + '|' + RecordKey(listRecord);
  if SeenRecords.IndexOf(key) <> -1 then
    Exit;

  SeenRecords.Add(key);
  pluginName := GetFileName(GetFile(listRecord));

  if FirstPluginName = '' then
    FirstPluginName := pluginName;

  recordJson :=
    '  {' +
    '"plugin":' + JsonString(pluginName) + ',' +
    '"localFormId":' + JsonString(LocalFormID(listRecord)) + ',' +
    '"signature":' + JsonString(Signature(listRecord)) + ',' +
    '"editorId":' + JsonStringOrNull(EditorID(listRecord)) + ',' +
    '"name":' + JsonStringOrNull(GetElementEditValues(listRecord, 'FULL')) + ',' +
    '"chanceNone":' + JsonNumberOrNull(GetElementEditValues(listRecord, 'LVLD')) + ',' +
    '"flags":' + JsonStringArrayFromCommaText(GetElementEditValues(listRecord, 'LVLF')) + ',' +
    '"entries":' + LeveledListEntriesJson(listRecord) +
    '}';

  if LeveledListCount > 0 then
    LeveledListsOutput.Add(',');

  LeveledListsOutput.Add(recordJson);
  Inc(LeveledListCount);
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

  if Signature(element) = 'LVLI' then begin
    ExportLeveledList(element);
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
  WeaponsOutput := TStringList.Create;
  LeveledListsOutput := TStringList.Create;
  SeenRecords := TStringList.Create;
  SeenRecords.Sorted := True;
  SeenRecords.Duplicates := dupIgnore;

  WeaponCount := 0;
  LeveledListCount := 0;
  FirstPluginName := '';

  AddMessage('OWL Integration JSON Exporter v2 initialized.');
  AddMessage('This script is read-only and exports WEAP/LVLI records only.');

  Result := 0;
end;

function Process(e: IInterface): Integer;
begin
  ScanElement(e);
  Result := 0;
end;

function Finalize: Integer;
var
  outputPath, outputName, baseName, pluginJson: String;
begin
  if FirstPluginName = '' then
    baseName := 'Selected'
  else
    baseName := ChangeFileExt(FirstPluginName, '');

  if FirstPluginName = '' then
    pluginJson := 'null'
  else
    pluginJson := JsonString(FirstPluginName);

  Output.Add('{');
  Output.Add('  "plugin":' + pluginJson + ',');
  Output.Add('  "weapons":[');
  Output.AddStrings(WeaponsOutput);
  Output.Add('  ],');
  Output.Add('  "leveledLists":[');
  Output.AddStrings(LeveledListsOutput);
  Output.Add('  ]');
  Output.Add('}');

  outputName := 'OWL_Export_' + SanitizeFileName(baseName) + '.json';
  outputPath := ProgramPath + 'Edit Scripts\' + outputName;

  Output.SaveToFile(outputPath);

  AddMessage('Exported WEAP records: ' + IntToStr(WeaponCount));
  AddMessage('Exported LVLI records: ' + IntToStr(LeveledListCount));
  AddMessage('Wrote JSON: ' + outputPath);

  Output.Free;
  WeaponsOutput.Free;
  LeveledListsOutput.Free;
  SeenRecords.Free;

  Result := 0;
end;

end.
