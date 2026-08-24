{
  OWL Weapon Pool JSON Exporter

  Read-only xEdit script for exporting Open World Loot weapon LVLI pools.
  This script exports LVLI records owned by the selected plugin whose EditorID
  starts with OWL_Weapon_.
}

unit UserScript;

var
  Output: TStringList;
  PoolsOutput: TStringList;
  SeenRecords: TStringList;
  PoolCount: Integer;
  FirstPluginName: String;
  ValidationIronWarAxe: Boolean;
  ValidationSteelWarAxe: Boolean;
  ValidationError: Boolean;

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

function LeveledListFlagsRawJson(const listRecord: IInterface): String;
var
  flagsRaw: Integer;
begin
  flagsRaw := GetElementNativeValues(listRecord, 'LVLF');
  Result := IntToStr(flagsRaw);
end;

function EditorIdPartAfterPrefix(const editorId: String): String;
begin
  Result := '';
  if Pos('OWL_Weapon_', editorId) = 1 then
    Result := Copy(editorId, 12, Length(editorId));
end;

function PartBeforeUnderscore(const s: String): String;
var
  underscorePos: Integer;
begin
  underscorePos := Pos('_', s);
  if underscorePos > 0 then
    Result := Copy(s, 1, underscorePos - 1)
  else
    Result := '';
end;

function PartAfterUnderscore(const s: String): String;
var
  underscorePos: Integer;
begin
  underscorePos := Pos('_', s);
  if underscorePos > 0 then
    Result := Copy(s, underscorePos + 1, Length(s))
  else
    Result := '';
end;

function NormalizedMaterialJson(const editorId: String): String;
var
  tail, materialName, typeName: String;
begin
  tail := EditorIdPartAfterPrefix(editorId);
  materialName := PartBeforeUnderscore(tail);
  typeName := PartAfterUnderscore(tail);

  if (materialName <> '') and (typeName <> '') then
    Result := JsonString(materialName)
  else
    Result := 'null';
end;

function NormalizedTypeJson(const editorId: String): String;
var
  tail, materialName, typeName: String;
begin
  tail := EditorIdPartAfterPrefix(editorId);
  materialName := PartBeforeUnderscore(tail);
  typeName := PartAfterUnderscore(tail);

  if (materialName <> '') and (typeName <> '') then
    Result := JsonString(typeName)
  else
    Result := 'null';
end;

function IsWeaponPool(const listRecord: IInterface): Boolean;
begin
  Result := False;

  if Signature(listRecord) <> 'LVLI' then
    Exit;

  if Pos('OWL_Weapon_', EditorID(listRecord)) = 1 then
    Result := True;
end;

procedure CheckValidationTarget(const listRecord: IInterface);
var
  pluginName, localId, edid: String;
begin
  pluginName := GetFileName(GetFile(listRecord));
  localId := LocalFormID(listRecord);
  edid := EditorID(listRecord);

  if edid = 'OWL_Weapon_Iron_WarAxe' then begin
    if (pluginName = 'Open World Loot.esp') and (localId = '805') then
      ValidationIronWarAxe := True
    else begin
      ValidationError := True;
      AddMessage('VALIDATION ERROR: OWL_Weapon_Iron_WarAxe exported as ' + pluginName + '|' + localId + ', expected Open World Loot.esp|805');
    end;
  end;

  if edid = 'OWL_Weapon_Steel_WarAxe' then begin
    if (pluginName = 'Open World Loot.esp') and (localId = '81F') then
      ValidationSteelWarAxe := True
    else begin
      ValidationError := True;
      AddMessage('VALIDATION ERROR: OWL_Weapon_Steel_WarAxe exported as ' + pluginName + '|' + localId + ', expected Open World Loot.esp|81F');
    end;
  end;
end;

procedure ExportWeaponPool(const listRecord: IInterface);
var
  key, pluginName, edid, recordJson: String;
begin
  if not IsWeaponPool(listRecord) then
    Exit;

  key := RecordKey(listRecord);
  if SeenRecords.IndexOf(key) <> -1 then
    Exit;

  SeenRecords.Add(key);
  pluginName := GetFileName(GetFile(listRecord));
  edid := EditorID(listRecord);

  if FirstPluginName = '' then
    FirstPluginName := pluginName;

  CheckValidationTarget(listRecord);

  recordJson :=
    '  {' +
    '"plugin":' + JsonString(pluginName) + ',' +
    '"localFormId":' + JsonString(LocalFormID(listRecord)) + ',' +
    '"signature":' + JsonString(Signature(listRecord)) + ',' +
    '"editorId":' + JsonStringOrNull(edid) + ',' +
    '"name":' + JsonStringOrNull(GetElementEditValues(listRecord, 'FULL')) + ',' +
    '"chanceNone":' + JsonNumberOrNull(GetElementEditValues(listRecord, 'LVLD')) + ',' +
    '"flagsRaw":' + LeveledListFlagsRawJson(listRecord) + ',' +
    '"normalizedMaterial":' + NormalizedMaterialJson(edid) + ',' +
    '"normalizedType":' + NormalizedTypeJson(edid) + ',' +
    '"entries":' + LeveledListEntriesJson(listRecord) +
    '}';

  if PoolCount > 0 then
    PoolsOutput.Add(',');

  PoolsOutput.Add(recordJson);
  Inc(PoolCount);
end;

procedure ScanElement(const element: IInterface);
var
  i: Integer;
  child: IInterface;
begin
  if not Assigned(element) then
    Exit;

  if Signature(element) = 'LVLI' then begin
    ExportWeaponPool(element);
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
  PoolsOutput := TStringList.Create;
  SeenRecords := TStringList.Create;
  SeenRecords.Sorted := True;
  SeenRecords.Duplicates := dupIgnore;

  PoolCount := 0;
  FirstPluginName := '';
  ValidationIronWarAxe := False;
  ValidationSteelWarAxe := False;
  ValidationError := False;

  AddMessage('OWL Weapon Pool JSON Exporter initialized.');
  AddMessage('This script is read-only and exports OWL_Weapon_* LVLI records only.');

  Result := 0;
end;

function Process(e: IInterface): Integer;
begin
  ScanElement(e);
  Result := 0;
end;

function Finalize: Integer;
var
  outputPath, outputDir, pluginJson: String;
begin
  if FirstPluginName = '' then
    pluginJson := 'null'
  else
    pluginJson := JsonString(FirstPluginName);

  Output.Add('{');
  Output.Add('  "plugin":' + pluginJson + ',');
  Output.Add('  "scope":"OWL_Weapon_* LVLI records",');
  Output.Add('  "pools":[');
  Output.AddStrings(PoolsOutput);
  Output.Add('  ]');
  Output.Add('}');

  outputDir := ProgramPath + 'Edit Scripts\exports\OWL';
  ForceDirectories(outputDir);
  outputPath := outputDir + '\OWL_Weapon_Pools.json';

  if ValidationError then begin
    AddMessage('Export aborted because a validation target differed from documented project data.');
    Result := 1;
  end else if not ValidationIronWarAxe then begin
    AddMessage('Export aborted: OWL_Weapon_Iron_WarAxe was not found.');
    Result := 1;
  end else if not ValidationSteelWarAxe then begin
    AddMessage('Export aborted: OWL_Weapon_Steel_WarAxe was not found.');
    Result := 1;
  end else begin
    Output.SaveToFile(outputPath);
    AddMessage('Exported OWL weapon pools: ' + IntToStr(PoolCount));
    AddMessage('Wrote JSON: ' + outputPath);
    Result := 0;
  end;

  Output.Free;
  PoolsOutput.Free;
  SeenRecords.Free;
end;

end.
