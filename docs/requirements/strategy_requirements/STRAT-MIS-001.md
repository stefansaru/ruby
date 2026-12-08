---
tags: Mission, Monetisation, PlayerRespect
status: Partial
strategic_sources: [VisionMissionValues.md, Monetisation.md, TargetAudience.md]
---

# STRAT-MIS-001 — Fair Monetisation Without Ads: Paid Once, Everything Open

**Status:** ⚠️ Partial (rewritten 2026-12-08; rewritten 2026-11-25 as "Free to Try, One Purchase"; written 2026-11-24 as "Free to Play, Fair Monetisation")

> Until 2026-11-24 this requirement said the game was free, with a banner and an opt-in rewarded video for hint coins. The owner ruled on 2026-11-25 that the game carries no ads; from then until 2026-12-08 it asked for a free download with the tutorial and easy packs free and one in-app purchase for the rest (APP-PAY-001 to 003, retired 2026-12-08). The owner ruled on 2026-12-07 that the game is paid once at the store: "the game is paid once at the beginning. This is not a free game."

## Intent
Intrusive ads are the genre's second-ranked complaint, and 43% of puzzle players say they quit over too many ads. A player gated from a logic puzzle leaves. The audience already pays for puzzles: the book that made the genre lists at about $19.

## Requirement
The game shows no advertising of any kind and links no ad SDK. It is bought once at the store (USD 3.49 on Google Play, owner 2026-12-07), and then everything in it is open: every mode, level and lesson, and new random cases without limit. Nothing is sold inside the game: no in-app purchase, no subscription, no energy, no keys, no timers, no coin packs.

## Strategic Sources
- [VisionMissionValues.md](../../strategy/VisionMissionValues.md)
- [Monetisation.md](../../strategy/Monetisation.md)
- [TargetAudience.md](../../strategy/TargetAudience.md)

## Acceptance Criteria
- [x] No ad and no ad SDK exists in the app (no ad package in `pubspec.yaml`, 2026-12-08)
- [x] The Play Console app is created as Paid (owner, 2026-12-07)
- [x] The owner has set the price: USD 3.49 (2026-12-07)
- [x] Every case of every mode opens with nothing else to buy (`test/screens/unlock_test.dart`, APP-GAM-009)
- [ ] The store listing declares "Contains ads: no" and "In-app purchases: no" at release

## Evidence / Current State
No ad code and no billing code exist; every pack is open. The app is listed as Paid in the Play Console, with internal testing (docs/process/Releases.md); not released.

## Related Requirements
- [APP-GAM-009](../app_requirements/gam/APP-GAM-009.md) — Case Selection Without Gates
- [STRAT-VAL-002](STRAT-VAL-002.md) — Respect: No Gates, No Nags
- Retired 2026-12-08 with the in-app purchase: [APP-PAY-001](../app_requirements/pay/APP-PAY-001.md), [APP-PAY-002](../app_requirements/pay/APP-PAY-002.md), [APP-PAY-003](../app_requirements/pay/APP-PAY-003.md)
- Retired with the ads: [APP-ADS-001](../app_requirements/ads/APP-ADS-001.md), [APP-ADS-002](../app_requirements/ads/APP-ADS-002.md), [APP-ADS-003](../app_requirements/ads/APP-ADS-003.md), [APP-GAM-007](../app_requirements/gam/APP-GAM-007.md)
