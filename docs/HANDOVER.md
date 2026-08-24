Project: Skyrim OWL Integration Research

We are building a reusable workflow for integrating weapon/armor mods into Open World Loot (OWL) SkyPatcher Edition.

The first target mod is:

Reforging - To the Masses (Weapons Expansion)
Plugin: RFM.esm
Nexus: https://www.nexusmods.com/skyrimspecialedition/mods/49030

The goal is not to automatically patch RFM yet. The immediate goal is to understand and export enough structured information from RFM.esm that we can later classify each weapon into the appropriate OWL distribution context.

OWL uses small material/type leveled-list pools such as:

OWL_Weapon_Iron_WarAxe
OWL_Weapon_Steel_WarAxe
OWL_Weapon_Ebony_Dagger
...

Parent vanilla/OWL leveled lists then determine when and where those pools appear.

Example already verified in game:

RFM.esm|147C36
Iron Valashka
WeapMaterialIron
WeapTypeWarAxe

was added via SkyPatcher to:

Open World Loot.esp|805
OWL_Weapon_Iron_WarAxe

A freshly spawned low-level bandit received and equipped it. One appeared among ten spawned bandits.

Therefore this distribution chain has been experimentally verified:

RFM weapon
→ matching OWL material/type pool
→ OWL/vanilla parent leveled list
→ NPC inventory
→ NPC equips weapon

A second test used:

Steel Warpick
RFM.esm|26CDA
WeapMaterialSteel
WeapTypeWarAxe

Direct NPC injection into Skyrim.esm|39CFA worked and the bandit immediately equipped it.

Adding it to OWL_Weapon_Steel_WarAxe also patched successfully, but it did not appear during low-level bandit testing. This is currently believed to be a progression/tier-selection issue, not a SkyPatcher failure. Do not treat that hypothesis as proven.

Important design model

OWL appears to separate:

WHAT is the item?
→ material + weapon type

WHEN is its tier available?
→ parent leveled-list progression

WHERE should it appear?
→ generic / faction / boss / merchant / container / special context

Straightforward material variants may be suitable for generic OWL pools.

However, many RFM weapons are factional, regional, unusual, or special. Their material keyword alone is not sufficient evidence that they belong in generic distribution.

RFM itself contains many leveled lists and overrides vanilla leveled lists. Those existing lists are valuable evidence of the author's intended distribution.

Current roadmap
Build an xEdit exporter for RFM.
Export WEAP + LVLI + COBJ relationships.
Create/update AGENTS.md with OWL research rules.
Classify RFM weapons. Do not patch automatically.
Review classification and only then generate SkyPatcher mappings.
Later study Silverthorn Weaponry as a rare/special weapon case.
Test rarity mechanisms empirically.
Add verified rarity rules to AGENTS.md.
Later install a bandit overhaul.
Verify whether the established OWL distribution survives it.
Hard rules
Do not modify RFM.esm.
xEdit scripts are read-only/export-only unless explicitly told otherwise.
Never invent FormIDs.
Preserve plugin name and local FormID separately from runtime FormID.
Do not classify distribution from weapon names alone.
Use mechanical keywords/data for weapon type.
Material keywords are evidence for material tier, but do not prove generic distribution.
Existing RFM LVLI membership is important distribution evidence.
Ambiguous/faction/regional/special items must be marked for manual review.
Classification and patch generation are separate phases.
Do not generate SkyPatcher rules during the first exporter task.
First implementation task

Create a read-only xEdit Pascal script that exports WEAP records from a selected plugin, initially RFM.esm.

First version only. Do not add LVLI or COBJ export yet.

Export JSON containing at least:

plugin
localFormId
editorId
name
keywords
weaponType
material
animationType
damage
value
weight
enchantment/object effect if present

The exporter must not alter records.

Use the known records below to validate the output:

RFM.esm|147C36
Iron Valashka
expected:
  WeapMaterialIron
  WeapTypeWarAxe

RFM.esm|26CDA
Steel Warpick
expected:
  WeapMaterialSteel
  WeapTypeWarAxe

Keep the implementation small and reviewable. Do not proceed to LVLI/COBJ until the WEAP JSON has been tested against xEdit.