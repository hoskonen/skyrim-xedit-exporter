{
  OWL Integration JSON Exporter v3

  Read-only xEdit script for exporting WEAP, LVLI, and COBJ records from
  selected plugins, groups, or records. This script does not create patch
  records.
}

unit UserScript;

var
  Output: TStringList;
  WeaponsOutput: TStringList;
  LeveledListsOutput: TStringList;
  ConstructibleObjectsOutput: TStringList;
  SeenRecords: TStringList;
  WeaponCount: Integer;
  LeveledListCount: Integer;
  ConstructibleObjectCount: Integer;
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

function LeveledListFlagsRawJson(const listRecord: IInterface): String;
var
  flagsRaw: Integer;
begin
  flagsRaw := GetElementNativeValues(listRecord, 'LVLF');
  Result := IntToStr(flagsRaw);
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
    '"flagsRaw":' + LeveledListFlagsRawJson(listRecord) + ',' +
    '"flags":[],' +
    '"entries":' + LeveledListEntriesJson(listRecord) +
    '}';

  if LeveledListCount > 0 then
    LeveledListsOutput.Add(',');

  LeveledListsOutput.Add(recordJson);
  Inc(LeveledListCount);
end;

function ConstructibleObjectIngredientJson(const ingredient: IInterface): String;
var
  referencedRecord: IInterface;
begin
  referencedRecord := LinksTo(ElementByPath(ingredient, 'CNTO\Item'));

  Result :=
    '    {' +
    '"count":' + JsonNumberOrNull(GetElementEditValues(ingredient, 'CNTO\Count')) + ',' +
    '"reference":' + RefJson(referencedRecord) +
    '}';
end;

function ConstructibleObjectIngredientsJson(const constructibleObject: IInterface): String;
var
  items, ingredient: IInterface;
  i, ingredientCount: Integer;
begin
  Result := '[';
  ingredientCount := 0;

  items := ElementByPath(constructibleObject, 'Items');
  if not Assigned(items) then begin
    Result := Result + ']';
    Exit;
  end;

  for i := 0 to ElementCount(items) - 1 do begin
    ingredient := ElementByIndex(items, i);
    if ingredientCount > 0 then
      Result := Result + ',';

    Result := Result + ConstructibleObjectIngredientJson(ingredient);
    Inc(ingredientCount);
  end;

  Result := Result + ']';
end;

function ConditionParameterReferenceJson(const condition: IInterface; const path: String): String;
var
  parameterElement, referencedRecord: IInterface;
begin
  parameterElement := ElementByPath(condition, path);
  if not Assigned(parameterElement) then begin
    Result := 'null';
    Exit;
  end;

  referencedRecord := LinksTo(parameterElement);
  Result := RefJson(referencedRecord);
end;

function ConstructibleObjectConditionJson(const condition: IInterface): String;
begin
  Result :=
    '    {' +
    '"function":' + JsonStringOrNull(GetElementEditValues(condition, 'CTDA\Function')) + ',' +
    '"comparisonValue":' + JsonNumberOrNull(GetElementEditValues(condition, 'CTDA\Comparison Value')) + ',' +
    '"parameter1":' + JsonStringOrNull(GetElementEditValues(condition, 'CTDA\Parameter #1')) + ',' +
    '"parameter1Reference":' + ConditionParameterReferenceJson(condition, 'CTDA\Parameter #1') + ',' +
    '"parameter2":' + JsonStringOrNull(GetElementEditValues(condition, 'CTDA\Parameter #2')) + ',' +
    '"parameter2Reference":' + ConditionParameterReferenceJson(condition, 'CTDA\Parameter #2') +
    '}';
end;

function ConstructibleObjectConditionsJson(const constructibleObject: IInterface): String;
var
  conditions, condition: IInterface;
  i, conditionCount: Integer;
begin
  Result := '[';
  conditionCount := 0;

  conditions := ElementByPath(constructibleObject, 'Conditions');
  if not Assigned(conditions) then begin
    Result := Result + ']';
    Exit;
  end;

  for i := 0 to ElementCount(conditions) - 1 do begin
    condition := ElementByIndex(conditions, i);
    if conditionCount > 0 then
      Result := Result + ',';

    Result := Result + ConstructibleObjectConditionJson(condition);
    Inc(conditionCount);
  end;

  Result := Result + ']';
end;

procedure ExportConstructibleObject(const constructibleObject: IInterface);
var
  key, pluginName, recordJson: String;
begin
  key := Signature(constructibleObject) + '|' + RecordKey(constructibleObject);
  if SeenRecords.IndexOf(key) <> -1 then
    Exit;

  SeenRecords.Add(key);
  pluginName := GetFileName(GetFile(constructibleObject));

  if FirstPluginName = '' then
    FirstPluginName := pluginName;

  recordJson :=
    '  {' +
    '"plugin":' + JsonString(pluginName) + ',' +
    '"localFormId":' + JsonString(LocalFormID(constructibleObject)) + ',' +
    '"signature":' + JsonString(Signature(constructibleObject)) + ',' +
    '"editorId":' + JsonStringOrNull(EditorID(constructibleObject)) + ',' +
    '"createdObject":' + LinkedRefJson(constructibleObject, 'CNAM') + ',' +
    '"createdCount":' + JsonNumberOrNull(GetElementEditValues(constructibleObject, 'NAM1')) + ',' +
    '"workbenchKeyword":' + LinkedRefJson(constructibleObject, 'BNAM') + ',' +
    '"ingredients":' + ConstructibleObjectIngredientsJson(constructibleObject) + ',' +
    '"conditions":' + ConstructibleObjectConditionsJson(constructibleObject) +
    '}';

  if ConstructibleObjectCount > 0 then
    ConstructibleObjectsOutput.Add(',');

  ConstructibleObjectsOutput.Add(recordJson);
  Inc(ConstructibleObjectCount);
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

  if Signature(element) = 'COBJ' then begin
    ExportConstructibleObject(element);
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
  ConstructibleObjectsOutput := TStringList.Create;
  SeenRecords := TStringList.Create;
  SeenRecords.Sorted := True;
  SeenRecords.Duplicates := dupIgnore;

  WeaponCount := 0;
  LeveledListCount := 0;
  ConstructibleObjectCount := 0;
  FirstPluginName := '';

  AddMessage('OWL Integration JSON Exporter v3 initialized.');
  AddMessage('This script is read-only and exports WEAP/LVLI/COBJ records only.');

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
  Output.Add('  ],');
  Output.Add('  "constructibleObjects":[');
  Output.AddStrings(ConstructibleObjectsOutput);
  Output.Add('  ]');
  Output.Add('}');

  outputName := 'OWL_Export_' + SanitizeFileName(baseName) + '.json';
  outputPath := ProgramPath + 'Edit Scripts\' + outputName;

  Output.SaveToFile(outputPath);

  AddMessage('Exported WEAP records: ' + IntToStr(WeaponCount));
  AddMessage('Exported LVLI records: ' + IntToStr(LeveledListCount));
  AddMessage('Exported COBJ records: ' + IntToStr(ConstructibleObjectCount));
  AddMessage('Wrote JSON: ' + outputPath);

  Output.Free;
  WeaponsOutput.Free;
  LeveledListsOutput.Free;
  ConstructibleObjectsOutput.Free;
  SeenRecords.Free;

  Result := 0;
end;

end.
