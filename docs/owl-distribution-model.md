# OWL Distribution Model

This document describes the working model used by the OWL Integration Research project.

It is intended as reasoning guidance for classification and review.

It is not a complete specification of Open World Loot, and uncertain behavior must not be treated as verified merely because it appears here.

---

## Core model

For weapon integration, separate three questions:

### WHAT

What kind of item is this mechanically?

Examples:

- Iron War Axe
- Steel Sword
- Ebony Mace
- Nordic Battleaxe

Evidence may include:

- WEAP keywords
- weapon type
- material keyword
- animation type
- crafting recipe
- tempering recipe
- smithing perk requirements

For straightforward weapons, OWL material/type pools usually represent this layer.

Example:

`OWL_Weapon_Iron_WarAxe`

means approximately:

> an eligible Iron-tier weapon using the War Axe mechanical category.

---

## WHEN

When should the item become eligible to appear?

Do not infer this from the level of entries inside a small OWL material/type pool alone.

OWL frequently uses small material/type lists whose entries themselves are level 1.

Progression is controlled by parent leveled lists.

Therefore:

> An item being level 1 inside `OWL_Weapon_Ebony_Dagger` does not mean Ebony daggers globally appear at player level 1.

The parent list determines when the material/type pool becomes eligible.

This distinction is important when adding modded weapons to existing OWL pools.

If a weapon is correctly placed into an OWL material/type pool, OWL's parent list hierarchy can continue to control progression.

---

## WHERE

Where should the weapon appear?

Examples:

- generic bandits
- bandit bosses
- Dawnguard
- Silver Hand
- Forsworn
- Imperial soldiers
- Draugr
- regional groups
- merchants
- containers
- treasure
- special encounters

Mechanical material/type does not determine distribution context.

A Steel War Axe can still be:

- generic
- Dawnguard-specific
- Imperial-specific
- unique
- special
- regional

Therefore do not classify distribution solely from `WeapMaterialSteel` + `WeapTypeWarAxe`.

---

# Evidence hierarchy

Classification should combine multiple forms of evidence.

## 1. Mechanical keywords

Weapon type keywords are the strongest evidence for mechanical weapon category.

Examples:

- `WeapTypeSword`
- `WeapTypeWarAxe`
- `WeapTypeMace`
- `WeapTypeBattleaxe`
- `WeapTypeWarhammer`
- `WeapTypeGreatsword`
- `WeapTypeDagger`

Material keywords are strong evidence for material tier.

Examples:

- `WeapMaterialIron`
- `WeapMaterialSteel`
- `WeapMaterialElven`
- `WeapMaterialEbony`

DLC and unusual material keywords may use different naming schemes.

Example:

`DLC2WeaponMaterialNordic`

Do not assume the material parser has captured every valid material simply because the exported `material` field is null.

Inspect the complete keyword set.

---

## 2. Existing RFM leveled-list membership

RFM's own LVLI structure is distribution evidence.

It can indicate that an item belongs to:

- generic pools
- faction pools
- regional pools
- special pools
- nested reusable pools

Nested lists are particularly important.

Example conceptual structure:

Dawnguard list
  -> Dawnguard weapons
  -> Silver sub-list

This tells us more than weapon names alone.

Do not destroy or ignore existing RFM list semantics during classification.

---

## 3. COBJ relationships

Crafting and tempering recipes provide additional evidence.

Useful signals include:

- forge vs sharpening-wheel recipe
- required material
- smithing perk
- special crafting station
- faction-specific crafting conditions

COBJ evidence is particularly useful when a WEAP record lacks a conventional material keyword.

COBJ evidence may strengthen a material inference, but it does not automatically determine distribution context.

---

## 4. Faction and special-purpose keywords

Faction-specific keywords are strong evidence against generic distribution.

Example:

`DLC1DawnguardItem`

A weapon with:

- `WeapMaterialSteel`
- `WeapTypeWarAxe`
- `DLC1DawnguardItem`

should not automatically enter the generic OWL Steel War Axe pool.

Faction-specific LVLI membership further strengthens this interpretation.

---

## 5. Names and EditorIDs

Names and EditorIDs are supporting evidence only.

Examples such as:

- Dawnguard
- Forsworn
- Akaviri
- Imperial
- Hrothmund
- Khajiit

may suggest a distribution context, but they must not be the sole basis for classification.

Use them to corroborate structural evidence.

---

# Classification model

Current classification categories:

## GENERIC

A mechanically ordinary weapon that can reasonably participate in normal material/type distribution.

Typical evidence:

- clear mechanical type
- clear material tier
- no strong faction/special restriction
- generic RFM LVLI membership
- normal crafting progression

Example verified case:

`RFM.esm|147C36`

Iron Valashka

- `WeapMaterialIron`
- `WeapTypeWarAxe`
- candidate OWL pool: `OWL_Weapon_Iron_WarAxe`

This integration was verified in game.

---

## FACTION

Distribution appears intentionally associated with a faction.

Examples may include:

- Dawnguard
- Forsworn
- Imperial
- Silver Hand

Faction classification should be based on keywords and/or LVLI structure, not names alone.

---

## REGIONAL

The weapon appears intended for a geographic or cultural distribution context rather than generic Skyrim-wide distribution.

Requires evidence beyond naming where possible.

---

## SPECIAL

The weapon belongs to an unusual or deliberately constrained distribution pattern that is neither ordinary generic gear nor necessarily unique.

Examples could include:

- rare treasure pools
- special crafting groups
- boss-oriented pools
- unusual themed sets

---

## UNIQUE

The weapon appears intended to exist as a unique or effectively unique object.

Do not place UNIQUE items into normal generic material/type pools.

---

## REVIEW_REQUIRED

Use when the available evidence is conflicting, incomplete, or ambiguous.

Choosing `REVIEW_REQUIRED` is preferable to guessing.

---

# OWL mapping principles

Classification and mapping are separate stages.

A classification report may propose an OWL target, but it must not generate a patch automatically.

For a straightforward generic weapon:

WEAP
  -> determine mechanical material
  -> determine mechanical type
  -> map to matching OWL material/type pool
  -> allow OWL parent lists to control progression and distribution

Example:

`RFM.esm|147C36`

Iron Valashka

-> Iron
-> WarAxe
-> `OWL_Weapon_Iron_WarAxe`

This exact integration path has been verified in game.

---

# Verified runtime model

The following basic chain has been experimentally verified:

RFM weapon
  -> OWL material/type LVLI
  -> OWL/vanilla parent weapon LVLI
  -> NPC inventory
  -> actor equips weapon

Verified example:

`RFM.esm|147C36`

Iron Valashka

added to:

`OWL_Weapon_Iron_WarAxe`

The weapon subsequently appeared on a spawned low-level bandit.

This validates the basic generic integration strategy.

---

# Important non-example

Steel Warpick:

`RFM.esm|26CDA`

- `WeapMaterialSteel`
- `WeapTypeWarAxe`

Direct NPC SkyPatcher injection was verified.

Insertion into the OWL Steel War Axe pool was also confirmed by SkyPatcher logs.

However, appearance on low-level spawned bandits was not observed during the initial test.

Do not treat that failed observation as proof that the integration path is broken.

The likely explanation involves parent-list progression, but that remains an inference rather than an experimentally verified conclusion.

---

# Rarity

Rarity is not one field.

An item can become rare through combinations of:

- parent-list frequency
- level gating
- Chance None
- faction scope
- boss-only distribution
- treasure/container-only distribution
- nested rare lists
- weighting relative to common entries

Do not equate rarity only with `Chance None`.

Rarity behavior should be tested empirically before becoming a hard project rule.

---

# Separation of responsibilities

The intended long-term architecture is:

## Source mod

Defines:

- weapons
- keywords
- crafting
- original semantic distribution structures

## OWL

Controls:

- progression
- material/type pools
- distribution hierarchy

## SkyPatcher integration

Connects source-mod records into appropriate OWL or contextual distribution structures at runtime.

The integration project should preserve meaningful source-mod semantics rather than flattening every weapon into generic OWL pools.

---

# Research rule

When evidence disagrees:

1. preserve the raw evidence,
2. classify as `REVIEW_REQUIRED`,
3. investigate manually or experimentally,
4. only convert the conclusion into an AGENTS.md rule after it is verified.

The purpose of the classification system is not to eliminate human review.

It is to make human review focused and reproducible.