# APP-GAM-009 — Case Selection Without Gates

**Tags:** Gameplay, Progression
**Status:** ⚠️ Partial (written 2026-11-24; every case open and solved ticks saved since 2026-11-25; the unlock by order retired by the owner's ruling of 2026-12-01, "All open"; open: the purchase, which is not built)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

> Amended 2026-12-01 by the owner's ruling (multiple choice, "All open"): every case can be played in any order; the purchase decides what is free, not progress. The unlock by order this file asked for until then ("a case opens when the one before it in its pack is solved") is retired; its text is in [History.md](../../../History.md). *Why:* the draft has had every case open since 2026-11-25, a case that waits for another is a gate, and gates are what this requirement exists to keep out. Revised 2026-11-25: the one purchase is the only lock; until 2026-11-24 this file said no purchase locked a case. Which packs are free is a recommendation the owner has not yet confirmed (TODO 56, 57).

## Requirement
Cases are grouped by setting and tier. Every case can be played in any order. The one purchase (APP-PAY-001), with the price shown first (APP-PAY-003), decides what is free and what is not. Nothing else locks a case: no order, no ads, coins, keys, timers or energy, and no second purchase.

## Why
Any lock but the purchase is a gate, and gates are a quoted reason for leaving a competitor. The learning curve comes from the tiers and the lessons, listed easiest first, not from a lock (2026-12-01; until then this file said "Order gives a learning curve").

## Acceptance Criteria
- [ ] What the purchase unlocks is shown to the player (waits for the purchase; until 2026-12-01 this read "The unlock rule is shown to the player")
- [x] No case is locked by anything but the one purchase (today nothing is locked; until 2026-12-01 "but order and the one purchase"; `test/screens/unlock_test.dart`: every case of every pack, Christmas included, can be opened from the list)
- [ ] Every tutorial and easy case can be reached without paying
- [x] Progress is stored on the device and survives restart (`Progress.solved` through `PrefsStore`)

## Implementation
A case list exists in the draft and every pack is open (2026-11-25): no unlock by order (retired 2026-12-01), no purchase gate yet. Solved ticks are saved on the device (`lib/services/progress.dart`); a half-solved board is not (APP-GAM-012). Status corrected by the architecture audit of 2026-12-01.

## Related Tests
`test/screens/unlock_test.dart` (proposed by an auditor of 2026-12-01, written the same night): every row of every pack, and of the Christmas pack, answers a tap, and the last case of each opens.

## Related Requirements
- [STRAT-VAL-002](../../strategy_requirements/STRAT-VAL-002.md) — Respect: No Gates, No Nags
- [STRAT-MIS-001](../../strategy_requirements/STRAT-MIS-001.md) — Fair Monetisation Without Ads: Free to Try, One Purchase
- [APP-PAY-001](../../app_requirements/pay/APP-PAY-001.md) — One Purchase Unlocks Everything; No Ads Anywhere
- [APP-PAY-002](../../app_requirements/pay/APP-PAY-002.md) — The Free Part Is Fully Playable

## Related Docs
- [Levels.md](../../../Levels.md)
- [Monetisation.md](../../../strategy/Monetisation.md)
