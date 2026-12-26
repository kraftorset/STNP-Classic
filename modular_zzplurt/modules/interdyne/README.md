# Interdyne Frontier Base

Ported from [Fluffy Frontier / FluffySTG at 49c054d](https://github.com/Fluffy-Frontier/FluffySTG/tree/49c054dd06fb1358faf97faa7b83bb017d94d583) for SPLURT at 634ade90c31. The upstream authors include the Fluffy Frontier, Nova Sector and /tg/station contributors. The anesthetic stand derives from [BeeStation PR 3753](https://github.com/BeeStation/BeeStation-Hornet/pull/3753). See the upstream README for licensing and exceptions. The port retains the repository code licenses (AGPLv3, with historical GPLv3 code) and [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) for assets unless otherwise indicated.

## Scope

* The 52 × 57 planetary facility is an always-place Lavaland ruin. DS-2 replaces the Lavaland Persistence overlay. Placement still needs a valid area during terrain generation.
* The cargo shuttle links interdyne_cargo_home on Lavaland to interdyne_cargo_away on DS-2.
* The budget, export pad, powerator, express orders and paychecks use INT_FRONTIER so that Persistence keeps its existing account. Research uses SPLURT's existing Interdyne techweb. Crew IDs use Syndicate access and the deck officer also has leader access.
* The cargo catalog uses SPLURT supply packs and the existing express interface. Print and link a beacon for deliveries. The second pad in cargo accepts personal bounties via a crew ID. The mining machine redeems mining vouchers.
* The Fluffy wardrobe, ID trims, DEC suit, RSX-8, guns and medical supplies use the upstream assets and local item systems. The respirator, hypovial and cyborg model selection use SPLURT parent types. The portable self-destruct device uses the local sound settings.

## Round checks

1. Build using SPLURT's usual build process and start a fresh round on a Lavaland map with space ruins enabled. Check the mapping log for the placement of Interdyne Pharmaceutics Frontier Base 3c76928.
2. Check four scientist, three miner, one officer and one cyborg spawn points. Verify the role ID, locker access, radio, officer privileges and cyborg laws.
3. Activate the 650 kW reactor. Test the R&D console, production machines and mining vendor.
4. Sell a crate via the export terminal. Compare the budget card and the express console, then order a medical kit via the beacon. Verify that the DS-2 balance has not changed. Insert a crew ID at the adjacent personal bounty console.
5. Check that the shuttle is docked at interdyne_cargo_home. Fly to DS-2, return and test the remote. Check the runtime log on departure and arrival.

The maps live under _maps/RandomRuins/LavaRuins/fluffy and _maps/shuttles/nova. All DM entry points are included in tgstation.dme. No changes to live server configuration are needed.

## STPP frontier contracts

These are personal rolls on the civilian console next to the export terminal. Insert the Interdyne ID and select a contract. A completed order produces a bounty cube. Deliver that cube through cargo for payment. The original fallback pool for basic requests remains available.

| ID | Contract | Delivery | Base credits before modifiers and cuts |
| --- | --- | --- | ---: |
| Miner | Frontier Archery Trial | One ashen bow, either local pattern | 2,000 |
| Miner | Rescue Cache | One bone axe | 2,000 |
| Miner | Core Sampling | One handheld diamond drill | 3,000 |
| Scientist or deck officer | Cold Chain | One empty cryostasis beaker | 1,200 |
| Scientist or deck officer | Field Sampling | One empty bluespace syringe | 1,200 |

For pill orders, put the individual items on the pad. Submissions may be split into batches. The pad stops at the specified quantity. Keep the delivery beacon on the floor or in hand for express purchases.

Adapted from the [BeeStation mining](https://github.com/BeeStation/BeeStation-Hornet/blob/66c5a9bae12c558a3f39b1c76c8e446148bd0ce5/code/modules/cargo/bounties/mining.dm) and [science](https://github.com/BeeStation/BeeStation-Hornet/blob/66c5a9bae12c558a3f39b1c76c8e446148bd0ce5/code/modules/cargo/bounties/science.dm) bounty concepts. STPP uses local item types, original descriptions, distinct role pools and local reward scaling.
