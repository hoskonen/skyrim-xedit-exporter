# RFM Generic SkyPatcher Patch Summary

Generated from `reports/rfm-owl-mapping-v2.json` plus the authoritative OWL catalogue at `exports/OWL_Weapon_Pools.json`.

No plugin files were modified. No faction, regional, special, review-required, vanilla LVLI, NPC, or outfit mappings were generated.

## Mapping v3

- GENERIC processed: 142
- MAPPED: 142
- REVIEW_REQUIRED: 0
- OWL_POOL_UNKNOWN: 0
- UNSUPPORTED_TYPE: 0

Silver finalization:

- `RFM.esm|30F1D` Steel Sword of the Watch -> `Open World Loot.esp|8F9` `OWL_Weapon_Silver_1H`
- `RFM.esm|30F1E` Steel Greatsword of the Watch -> `Open World Loot.esp|8FA` `OWL_Weapon_Silver_2H`
- `OWL_Weapon_Silver_All` was not used as a direct injection target.

## Patch Validation

- Generated directives: 142
- Unique RFM FormIDs: 142
- Every directive target exists in the OWL weapon-pool catalogue: yes
- Every source record has `mappingStatus=MAPPED`: yes
- No runtime/load-order-prefixed FormIDs used: yes

Required checks:

| Check | RFM record | OWL target | Result |
| --- | --- | --- | --- |
| Iron Valashka | `RFM.esm|147C36` | `Open World Loot.esp|805` `OWL_Weapon_Iron_WarAxe` | mapping yes, directive yes |
| Steel Warpick | `RFM.esm|26CDA` | `Open World Loot.esp|81F` `OWL_Weapon_Steel_WarAxe` | mapping yes, directive yes |
| Silver Sword of the Watch | `RFM.esm|30F1D` | `Open World Loot.esp|8F9` `OWL_Weapon_Silver_1H` | mapping yes, directive yes |
| Silver Greatsword of the Watch | `RFM.esm|30F1E` | `Open World Loot.esp|8FA` `OWL_Weapon_Silver_2H` | mapping yes, directive yes |

## Counts By OWL Pool

- `OWL_Weapon_Daedric_Dagger` (`Open World Loot.esp|84D`): 1
- `OWL_Weapon_Daedric_WarAxe` (`Open World Loot.esp|84F`): 1
- `OWL_Weapon_Dragonbone_Dagger` (`Open World Loot.esp|855`): 1
- `OWL_Weapon_Dragonbone_GreatSword` (`Open World Loot.esp|859`): 2
- `OWL_Weapon_Dragonbone_Sword` (`Open World Loot.esp|856`): 4
- `OWL_Weapon_Dwarven_BattleAxe` (`Open World Loot.esp|82A`): 1
- `OWL_Weapon_Dwarven_Dagger` (`Open World Loot.esp|825`): 1
- `OWL_Weapon_Dwarven_Mace` (`Open World Loot.esp|828`): 3
- `OWL_Weapon_Dwarven_Sword` (`Open World Loot.esp|826`): 1
- `OWL_Weapon_Dwarven_Warhammer` (`Open World Loot.esp|82B`): 2
- `OWL_Weapon_Ebony_BattleAxe` (`Open World Loot.esp|84A`): 1
- `OWL_Weapon_Ebony_Dagger` (`Open World Loot.esp|845`): 1
- `OWL_Weapon_Ebony_GreatSword` (`Open World Loot.esp|849`): 3
- `OWL_Weapon_Ebony_Mace` (`Open World Loot.esp|848`): 4
- `OWL_Weapon_Ebony_Sword` (`Open World Loot.esp|846`): 2
- `OWL_Weapon_Ebony_WarAxe` (`Open World Loot.esp|847`): 2
- `OWL_Weapon_Elven_BattleAxe` (`Open World Loot.esp|832`): 1
- `OWL_Weapon_Elven_Dagger` (`Open World Loot.esp|82D`): 2
- `OWL_Weapon_Elven_GreatSword` (`Open World Loot.esp|831`): 3
- `OWL_Weapon_Elven_Mace` (`Open World Loot.esp|830`): 1
- `OWL_Weapon_Elven_Sword` (`Open World Loot.esp|82E`): 9
- `OWL_Weapon_Elven_WarAxe` (`Open World Loot.esp|82F`): 1
- `OWL_Weapon_Glass_Dagger` (`Open World Loot.esp|83D`): 1
- `OWL_Weapon_Glass_GreatSword` (`Open World Loot.esp|841`): 1
- `OWL_Weapon_Glass_Sword` (`Open World Loot.esp|83E`): 2
- `OWL_Weapon_Iron_BattleAxe` (`Open World Loot.esp|808`): 5
- `OWL_Weapon_Iron_Dagger` (`Open World Loot.esp|803`): 5
- `OWL_Weapon_Iron_GreatSword` (`Open World Loot.esp|807`): 1
- `OWL_Weapon_Iron_Mace` (`Open World Loot.esp|806`): 11
- `OWL_Weapon_Iron_Sword` (`Open World Loot.esp|804`): 2
- `OWL_Weapon_Iron_WarAxe` (`Open World Loot.esp|805`): 8
- `OWL_Weapon_Iron_Warhammer` (`Open World Loot.esp|809`): 2
- `OWL_Weapon_Orcish_BattleAxe` (`Open World Loot.esp|83A`): 2
- `OWL_Weapon_Orcish_GreatSword` (`Open World Loot.esp|839`): 3
- `OWL_Weapon_Orcish_Sword` (`Open World Loot.esp|836`): 3
- `OWL_Weapon_Orcish_WarAxe` (`Open World Loot.esp|837`): 1
- `OWL_Weapon_Silver_1H` (`Open World Loot.esp|8F9`): 1
- `OWL_Weapon_Silver_2H` (`Open World Loot.esp|8FA`): 1
- `OWL_Weapon_Steel_BattleAxe` (`Open World Loot.esp|822`): 1
- `OWL_Weapon_Steel_Dagger` (`Open World Loot.esp|81D`): 12
- `OWL_Weapon_Steel_GreatSword` (`Open World Loot.esp|821`): 10
- `OWL_Weapon_Steel_Mace` (`Open World Loot.esp|820`): 4
- `OWL_Weapon_Steel_Sword` (`Open World Loot.esp|81E`): 17
- `OWL_Weapon_Steel_WarAxe` (`Open World Loot.esp|81F`): 2

## Outputs

- `reports/rfm-owl-mapping-v3.json`
- `patches/RFM/leveledlist.ini`
