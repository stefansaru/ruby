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
no longer wanted; those requirements were retired on 2026-12-08 (docs/requirements/
Requirements.md). **Done at the store (owner, 2026-12-07):** the Play Console app is
created as Paid, and the price is USD 3.49 (TODO 266).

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


## Price (owner, 2026-12-07)

**USD 3.49, the price of the app on Google Play.** *Why:* the owner's decision
(2026-12-07). Rewritten on 2026-12-08 for a paid app; until then this section recommended
$4.99 for an unlock inside a free app (History.md, "Free to try, one purchase for the
rest").

Where $3.49 sits: one-time unlocks, packs and paid puzzle apps cluster at $3.99–4.99
(EUR 5–6; comparables below), so $3.49 is just under the usual price of a premium puzzle,
a low step for someone who cannot try the game first. Per ready-made case it is about
0.2 cents (3.49 / 1,800), beside about 24 cents for the paper book ($18.99 for 80).

### Other countries (to check in the Play Console)

The price is set in US dollars. Google Play proposes a local price in every other
country from the exchange rate and the local tax; in the EU and the UK the price a player
sees includes VAT. **Assumption, not checked:** the owner keeps Google's proposed local
prices. Whether to set lower prices in Latin America, Turkey, India and South-East Asia,
or keep Spain at a round price because it is the core market of the book this genre comes
from (more than 140,000 copies), is open (below).

## Revenue sketch per 1,000 sales

**Every figure in this section is an assumption unless a source is named.** It shows the
order of magnitude, not a forecast. In a paid app every install is a sale, so the
conversion rows of the old sketch (1%, 3%, 6% of free installs) no longer apply; the
unknown is how many people buy at all.

- Store fee: **15% on the first USD 1M of earnings a year** (sourced, "Store fees"
  below). Above USD 1M a year it is higher; not relevant at this size.
- A US sale: 3.49 − 15% = 3.49 × 0.85 = **$2.97** net (US sales tax is added on top of
  the price and is not the developer's).
- A sale in the EU at the proposed local price, assumed EUR 3.49 with 20% VAT inside:
  3.49 / 1.20 = 2.91, less 15% = **EUR 2.47** net.
- Blended net per sale, after VAT, local prices and refunds: assume **$2.50**.

| Sales | Net to the developer |
|---|---|
| 1,000 | 1,000 × 2.50 = **$2,500** |
| 5,000 | 5,000 × 2.50 = **$12,500** |
| 20,000 | 20,000 × 2.50 = **$50,000** |

Not counted: income tax, Google's payments profile fees (none known), the Apple Developer
Program's USD 99 a year if the game ships on iOS (TODO 247), and anything spent on
marketing. No sourced figure was found for how many copies a paid puzzle app without a
free trial sells; the rows above are three sizes, not three likelihoods.

### Store fees

- **Google Play**: 15% on the first USD 1M of earnings each year; since 30 Jun 2026 in
  the US, EEA and UK a 10% service fee plus a 5% billing fee, about 15% in all. When the
  15% tier began (2021) a developer had to enrol in it in the Play Console: confirm that
  it applies to this account
  ([Play help](https://support.google.com/googleplay/android-developer/answer/16954621),
  [Android Developers blog](https://android-developers.googleblog.com/2026/06/play-expanded-billing.html)).
- **Apple**: 15% under USD 1M in the Small Business Program (on enrolment).
- **Play Pass** is invitation-only with an interest form
  ([RevenueCat](https://www.revenuecat.com/docs/google-play-pass)). **Apple
  Arcade** is pitched and has historically taken unreleased games only.

## Sourced and assumed

| Sourced (links on this page and in MarketResearch.md §7) | Assumed |
|---|---|
| Rivals' and comparables' prices and models | The $2.50 blended net per sale |
| The book's list prices and Spanish sales | That Google's proposed local prices are kept |
| Store fee percentages | The 20% VAT used for the EU example |
| The price, USD 3.49 (owner, 2026-12-07) | The 1,000, 5,000 and 20,000 rows, which are sizes, not forecasts |

All rivals' prices were seen on 2026-11-25, **mostly in search snippets and page
summaries, not on live store pages**.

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

## Ruled on 2026-12-08

- **Local prices**: Google's proposed local price in every country, from USD 3.49 (owner,
  2026-12-08: "Google's proposed prices"; nothing to keep up by hand).
- **Family sharing** on (Play Family Library, and Apple Family Sharing when there is an
  iPhone build) (owner, 2026-12-08: "On"; a family puzzle game, one purchase for the
  household).

## Open, for the owner

- **Future packs** come with the app's one price unless the owner says otherwise
  when a pack is announced.

Until 2026-12-08 this list also asked to confirm a price of $4.99 and whether extra
statements or hints are ever sold; the price is ruled (USD 3.49) and nothing is sold
inside the game (rule 2), so selling anything later needs a new ruling first
(History.md, "Free to try, one purchase for the rest").
