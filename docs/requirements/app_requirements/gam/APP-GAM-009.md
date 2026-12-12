# APP-GAM-009 — Case Selection Without Gates

**Tags:** Gameplay, Progression
**Status:** ⚠️ Partial (written 2026-11-24; every case open and solved ticks saved since 2026-11-25; the unlock by order retired by the owner's ruling of 2026-12-01, "All open"; the purchase retired 2026-12-08: the game is paid once at the store; open: grouping by setting, TODO 19)
**Checked by tests:** yes (a test whose name starts with the id; `test/requirements_test.dart`, 2026-12-01)
**NORM Sources:** (derived; no normative register exists yet)

> Amended 2026-12-08: the owner ruled on 2026-12-07 that the game is paid once at the store, with nothing sold inside it (Monetisation.md); so no purchase locks a case and nothing is free or paid inside the game (APP-PAY-001 to 003 retired). Until then this file said "The one purchase (APP-PAY-001), with the price shown first (APP-PAY-003), decides what is free and what is not".
>
> Amended 2026-12-01 by the owner's ruling (multiple choice, "All open"): every case can be played in any order; the purchase decides what is free, not progress. The unlock by order this file asked for until then ("a case opens when the one before it in its pack is solved") is retired; its text is in [History.md](../../../History.md). *Why:* the draft has had every case open since 2026-11-25, a case that waits for another is a gate, and gates are what this requirement exists to keep out. Revised 2026-11-25: the one purchase is the only lock; until 2026-11-24 this file said no purchase locked a case. Which packs are free is a recommendation the owner has not yet confirmed (TODO 56, 57).

## Requirement
Cases are grouped by setting and tier. Every case can be played in any order. Nothing locks a case: no order, no purchase, no ads, coins, keys, timers or energy (the app is bought once at the store; STRAT-MIS-001).

## Why
Any lock is a gate, and gates are a quoted reason for leaving a competitor. The learning curve comes from the tiers and the lessons, listed easiest first, not from a lock (2026-12-01; until then this file said "Order gives a learning curve").

## Acceptance Criteria
- ~~What the purchase unlocks is shown to the player~~ (retired 2026-12-08 with the purchase; until 2026-12-01 this read "The unlock rule is shown to the player")
- [x] No case is locked (until 2026-12-08 "by anything but the one purchase", until 2026-12-01 "but order and the one purchase"; `test/screens/unlock_test.dart`: every case of every pack, Christmas included, can be opened from the list)
- ~~Every tutorial and easy case can be reached without paying~~ (retired 2026-12-08: there is no free part; the app is bought once)
- [x] Progress is stored on the device and survives restart (`Progress.solved` through `PrefsStore`)

## Implementation
A case list exists in the draft and every pack is open (2026-11-25): no unlock by order (retired 2026-12-01), and no purchase gate (none is wanted since 2026-12-07). Solved ticks are saved on the device (`lib/services/progress.dart`); a half-solved board too since 2026-12-13 (APP-GAM-012). Status corrected by the architecture audit of 2026-12-01.

## Related Tests
`test/screens/unlock_test.dart` (proposed by an auditor of 2026-12-01, written the same night): every row of every pack, and of the Christmas pack, answers a tap, and the last case of each opens.

## Related Requirements
- [STRAT-VAL-002](../../strategy_requirements/STRAT-VAL-002.md) — Respect: No Gates, No Nags
- [STRAT-MIS-001](../../strategy_requirements/STRAT-MIS-001.md) — Fair Monetisation Without Ads: Free to Try, One Purchase
- [APP-PAY-001](../../app_requirements/pay/APP-PAY-001.md) — One Purchase Unlocks Everything; No Ads Anywhere (retired 2026-12-08)
- [APP-PAY-002](../../app_requirements/pay/APP-PAY-002.md) — The Free Part Is Fully Playable (retired 2026-12-08)

## Related Docs
- [Levels.md](../../../Levels.md)
- [Monetisation.md](../../../strategy/Monetisation.md)
