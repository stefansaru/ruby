# Monetisation

**Owner ruling, 2026-11-25: "This puzzle should not be with ads."** The game ships
with no advertising of any kind: no banner, no rewarded video, no interstitial, no
ad SDK, no consent flow for ads, and no hint coins earned by watching ads. *Why:*
the owner's decision; it also removes the genre's second-ranked complaint
([PainPointsAndConcepts.md](PainPointsAndConcepts.md) P2) at the root.

**Owner ruling, 2026-12-07: the game is paid once, upfront.** "Please clarify that the
game is paid once at the beginning. This is not a free game. ... the app is paid, but
it unlocks thousands of levels in multiple modes, you are able to generate as many as
you want using only your phone." *Why:* the owner's decision; one price at the store,
then everything, with no gate inside the game. Until that day this page recommended a
free download with one in-app purchase ("free to try, one purchase for the rest"); that
model is in [History.md](../History.md), "Free to try, one purchase for the rest (until
2026-12-07)".

## The model (owner ruling 2026-12-07)

| Element | Decision | Why |
|---|---|---|
| Ads | **None, of any kind** (owner ruling 2026-11-25) | The owner's decision |
| Download | **Paid on Google Play, once** (owner ruling 2026-12-07) | The owner's decision. One price, then the whole game |
| In the game | Everything open: every case of every mode (600 in each of Detective, Cats and Christmas as of 2026-12-07, plus the lessons), and "Generate a random case" without limit, made on the phone, offline | Nothing to unlock, so nothing to gate, restore or explain |
| In-app purchases | **None** | The price is paid at the store |
| Subscription, energy, keys, timers, coins | None | As before: they draw distrust in this genre |
| Play Console | The app is created as **Paid** (Google does not let a free app become paid later) and needs a payments profile | Google Play's rule |

**Built:** nothing is needed in the game: no billing library, no gate, no restore
button. Every pack is open. The planned in-app purchase (APP-PAY-001 to APP-PAY-003) is
no longer wanted; those requirements are to be retired with this ruling (TODO).

**Count of cases in copy:** the owner's words say "thousands of levels"; the packs hold
1,800 cases (3 x 600) plus the lessons, and the website says "1,800 ready-made cases ...
and as many new ones as you like" (2026-12-07) so as not to overstate the ready-made
count.

## Rules

1. **No ads, anywhere, ever shown by this app.** No ad SDK is linked. *Why:* owner
   ruling 2026-11-25.
2. **One price, paid at the store; nothing sold inside the game.** *Why:* owner ruling
   2026-12-07.
3. **Everything is open once bought**: every mode, level and lesson, and new random
   cases without limit. *Why:* the same ruling ("unlocks thousands of levels in multiple
   modes, you are able to generate as many as you want using only your phone").
4. **No rating prompt before a set number of solved cases, and never twice in a
   row.** *Why:* "Asks you to rate after every puzzle. Including the first."
   (APP-UX-006).

Requirements: [STRAT-MIS-001](../requirements/strategy_requirements/STRAT-MIS-001.md).


## Price (recommended, owner to confirm)

| | USD | EUR | GBP |
|---|---|---|---|
| Low | 3.99 | 4.49 | 3.49 |
| **Recommended** | **4.99** | **5.49** | **4.49** |
| High | 6.99 | 7.99 | 5.99 |

*Why 4.99:* one-time unlocks and packs in premium puzzle apps cluster at
$3.99–4.99 (EUR 5–6), and EUR 7.99 is the top of what was found (Roomers). The
market leader charges EUR 4.99 just to remove ads. The paper book lists at
$18.99 for 80 puzzles, about $0.11–0.24 a puzzle depending on discount; at $4.99
the paid packs as they stand today cost about 2 cents a case.

### Regional tiers (assumption, not researched per country)

| Tier | Share of full price | Countries |
|---|---|---|
| Full | 100% | US, Canada, Australia, western Europe, the Nordics |
| Middle | about 70% | Spain, Portugal, Italy, Poland, Czechia |
| Low | 35–50% | Latin America, Turkey, India, South-East Asia |

Spain is in the middle tier on purpose: it is the core market of the book this
genre comes from (more than 140,000 copies), so a lower price there is aimed at
the largest known audience.

## Revenue sketch per 10,000 installs

**Every figure in this section is an assumption unless a source is named.** It is
a way to see the order of magnitude, not a forecast.

- Store fee: about 15% (sourced, see "Store fees" below).
- A US sale: 4.99 − 15% = 4.99 × 0.85 = **$4.24** net.
- Blended net per sale after VAT in Europe and the regional discounts: assume
  **$3.50**.

| Share of installs that buy | Buyers | Net |
|---|---|---|
| 1% | 100 | 100 × 3.50 = **$350** |
| 3% | 300 | 300 × 3.50 = **$1,050** |
| 6% | 600 | 600 × 3.50 = **$2,100** |

The 3% is unproven. It leans on an audience that already pays about $19 for a
book of 80 puzzles. No recent puzzle-specific figure for free-to-unlock
conversion was found; the anchors are old: Gasketball 0.67% at $2.99
([2012](https://www.nbcnews.com/tech/tech-news/how-app-200-000-downloads-led-developer-homelessness-flna946720)),
Ionage 2.3% worldwide and 3.7% in the UK
([2013](https://www.gameanalytics.com/blog/an-indie-perspective-launching-a-f2p-game)),
and a general free-to-play range of 2–5%.

### Store fees

- **Google Play**, since 30 Jun 2026 in the US, EEA and UK: a 10% service fee on
  the first $1M plus a 5% billing fee, about 15% effective; elsewhere 15% on the
  first $1M. Confirm in the Play Console
  ([Play help](https://support.google.com/googleplay/android-developer/answer/16954621),
  [Android Developers blog](https://android-developers.googleblog.com/2026/06/play-expanded-billing.html)).
- **Apple**: 15% under $1M in the Small Business Program.
- **Play Pass** is invitation-only with an interest form
  ([RevenueCat](https://www.revenuecat.com/docs/google-play-pass)). **Apple
  Arcade** is pitched and has historically taken unreleased games only.

## Sourced and assumed

| Sourced (links on this page and in MarketResearch.md §7) | Assumed |
|---|---|
| Rivals' and comparables' prices and models | That this audience converts like premium puzzle buyers and not like a free-to-play crowd |
| The book's list prices and Spanish sales | The 1%, 3% and 6% conversion rows |
| Store fee percentages | The $3.50 blended net per sale |
| The old conversion anchors (2012, 2013) | The regional tiers and their percentages |
| | That the free part (tutorial and easy) is the right size |

All prices were seen on 2026-11-25, **mostly in search snippets and page
summaries, not on live store pages**. The live listings must be re-checked before
the price is decided.

## Comparables

The full table with sources is [MarketResearch.md](MarketResearch.md) §7. In
short:

| App | Model | Price seen |
|---|---|---|
| Enigmic (market leader) | Free, an ad after each case | Remove ads EUR 4.99; pack EUR 5.49; three-pack bundle EUR 9.49 |
| Roomers (iOS) | Free, no ads, 41 cases and a free daily | One-time unlock EUR 7.99 |
| Roomdoku (iOS) | Free with ads and consumables | Remove ads $4.99; consumables $0.49–7.99 |
| Killer Sudoku by Sudoku.com | Free with ads | Remove ads $4.99 |
| Good Sudoku | Free, one-time unlock | $3.99 at its 2020 launch; EUR 5.99 on EU storefronts |
| Cracking the Cryptic (Classic, Killer) | Paid upfront | $4.99 (EUR 5.99 in Austria) |
| Logic Grid Puzzles (Egghead) | Free with 100 puzzles, no ads | $3.99 per 100-puzzle pack; optional subscription |
| Star Battle Puzzles (Egghead) | Packs | $3.99 per 150 puzzles |
| The paper book | 80 puzzles | $18.99 list |

## Alternatives considered, and why not

| Alternative | Why not |
|---|---|
| **Ads** (banner, rewarded video, interstitial), the model until 2026-11-24 | Ruled out by the owner on 2026-11-25. Ads are also what this genre's players complain about most after wording, and an ad SDK brings consent, age handling and audio problems that a solo studio would have to carry |
| **Paid upfront** | **Chosen by the owner on 2026-12-07.** Before that it was set aside here because nobody can try the game first and every direct rival is free to install; the owner decided for one price at the store |
| **Packs sold one by one** | More income per keen player, but more decisions for the player, more products to keep and test, and a list of prices that reads as nickel-and-diming. Could return later for large new packs if the owner decides future packs are not included (open, below) |
| **Subscription** | No server, no content that costs money each month, and puzzle players distrust a subscription for something a book gives for one price. One rival offers it; no evidence that it works here |
| **Free with nothing sold** | Honest, but it pays for nothing, including the art |

## Open, for the owner

- **Confirm the price**: $4.99 / EUR 5.49 / GBP 4.49, or another point in the
  range; and the regional tiers.
- **The price is now the price of the app**, not of an unlock (2026-12-07). The
  sections "Price" and "Revenue sketch" above were worked out for a free download
  with an unlock: their conversion rows (1%, 3%, 6% of installs) do not apply to a
  paid app, where every install is a sale. To be redone with the price.
- **Whether extra statements or hints are ever sold.** The "+" on a character
  card that reveals one more true statement (built 2026-11-25, free) is a
  possible later paid item. The owner said: "perhaps these hints could be
  purchased at some point, for now they could be free." Recorded as open, not
  decided. If they are sold, rule 2 (nothing sold inside the game) has to be
  reworded first.
- **Future packs** come with the app's one price unless the owner says otherwise
  when a pack is announced.
- **Family sharing** (Play Family Library, Apple Family Sharing) on or off.
