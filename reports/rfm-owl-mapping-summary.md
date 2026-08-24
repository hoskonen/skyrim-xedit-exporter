# RFM OWL Generic Mapping Catalogue

Source: `reports/rfm-classification-v4.json`

This is a mapping catalogue only. It does not contain SkyPatcher directives, `filterByLLs`, `addToLLs`, runtime deployment data, or patch/plugin edits.

## Counts

- Total GENERIC weapons processed: 142
- MAPPED: 10
- OWL_POOL_UNKNOWN: 130
- UNSUPPORTED_TYPE: 0
- REVIEW_REQUIRED: 2

## Counts By OWL Pool

- OWL_Weapon_Iron_WarAxe: 8
- OWL_Weapon_Steel_WarAxe: 2

## Unresolved Material/Type Combinations

- Daedric / Dagger: 1 (OWL_POOL_UNKNOWN: 1)
- Daedric / WarAxe: 1 (OWL_POOL_UNKNOWN: 1)
- Dragonbone / Dagger: 1 (OWL_POOL_UNKNOWN: 1)
- Dragonbone / Greatsword: 2 (OWL_POOL_UNKNOWN: 2)
- Dragonbone / Sword: 4 (OWL_POOL_UNKNOWN: 4)
- Dwarven / Battleaxe: 1 (OWL_POOL_UNKNOWN: 1)
- Dwarven / Dagger: 1 (OWL_POOL_UNKNOWN: 1)
- Dwarven / Mace: 3 (OWL_POOL_UNKNOWN: 3)
- Dwarven / Sword: 1 (OWL_POOL_UNKNOWN: 1)
- Dwarven / Warhammer: 2 (OWL_POOL_UNKNOWN: 2)
- Ebony / Battleaxe: 1 (OWL_POOL_UNKNOWN: 1)
- Ebony / Dagger: 1 (OWL_POOL_UNKNOWN: 1)
- Ebony / Greatsword: 3 (OWL_POOL_UNKNOWN: 3)
- Ebony / Mace: 4 (OWL_POOL_UNKNOWN: 4)
- Ebony / Sword: 2 (OWL_POOL_UNKNOWN: 2)
- Ebony / WarAxe: 2 (OWL_POOL_UNKNOWN: 2)
- Elven / Battleaxe: 1 (OWL_POOL_UNKNOWN: 1)
- Elven / Dagger: 2 (OWL_POOL_UNKNOWN: 2)
- Elven / Greatsword: 3 (OWL_POOL_UNKNOWN: 3)
- Elven / Mace: 1 (OWL_POOL_UNKNOWN: 1)
- Elven / Sword: 9 (OWL_POOL_UNKNOWN: 9)
- Elven / WarAxe: 1 (OWL_POOL_UNKNOWN: 1)
- Glass / Dagger: 1 (OWL_POOL_UNKNOWN: 1)
- Glass / Greatsword: 1 (OWL_POOL_UNKNOWN: 1)
- Glass / Sword: 2 (OWL_POOL_UNKNOWN: 2)
- Iron / Battleaxe: 5 (OWL_POOL_UNKNOWN: 5)
- Iron / Dagger: 5 (OWL_POOL_UNKNOWN: 5)
- Iron / Greatsword: 1 (OWL_POOL_UNKNOWN: 1)
- Iron / Mace: 11 (OWL_POOL_UNKNOWN: 11)
- Iron / Sword: 2 (OWL_POOL_UNKNOWN: 2)
- Iron / Warhammer: 2 (OWL_POOL_UNKNOWN: 2)
- Orcish / Battleaxe: 2 (OWL_POOL_UNKNOWN: 2)
- Orcish / Greatsword: 3 (OWL_POOL_UNKNOWN: 3)
- Orcish / Sword: 3 (OWL_POOL_UNKNOWN: 3)
- Orcish / WarAxe: 1 (OWL_POOL_UNKNOWN: 1)
- Silver / Greatsword: 1 (REVIEW_REQUIRED: 1)
- Silver / Sword: 1 (REVIEW_REQUIRED: 1)
- Steel / Battleaxe: 1 (OWL_POOL_UNKNOWN: 1)
- Steel / Dagger: 12 (OWL_POOL_UNKNOWN: 12)
- Steel / Greatsword: 10 (OWL_POOL_UNKNOWN: 10)
- Steel / Mace: 4 (OWL_POOL_UNKNOWN: 4)
- Steel / Sword: 17 (OWL_POOL_UNKNOWN: 17)

## Regression Checks

- RFM.esm|147C36 Iron Valashka: MAPPED -> Open World Loot.esp|805 `OWL_Weapon_Iron_WarAxe`
- RFM.esm|26CDA Steel Warpick: MAPPED -> Open World Loot.esp|81F `OWL_Weapon_Steel_WarAxe`

## Notes

- `MAPPED` is intentionally limited to OWL pools with documented EditorID, plugin, and local FormID in project data.
- `OWL_POOL_UNKNOWN` means the RFM weapon is mechanically clear, but the matching OWL pool is not documented here yet.
- `REVIEW_REQUIRED` is used for generic Silver and any Draugr/DraugrHoned material if encountered, plus unverified material aliases.
- `UNSUPPORTED_TYPE` is reserved for generic records whose mechanical type is not one of Dagger, Sword, WarAxe, Mace, Greatsword, Battleaxe, or Warhammer.

## No Patch Output

No SkyPatcher INI files, OWL mappings file for runtime use, plugin edits, or patch files were generated.
