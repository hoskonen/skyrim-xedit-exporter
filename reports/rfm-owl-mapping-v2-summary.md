# RFM OWL Generic Mapping Catalogue v2

Sources:

- RFM mapping v1: `reports/rfm-owl-mapping.json`
- RFM classification: `reports/rfm-classification-v4.json`
- OWL catalogue: `exports/OWL_Weapon_Pools.json`

This is a catalogue update only. No SkyPatcher INI, `filterByLLs`, `addToLLs`, runtime deployment data, plugin edits, or patch files were generated.

## Counts

- GENERIC processed: 142
- MAPPED: 140
- OWL_POOL_UNKNOWN: 0
- REVIEW_REQUIRED: 2
- UNSUPPORTED_TYPE: 0

## Counts By OWL Pool

- OWL_Weapon_Daedric_Dagger: 1
- OWL_Weapon_Daedric_WarAxe: 1
- OWL_Weapon_Dragonbone_Dagger: 1
- OWL_Weapon_Dragonbone_GreatSword: 2
- OWL_Weapon_Dragonbone_Sword: 4
- OWL_Weapon_Dwarven_BattleAxe: 1
- OWL_Weapon_Dwarven_Dagger: 1
- OWL_Weapon_Dwarven_Mace: 3
- OWL_Weapon_Dwarven_Sword: 1
- OWL_Weapon_Dwarven_Warhammer: 2
- OWL_Weapon_Ebony_BattleAxe: 1
- OWL_Weapon_Ebony_Dagger: 1
- OWL_Weapon_Ebony_GreatSword: 3
- OWL_Weapon_Ebony_Mace: 4
- OWL_Weapon_Ebony_Sword: 2
- OWL_Weapon_Ebony_WarAxe: 2
- OWL_Weapon_Elven_BattleAxe: 1
- OWL_Weapon_Elven_Dagger: 2
- OWL_Weapon_Elven_GreatSword: 3
- OWL_Weapon_Elven_Mace: 1
- OWL_Weapon_Elven_Sword: 9
- OWL_Weapon_Elven_WarAxe: 1
- OWL_Weapon_Glass_Dagger: 1
- OWL_Weapon_Glass_GreatSword: 1
- OWL_Weapon_Glass_Sword: 2
- OWL_Weapon_Iron_BattleAxe: 5
- OWL_Weapon_Iron_Dagger: 5
- OWL_Weapon_Iron_GreatSword: 1
- OWL_Weapon_Iron_Mace: 11
- OWL_Weapon_Iron_Sword: 2
- OWL_Weapon_Iron_WarAxe: 8
- OWL_Weapon_Iron_Warhammer: 2
- OWL_Weapon_Orcish_BattleAxe: 2
- OWL_Weapon_Orcish_GreatSword: 3
- OWL_Weapon_Orcish_Sword: 3
- OWL_Weapon_Orcish_WarAxe: 1
- OWL_Weapon_Steel_BattleAxe: 1
- OWL_Weapon_Steel_Dagger: 12
- OWL_Weapon_Steel_GreatSword: 10
- OWL_Weapon_Steel_Mace: 4
- OWL_Weapon_Steel_Sword: 17
- OWL_Weapon_Steel_WarAxe: 2

## Unexpected Unresolved Material/Type Pairs

- None

## Silver Records Held For Later Semantic Mapping

- RFM.esm|30F1E Steel Greatsword of the Watch (`aaa_Steel__Sword_26_Dozor_bastard_2h`): WeapTypeGreatsword
- RFM.esm|30F1D Steel Sword of the Watch (`aaa_Steel__Sword_26_Dozor_bastard_1h`): WeapTypeSword

## Verified Pool Regression Checks

- RFM.esm|147C36 Iron Valashka: MAPPED -> Open World Loot.esp|805 `OWL_Weapon_Iron_WarAxe`
- RFM.esm|26CDA Steel Warpick: MAPPED -> Open World Loot.esp|81F `OWL_Weapon_Steel_WarAxe`

## Spot Checks

- Iron / Sword: RFM.esm|1DFADD Iron Dussack Cutlass -> Open World Loot.esp|804 `OWL_Weapon_Iron_Sword`; ok=True
- Iron / Mace: RFM.esm|2C38AD Iron Six-Feathers Mace -> Open World Loot.esp|806 `OWL_Weapon_Iron_Mace`; ok=True
- Steel / Sword: RFM.esm|332F19 Brette -> Open World Loot.esp|81E `OWL_Weapon_Steel_Sword`; ok=True
- Elven / Sword: RFM.esm|379D60 Elven Saif -> Open World Loot.esp|82E `OWL_Weapon_Elven_Sword`; ok=True
- Ebony / Mace: RFM.esm|34C433 Ebony Pernach -> Open World Loot.esp|848 `OWL_Weapon_Ebony_Mace`; ok=True
- Dragonbone / Sword: RFM.esm|1797A Dragonbone Fancy Longsword -> Open World Loot.esp|856 `OWL_Weapon_Dragonbone_Sword`; ok=True

## Notes

- Joins use exact normalized material plus normalized type from `OWL_Weapon_Pools.json`.
- Explicit type aliases used: `Greatsword -> GreatSword`, `Battleaxe -> BattleAxe`.
- Silver remains `REVIEW_REQUIRED` because OWL uses `OWL_Weapon_Silver_1H`, `OWL_Weapon_Silver_2H`, and `OWL_Weapon_Silver_All` rather than per-type Sword/GreatSword pools.
- No OWL pool FormIDs were derived from naming patterns; mapped records copy plugin/local FormID directly from the OWL catalogue.
