# RFM Classification Summary v3

Source: `exports/OWL_Export_RFM.json`

## Model Change

v3 keeps the v2 identity-vs-consumer model, but adds a narrow rule for corroborated faction-exclusive consumer distribution. Contextual consumer lists remain secondary evidence unless they are strongly concentrated in one coherent context, independently corroborated by name/editorID/keyword/COBJ/source-family evidence, and not contradicted by substantial broad generic distribution.

## Counts By Classification

- FACTION: 94
- GENERIC: 116
- REGIONAL: 70
- REVIEW_REQUIRED: 9
- SPECIAL: 13

## v2 vs v3 Counts

- FACTION: v2 82 -> v3 94
- GENERIC: v2 128 -> v3 116
- REGIONAL: v2 70 -> v3 70
- REVIEW_REQUIRED: v2 9 -> v3 9
- SPECIAL: v2 13 -> v3 13

## v2 to v3 Transitions

- FACTION -> FACTION: 82
- GENERIC -> FACTION: 12
- GENERIC -> GENERIC: 116
- REGIONAL -> REGIONAL: 70
- REVIEW_REQUIRED -> REVIEW_REQUIRED: 9
- SPECIAL -> SPECIAL: 13

Changed records: 12

## Explicit Verification

- RFM.esm|20D3F5 Forsworn Bone Club: v2 GENERIC -> v3 FACTION / faction/forsworn; pool `None`
- RFM.esm|1DA9D8 Forsworn Stone Hammer: v2 GENERIC -> v3 FACTION / faction/forsworn; pool `None`
- RFM.esm|17A685 Forsworn Stone Spear: v2 GENERIC -> v3 FACTION / faction/forsworn; pool `None`
- RFM.esm|17A682 Forsworn Spear: v2 GENERIC -> v3 FACTION / faction/forsworn; pool `None`
- RFM.esm|17557D Forsworn Stone Knife: v2 GENERIC -> v3 FACTION / faction/forsworn; pool `None`
- RFM.esm|161151 Forsworn Makan: v2 GENERIC -> v3 FACTION / faction/forsworn; pool `None`
- RFM.esm|147C36 Iron Valashka: v2 GENERIC -> v3 GENERIC / generic/material-type; pool `OWL_Weapon_Iron_WarAxe`
- RFM.esm|26CDA Steel Warpick: v2 GENERIC -> v3 GENERIC / generic/material-type; pool `OWL_Weapon_Steel_WarAxe`
- RFM.esm|3AC778 Thief's Dagger: v2 GENERIC -> v3 GENERIC / generic/material-type; pool `None`
- RFM.esm|2E6FD2 Dawnguard Klevez: v2 FACTION -> v3 FACTION / faction/dawnguard; pool `None`

## Identity Context Groups Found

- faction/blades: 6 item(s). Examples: 33D124 Akaviri Kaiken, 272860 Akaviri Tanto, 26D759 Akaviri Shortsword, 387B Akaviri Wakizashi, 1D8B Akaviri Dai-Katana
- faction/dawnguard: 16 item(s). Examples: 2E6FD2 Dawnguard Klevez, 26354F Dawnguard Axe, 22180B Dawnguard Six-Feathers Great Mace, 22180A Dawnguard Six-Feathers Mace, 21C704 Dawnguard Battlestaff
- faction/draugr-dragon-priest: 43 item(s). Examples: 3004EB Ebony Klevez, 2F11E0 Ebony Ranseur, 2EC0D8 Ebony Mace-Axe, 226916 Nord Hero Goedendag, 226912 Ancient Nord Goedendag
- faction/forsworn: 12 item(s). Examples: 20D3F5 Forsworn Bone Club, 1DA9D8 Forsworn Stone Hammer, 17A685 Forsworn Stone Spear, 17A682 Forsworn Spear, 17557D Forsworn Stone Knife
- faction/imperial: 17 item(s). Examples: 35663D Imperial Spatovaklion, 356639 Imperial Vardukion, 323C0A Imperial Clava, 31EB05 Imperial Siderorabdion, 319A00 Imperial Ropalon
- regional/akaviri-yokudan: 20 item(s). Examples: 2AF4A1 Yokudan Great Cleaver, 2AA39B Yokudan Cleaver, 235C25 Khajiit Iron Saber, 133826 Iron Saber, E74FB Alik'r Knife
- regional/contextual: 25 item(s). Examples: 36594C Nordic Spiked Mace, 360847 Nordic Labrys Axe, 35B742 Nordic Six-Feathers Mace, 2C89B2 Nordic Kolben, 244F3F Wooden Cutlass
- regional/hrothmund-solstheim: 16 item(s). Examples: 2BE7A8 Hrothmund's Chekan Axe, 295F8F Hrothmund's Klevez, 290E8A Hrothmund's Goedendag, 290E86 Hrothmund's Pernach, 290E80 Hrothmund's Six-Feathers Great Mace
- regional/viking-blood-horker: 9 item(s). Examples: 30F16 Blood Horker Cutlass, 30F15 Blood Horker Short Sword, 30F14 Blood Horker Greatsword, 30F13 Blood Horker Longsword, 2BDFC Blood Horker Warhammer
- special/quest-or-crafting-gated: 13 item(s). Examples: D81E4 Imperial Sigil Dagger, 30F26 Bards College Stiletto, 30F25 Carved-Handle Dagger, 30F22 Nightingale Caster Polesword, 30F1F Dawnbreaker Caster Polesword

## REVIEW_REQUIRED Items

- RFM.esm|72D77 Worn Atmora Sword (`aaa_Steel__Sword_12_Konan_2h_Rusty`): insufficient structural evidence for automatic classification
- RFM.esm|4F5AE Broken Sword of the Undefeated (`aaa_Steel__GSW_05_BERSERK_01_2h_CUT`): insufficient structural evidence for automatic classification
- RFM.esm|30F27 Hidden Blade (`aaa_Zek__Sword_Wood_1h`): only broad RFM helper LVLI membership was found; insufficient structural evidence for automatic classification
- RFM.esm|30F12 Steel Jeweled Sword (`aaa_Steel__Sword_19_Dag_02_Tan_1h`): only broad RFM helper LVLI membership was found; insufficient structural evidence for automatic classification
- RFM.esm|2BDFD Steel Broad Spear (`aaa_Steel__Spear_02_MAC`): only broad RFM helper LVLI membership was found; insufficient structural evidence for automatic classification
- RFM.esm|2BDF3 Claymore of Fire-Hair (`aaa_Steel__GSW_08_Claymore_Red_2h`): insufficient structural evidence for automatic classification
- RFM.esm|2BDF2 Claymore of Razor-Ear (`aaa_Steel__GSW_07_Claymore_Green_2h`): insufficient structural evidence for automatic classification
- RFM.esm|26CC0 Iron Battle Pitchfork (`aaa_Iron__Spear_Forks`): only broad RFM helper LVLI membership was found; insufficient structural evidence for automatic classification
- RFM.esm|4345 Steel Spear (`aaa_Steel__Spear_01_GAX`): only broad RFM helper LVLI membership was found; insufficient structural evidence for automatic classification

## Counts By Material And Type

- DLC1WeapMaterialDragonbone / WeapTypeDagger: 1
- DLC1WeapMaterialDragonbone / WeapTypeGreatsword: 2
- DLC1WeapMaterialDragonbone / WeapTypeSword: 4
- DLC2WeaponMaterialNordic / WeapTypeBattleaxe: 6
- DLC2WeaponMaterialNordic / WeapTypeDagger: 5
- DLC2WeaponMaterialNordic / WeapTypeGreatsword: 4
- DLC2WeaponMaterialNordic / WeapTypeMace: 3
- DLC2WeaponMaterialNordic / WeapTypeStaff: 1
- DLC2WeaponMaterialNordic / WeapTypeSword: 2
- DLC2WeaponMaterialNordic / WeapTypeWarAxe: 9
- WeapMaterialDaedric / WeapTypeDagger: 1
- WeapMaterialDaedric / WeapTypeWarAxe: 1
- WeapMaterialDraugr / WeapTypeDagger: 6
- WeapMaterialDraugr / WeapTypeMace: 3
- WeapMaterialDraugr / WeapTypeSword: 1
- WeapMaterialDraugrHoned / WeapTypeGreatsword: 2
- WeapMaterialDraugrHoned / WeapTypeMace: 1
- WeapMaterialDraugrHoned / WeapTypeSword: 2
- WeapMaterialDwarven / WeapTypeBattleaxe: 1
- WeapMaterialDwarven / WeapTypeDagger: 1
- WeapMaterialDwarven / WeapTypeMace: 3
- WeapMaterialDwarven / WeapTypeSword: 1
- WeapMaterialDwarven / WeapTypeWarhammer: 2
- WeapMaterialEbony / WeapTypeBattleaxe: 1
- WeapMaterialEbony / WeapTypeDagger: 1
- WeapMaterialEbony / WeapTypeGreatsword: 6
- WeapMaterialEbony / WeapTypeMace: 4
- WeapMaterialEbony / WeapTypeSword: 2
- WeapMaterialEbony / WeapTypeWarAxe: 2
- WeapMaterialElven / WeapTypeBattleaxe: 1
- WeapMaterialElven / WeapTypeDagger: 2
- WeapMaterialElven / WeapTypeGreatsword: 3
- WeapMaterialElven / WeapTypeMace: 1
- WeapMaterialElven / WeapTypeSword: 9
- WeapMaterialElven / WeapTypeWarAxe: 1
- WeapMaterialGlass / WeapTypeDagger: 1
- WeapMaterialGlass / WeapTypeGreatsword: 1
- WeapMaterialGlass / WeapTypeSword: 2
- WeapMaterialImperial / WeapTypeDagger: 1
- WeapMaterialImperial / WeapTypeSword: 8
- WeapMaterialIron / WeapTypeBattleaxe: 5
- WeapMaterialIron / WeapTypeDagger: 8
- WeapMaterialIron / WeapTypeGreatsword: 1
- WeapMaterialIron / WeapTypeMace: 11
- WeapMaterialIron / WeapTypeSword: 4
- WeapMaterialIron / WeapTypeWarAxe: 8
- WeapMaterialIron / WeapTypeWarhammer: 2
- WeapMaterialOrcish / WeapTypeBattleaxe: 2
- WeapMaterialOrcish / WeapTypeGreatsword: 3
- WeapMaterialOrcish / WeapTypeSword: 3
- WeapMaterialOrcish / WeapTypeWarAxe: 1
- WeapMaterialSilver / WeapTypeDagger: 2
- WeapMaterialSilver / WeapTypeGreatsword: 7
- WeapMaterialSilver / WeapTypeSword: 4
- WeapMaterialSteel / WeapTypeBattleaxe: 2
- WeapMaterialSteel / WeapTypeDagger: 21
- WeapMaterialSteel / WeapTypeGreatsword: 18
- WeapMaterialSteel / WeapTypeMace: 11
- WeapMaterialSteel / WeapTypeStaff: 3
- WeapMaterialSteel / WeapTypeSword: 38
- WeapMaterialSteel / WeapTypeWarAxe: 15
- WeapMaterialSteel / WeapTypeWarhammer: 9
- WeapMaterialWood / WeapTypeBattleaxe: 1
- WeapMaterialWood / WeapTypeDagger: 2
- WeapMaterialWood / WeapTypeGreatsword: 1
- WeapMaterialWood / WeapTypeMace: 6
- WeapMaterialWood / WeapTypeStaff: 1
- WeapMaterialWood / WeapTypeSword: 2
- WeapMaterialWood / WeapTypeWarAxe: 2
- WeapMaterialWood / WeapTypeWarhammer: 1

## No Patch Output

No SkyPatcher rules, OWL mappings file, plugin edits, or patch files were generated.
