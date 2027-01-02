# Aura — Phase 4.1: Go-to-Market Strategy — v2 (PP-Integrated, Virtual Items Policy Edition — Actionable GTM Playbook)

**Status:** LOCKED — Version 2
**Date:** December 19, 2026
**Supersedes:** Phase 4.1 — Go-to-Market Strategy v1 (September 23, 2026): paid consumer referral growth and referral campaigns, referral-cost metrics, "understand referral settings" onboarding, stale merchant "launch period"/"active merchant month" language, pre-Virtual-Items launch messaging, missing Promo Window / PP / cost-simulator education, and no hard alignment to Stage-2 feature gates.
**Parent Document:** Phase 4 — Validation Framework & Success Metrics v2 (Actionable Validation Playbook)
**Depends On / Related Documents:** Phase 1 — Product Strategy & Technical Definition; Phase 2 — Problem Validation & Market Evidence; Phase 2.1 — Product Definition, Validation & Specification; Phase 3 — Business Model, Economics & Monetization (Unified Final, Virtual Items Policy Edition) — **authoritative economics**; Phase 3.1 — Monetization Architecture & Revenue Sources; Phase 3.2 — Delivery Monetization & Rider Economics; Phase 3.3 — Strategic Differentiation & Radical Transparency v2; Phase 4 — Validation Framework & Success Metrics v2; Phase 5 v3 — Commercial & Product Rules; Phase 5.1 v2 — Technical Product Rules; Phase 5.2 — Business CX Operations FAQ; Phase 6 v2 — User Experience; Phase 6.1 v2 — Business Experience

> **Authority and precedence:** Where this playbook conflicts with Phase 3 (Virtual Items Policy Edition), **Phase 3 prevails**. Phase 4 v2 defines the hypotheses, evidence, gates, and pilot `Launch_Subsidy_Budget`; Phase 4.1 turns that evidence plan into market-entry, merchant, consumer, campaign, budget, and channel execution. GTM may not change a rate, floor, PP class, funding rule, hold, age gate, cap/risk control, Stage gate, or ledger rule. GTM must never launch a gated feature early or promise a Stage-2 date. Phase 5.2 owns customer-service scripts; GTM assets must agree with them.

---

# 1. Purpose

Phase 4.1 defines how Aura enters the market, builds a dense local marketplace, recruits and activates businesses and users, runs launch campaigns, controls acquisition and promotional spend, and expands only after the required Phase 4 evidence exists.

The central go-to-market principle is:

> **Density before geography.**

Aura should not attempt to become "available everywhere" before proving that one concentrated local market can repeatedly generate:

```text
Business Supply
    ↓
Live Activities
    ↓
User Discovery
    ↓
Customer Action
    ↓
Completed Transactions
    ↓
PP Cashback (correct class and funding source)
    ↓
PP Spend / Eligible Gift or Donation Conversion
    ↓
Merchant Value (VAL-012)
    ↓
Retention
```

The go-to-market strategy therefore prioritizes **local market quality over raw geographic coverage**.

**How to use this playbook:**

* Founders / commercial leads use §§6–13 for targeting, outreach, merchant meetings, and onboarding.
* GTM operations and CX use §§9–13, §15, and §24 for scripts, kits, prompts, and failure-mode handling.
* Product and analytics use §§17–19 and Phase 4 v2 for measurement, experiments, and gates.
* Finance, risk, and legal use §§4, §20, §§23–25 for budgets, readiness, and stop conditions.

---

# 2. GTM Guardrails — Non-Negotiable Rules

These rules apply to every GTM plan, script, campaign, landing page, store listing, partnership, and merchant conversation. They are summarized as **GTM-001 to GTM-016**.

| ID | Rule |
|---|---|
| **GTM-001** | **Density before geography.** Expand from one district to another only after the Phase 4 scale gate (§25, Gate D). |
| **GTM-002** | **No monetary referral program.** No referral commission, referral match, platform subsidy, referrer subscription, referral bonus, or reward for inviting, sharing, or introducing. Invite/share links may be used for **non-financial attribution analytics only** and must not touch the financial ledger (§17.3). |
| **GTM-003** | **No POF or rate discounting.** The category POF ladder is fixed (C1/C2 8.5% down to C11 2.5%; individually listed ×0.70). No launch rate, volume tier, welcome rate, or subscription discount changes POF. |
| **GTM-004** | **Subscriptions sell software only.** No subscription plan changes POF, cashback eligibility/formula, MUCM, PP class, or a Promo Window. Retire any "-0.25pp / 9.75%" or similar transaction-rate discount claim. |
| **GTM-005** | **PP is a virtual item, not cash.** Never describe PP as wallet cash, money, a bank balance, e-money, or withdrawable. PP cannot be withdrawn directly. |
| **GTM-006** | **No user-facing monthly cashback cap and no cap forfeiture.** Never say "20,000 EGP cap", "20K cap", "capped at 20K", or that a cap can take back credited PP. Tiered per-transaction CEM caps and the per-user anti-fraud risk ceiling limit future generation only; they never void already-credited PP. |
| **GTM-007** | **Promo Window is per verified pair.** Aura funds base cashback for each `(user_id, merchant_id)` pair for three calendar months starting from that pair's first qualifying completed transaction (MNS ≥ EGP 150, verified business merchant, not fraud-flagged). It does not pause, stretch, reset, or restart. After the window, cashback is **disabled by default**; the merchant funds base + MUCM only if it explicitly enables it. |
| **GTM-008** | **Merchant budgets and cover mode are disclosed.** Per-merchant Aura budget is EGP 50,000 per calendar month across all its customer Promo Windows; Guardrail D pilot `Launch_Subsidy_Budget` applies (EGP 250,000/month in GTM Stages 0–2, up to EGP 1,000,000/month in GTM Stage 3 after evidence, hard ceiling EGP 3,000,000/month). During an Aura budget pause, cover mode is optional; previously opted-in MUCM continues; the pair's window never extends. |
| **GTM-009** | **Age gates are hard gates.** 18+ (or local age of majority; **19+ South Korea**) to buy PP or send gifts/donations. Stage-2 Payout withdrawal recipients must also be 18+ / local majority / 19+ South Korea and KYC-cleared. GTM must not target minors for these surfaces. |
| **GTM-010** | **Gift/donation conversion is disclosed in full.** The default conversion commission is **50% all-in** ("typically around 50%"); there is no separate 5% social platform fee and no separate 2% Aura withdrawal fee. A finalized gift/donation credits the recipient's separate **Payout Balance (EGP)**, never PP. Declined/timed-out gifts return exact original PP lots. |
| **GTM-011** | **Payout withdrawal is OFF at MVP.** It is a Stage 2, licensed-partner feature (minimum EGP 100, own verified PayPal/Egyptian bank, KYC/AML, origin holds T+14/T+21/T+30). Never market, imply, or schedule MVP withdrawal. |
| **GTM-012** | **No Stage-2 feature is marketed as live or imminent.** Purchased PP, virtual card POS, and iOS social monetization/gifting where deferred are Stage 2, licensing-gated. If MVP social accrual is not confirmed permissible by legal, gifting/donation conversion itself defers to Stage 2. |
| **GTM-013** | **No off-ledger incentives or shadow economics.** Any monetary incentive not specified in Phase 3 requires a Phase 3 amendment, ledger definition, and validation plan before it can appear in a campaign. |
| **GTM-014** | **Delivery is separate.** Delivery fees and tips never enter MNS, POF, cashback, or Promo Window calculations. Aura delivery platform revenue is 11% of completed delivery fees; riders receive 89% of the fee + 100% of tips. Tips are never Aura revenue. No surge pricing or small-order penalties. |
| **GTM-015** | **Transparency claims must be true.** No guaranteed income, footfall, ROI, or "free cash." No hidden charges; conversion commission, store-price differences, pass-through fees, and holds are disclosed before commitment. |
| **GTM-016** | **Prospective changes only.** Aura reserves the right to change pricing, conversion rates, features, and policy prospectively with notice where required; changes never retroactively alter completed transactions or already-credited Payout Balance. |

---

# 3. What Changed From v1

| Area | v1 | v2 |
|---|---|---|
| Consumer growth | Paid referral program as Tier 2 growth, referral campaigns, referral cost metrics | **Monetary referral removed.** Tier 2 is non-financial share/invite attribution; organic content moves up; no referral metrics or reward assets |
| Merchant onboarding | "Understand referral settings" | Referral settings removed; add Promo Window, cashback-enabled default-off, MUCM, cover mode, cost simulator, PP Reserve Deposit, and disclosure quiz |
| Commercial model | Generic "launch period" and "standard transaction economics" | Explicit category POF ladder, 45%-of-POF base cashback formula, card-funded CFEM, CEM tiers, pair Promo Window, budgets, and risk ceiling |
| Promotions | First-transaction incentive and referral activation campaign | Approved launch promotions limited to Phase 3 mechanics, merchant-funded campaigns, and capped paid media; no extra cashback from Aura; no paid referral |
| Merchant pitch | Reward/visit value framing | Radical transparency: price parity, no hidden fees, POF category schedule, Aura-funded launch cashback, merchant choice after window, PP-funded sales best margin |
| Stage alignment | Partial references to Phase 4 Stage 2 | Full stage mapping (§4) to Phase 4 v2 Stages 1–4 and Stage 4B gating, with updated launch readiness |
| Budgets | Generic budget controls | `Launch_Subsidy_Budget` pilot parameter, per-merchant Aura budget, per-user risk ceiling, and a separate GTM operating budget |
| Launch assets | QR, intro, social assets | Added approved claims, prohibited claims, disclosure snippets, prompt scripts, campaign brief template, and stage-gated "not available" responses |
| Metrics | Included referral cost | No referral metrics; added Promo Window, enablement, MUCM, cover-mode, budget, PP spend, and disclosure metrics |

---

# 4. Market and Stage Model

## 4.1 Country and Initial City

| Layer | Choice | Why |
|---|---|---|
| Country | **Egypt** | Base market; EGP ledger, local merchant base, CBE/ETA regulatory perimeter |
| Initial city | **Cairo** | High business density, high customer density, category breadth, sufficient transaction frequency, ability to concentrate supply and demand |

## 4.2 Initial Market Unit

The first market is a **district-level local market**, not all of Cairo.

Candidate districts are evaluated on:

| Criterion | Purpose |
|---|---|
| Business density | Ensure enough merchant supply |
| Consumer density | Ensure nearby demand |
| Footfall | Support real-world discovery |
| Category mix | Avoid dependence on one category |
| Activity potential | Ensure businesses can produce live opportunities |
| Payment readiness | Support digital transactions |
| Merchant willingness | Reduce supply-side activation friction |
| Geographic compactness | Keep the marketplace discoverable |
| Brand / community fit | Enable concentrated launch campaigns |

**District selection scoring template (100 points):**

| Criterion | Weight | Minimum evidence |
|---|---:|---|
| Business density | 20 | Field count of eligible businesses in a compact boundary |
| Consumer density | 15 | Residential/worker/visitor population and footfall |
| Footfall | 10 | Observed weekday/weekend traffic |
| Category mix | 15 | At least four target categories; no single category expected to supply >50% of activity |
| Activity potential | 10 | Merchants can publish time-bound activities/offers |
| Payment readiness | 10 | Card/digital payment acceptance and merchant willingness |
| Merchant willingness | 10 | At least 10 discovery conversations completed |
| Geographic compactness | 5 | Walkable/rideable cluster with clear boundaries |
| Brand / community fit | 5 | Local community or partner reach |

Select the highest-scoring district with a score of at least 70/100, subject to field verification. The exact pilot district is an operational decision recorded in the GTM plan.

**District disqualifiers:** low active business count, single-category dependence, weak payment readiness, no viable partner or community entry, or inability to support merchant activation within walking distance.

**Pilot selection formula:**

```text
Commercial Density
× Customer Density
× Activity Frequency
× Merchant Willingness
```

## 4.3 Stage Model and Phase 4 v2 Alignment

Aura launches in four commercial stages plus a separate readiness layer for Stage-2 features.

| GTM Stage | GTM objective | Phase 4 v2 stage(s) | Key target conditions | Exit gate |
|---|---|---|---|---|
| **Stage 0 — Market Preparation** | Build sufficient supply before opening | **Stage 1 — Problem & Concept Validation** | 10–20 committed businesses; 30+ planned activities; 20–30 business interviews and 30–50 consumer interviews; baseline disclosure quiz | Phase 4 Stage 1 gate passed (H1 ≥60% at score ≥3; H4 directional; legal accrual pre-screen requested) |
| **Stage 1 — Controlled Pilot** | Test complete marketplace with limited audience | **Stage 2 — Concierge Marketplace** → **Stage 3 — Real Transaction Validation** | 10–20 businesses; 50–100 users; 30+ active activities; real transactions | Phase 4 Stage 2 gates passed **and** Stage 3 minimum evidence + gates passed (§25, Gates B–C) |
| **Stage 2 — Local Public Launch** | Open the selected district after controlled-pilot evidence | **Stage 3 — Real Transaction Validation** → **Stage 4 — Economic Validation** | 30–50 active businesses; 200–500 active users; 60+ active activities; recurring transactions | Phase 4 Stage 4 gate passed + scale-ready gate passed (§25, Gate D) |
| **Stage 3 — Local Market Expansion** | Increase density/category coverage in the same city cluster before entering a new city | **Stage 4 — Economic Validation** (ongoing) | 50+ active businesses; 500+ active users; 100+ active activities; positive merchant retention and unit economics | Verified scale-ready condition; district expansion rules (§22) |
| **Stage 4B — Stage-2 Feature Readiness** | Validate gated features without live GTM activity | **Phase 4 Stage 4B** | Legal/partner/sandbox evidence only | Required before any Stage-2 feature goes live; **not required for MVP scale** |

> **Naming note:** "GTM Stage" in this document refers to the commercial launch sequence above. "Phase 4 Stage" refers to the validation stages in Phase 4 v2. They are mapped explicitly in the table and never substituted for one another.

### 4.3.1 Stage 3 minimum evidence (controlled pilot exit)

Before public opening, the controlled pilot must produce at least:

```text
≥ 100 completed eligible transactions
≥ 10 merchants
≥ 2 categories (business merchants; include an individual-seller listing test where relevant)
≥ 20 active users
≥ 10 PP-tender transactions (including partial PP/card)
≥ 5 refund/chargeback scenario tests
≥ 1 complete merchant cost statement reconciled to ledgers
```

Plus:

* payment success ≥95% on valid attempts and zero unresolved double-charges;
* PP/cashback calculation and class correctness = 100%;
* zero cashback on PP-funded share;
* Guardrail A/B/D and per-merchant budget compliance = 100%;
* Promo Window state/funding-source correctness = 100%;
* discovery-to-transaction ≥5%;
* merchant and user disclosure comprehension ≥80% aggregate (no quiz item <65%);
* social conversion legal gate status recorded; zero live withdrawal; if MVP accrual is permitted and live, 100% escrow/commission/exact-lot tests.

If the pilot cannot reach the minimum sample, record the achieved sample and label the result **"Preliminary — Sample Below Minimum"**; do not open public launch.

### 4.3.2 Stage 4 economic evidence (public launch exit)

Before expansion, the district must produce at least:

```text
≥ 500 completed eligible transactions
≥ 25 verified merchants (category mix; at least one individual seller if in scope)
≥ 100 active users
≥ 2 calendar months of live operation (or sufficient cohort span for D30)
≥ 1 complete calendar month of Aura budget / Guardrail D observation
Transactions across:
  • multiple MNS values / at least two CEM bands where feasible
  • PP-only, partial PP/card, card-only
  • inside and after Promo Windows (where observable; otherwise "Not Yet Observable")
  • MUCM 0/50/75/100% and post-window enabled/disabled (where feasible)
  • refunds and chargebacks
  • delivery (if live)
  • gift/donation conversion only if legal permits MVP accrual
```

## 4.4 `Launch_Subsidy_Budget` for GTM Stages

`Launch_Subsidy_Budget` is the Phase 4 pilot parameter for **Aura-funded Promo base cashback**, not a marketing budget. It is bounded by the Phase 3 Guardrail D hard ceiling of **EGP 3,000,000 per calendar month** unless Phase 3 is amended.

| GTM Stage | `Launch_Subsidy_Budget` | Conditions |
|---|---|---|
| Stage 0–2 (Phase 4 Stages 1–3) | **EGP 250,000 per calendar month** | Initial validation pilot |
| Stage 3 (Phase 4 Stage 4 / expansion) | **up to EGP 1,000,000 per calendar month** | Only after Stage 3 + Stage 4 economic evidence and a recorded validation decision |
| Hard ceiling | **EGP 3,000,000 per calendar month** | Any increase requires a Phase 3 amendment |

Rules:

* **Per-merchant Aura budget:** `Σ Aura_Funded_UCB per merchant per calendar month ≤ EGP 50,000` across all its customer Promo Windows. Sub-bound of Guardrail D; the stricter applies.
* **Per-user risk ceiling:** total cashback accrual ≤ EGP 250,000/month and ≤ EGP 1,000,000/year (anti-fraud control; not a cashback mechanic).
* **When exhausted:** Aura-funded Promo base pauses for affected transactions for the rest of the calendar month. Pair windows do not pause or extend. Merchant-funded cashback and previously opted-in MUCM continue; merchant may use cover mode.
* **Decreases** are permitted when utilization or economics do not justify the budget and require merchant communications where applicable.
* **Any increase** requires a recorded validation decision showing Guardrail A/B compliance, PTC by category, budget utilization, pause incidence, cover-mode impact, and merchant value evidence.

**Three separate budgets — never commingle:**

| Budget | What it funds | Owner | Control |
|---|---|---|---|
| `Launch_Subsidy_Budget` | Aura-funded Promo base cashback (Promo PP reserve), inside pair windows | Finance / Risk | Phase 4 §31; Guardrail D; monthly ledger |
| GTM Operating Budget | Merchant acquisition, content, partnerships, launch kits, paid media, events | GTM Lead | Launch plan cap; per-channel caps; weekly review |
| Merchant-Funded Spend | Merchant-funded cashback (base after window, MUCM, cover mode), merchant campaigns, ads, subscriptions | Merchant | Versioned merchant config; optional monthly cap |

---

# 5. Marketplace Unit and Density Model

## 5.1 The Marketplace Unit

The first validated marketplace unit is:

```text
50 active businesses
500 active users
100+ active activities
Real completed transactions
```

These are target conditions for a mature pilot market, not permanent platform limits.

## 5.2 Density Metrics

For each target geography, measure:

```text
Active Businesses / km²
Active Activities / km²
Active Users / km²
Completed Transactions / km²
```

## 5.3 Concentration Review Triggers

Aura must avoid over-reliance on a single merchant or category. Operational review is triggered when, in a district over a trailing 30-day window:

* any single merchant exceeds **30% of completed transactions** or **35% of MNS**, or
* the top three merchants exceed **60% of completed transactions**, or
* a single category exceeds **60% of MNS** or **60% of active activities**.

These are GTM concentration diagnostics and do not alter any merchant's economics. Review with a plan to recruit complementary merchants/categories before scaling.

---

# 6. Go-to-Market Model and Growth Loops

Aura uses a **high-touch, founder-led launch model**.

```text
Founder-Led Merchant Recruitment
            ↓
Merchant Onboarding & Verification
            ↓
Merchant Activation (profile + verified + activity live + exposure + action)
            ↓
Merchant-Led Customer Acquisition (launch kit, QR, staff script)
            ↓
Local Discovery Density
            ↓
Real Transactions
            ↓
PP Credit (correct class) → PP Spend / Return
            ↓
Merchant Value (VAL-012)
            ↓
Non-Financial Share Attribution / Organic Content / Partnerships
            ↓
Repeat Discovery & Transactions
```

The first users do not need to come from paid consumer acquisition. The first businesses should actively contribute to bringing their existing customers into the ecosystem.

**Growth loops:**

1. **Merchant-led customer acquisition** — primary early loop; merchants introduce Aura to their own customers through their existing channels.
2. **Non-financial share attribution** — analytics only; no reward, no commission, no transaction-level financial linkage.
3. **Organic local content** — merchant stories, neighborhood guides, activity highlights, social content.
4. **Local partnerships** — community distribution and merchant access, measured by activation not impressions.
5. **Paid acquisition** — introduced only after activation, retention, density, and CAC measurability gates are met.

No single loop is assumed to carry the company.

---

# 7. Supply-Side Strategy

## 7.1 Merchant Targeting

The first merchant cohort should be selected intentionally. Priority characteristics:

* active customer base,
* willingness to promote Aura,
* frequent commercial activity,
* visually understandable products/services,
* reasonable transaction frequency,
* operational reliability,
* digital readiness,
* business verification readiness (commercial registration / tax ID / payout account).

The objective is not to sign the largest possible number of businesses. The objective is to sign businesses capable of making the marketplace feel alive.

## 7.2 Category Mix and POF Reference

The first cohort should contain several complementary categories. Avoid a pilot where nearly all activity comes from one category. Illustrative target mix: Food & Beverage; Beauty/Wellness; Fitness/Services; Retail; Entertainment/Experiences; Home/Repair.

| ID | Category | POF (business) | Floor (A MNS) | Base cashback at full CFEM* |
|---|---|---:|---:|---:|
| C1 | Food & Beverage / Cafés / Restaurants | 8.5% | 4.25% | 3.825% |
| C2 | Beauty, Wellness & Personal Care | 8.5% | 4.25% | 3.825% |
| C3 | Retail & General Merchandise | 8.0% | 4.00% | 3.60% |
| C4 | Home, Maintenance & Repair Services | 7.0% | 3.50% | 3.15% |
| C5 | Health, Education, Fitness & Professional Services | 7.0% | 3.50% | 3.15% |
| C6 | Events, Entertainment & Nightlife | 6.0% | 3.00% | 2.70% |
| C7 | Travel, Hotels & Packages | 6.0% | 3.00% | 2.70% |
| C8 | Electronics & High-Value Goods | 5.0% | 2.50% | 2.25% |
| C9 | Furniture & Home Appliances | 4.0% | 2.00% | 1.80% |
| C10 | Vehicles, Motorcycles & Auto Parts | 3.0% | 1.50% | 1.35% |
| C11 | Real Estate (Rental, Sale, Brokerage) | 2.5% | 1.25% | 1.125% |

\* Base cashback as % of MNS = category rate × 45%, only for business merchants, inside a pair's Promo Window while Aura funding is available, on the card-funded share, for MNS ≥ EGP 150, and subject to CEM/risk ceiling. MUCM can increase total cashback; see §9.4.

## 7.3 Business vs Individual Seller Targeting

| Aspect | Business merchant | Individually listed seller |
|---|---|---|
| Definition | Commercial registration / business tax ID / VAT registration on file | User with no commercial registration, business tax ID, or VAT registration on file |
| POF | Category rate × 1.00 | Category rate × 0.70 |
| Cashback | Eligible; Aura-funded Promo PP inside pair window; merchant-funded after window if enabled; MUCM optional | **Never** — no cashback, no MUCM, no Promo Window in any period |
| Categories | All approved categories | Goods, vehicles, real estate; not professional services (services imply a business) |
| Sales pitch | Full commercial model + cashback config | Reduced POF; no cashback/Promo Window; no business-like bulk listing |
| Anti-abuse | Verification + monitoring | 10 individually discounted transactions or EGP 25,000 discounted MNS per user per month triggers review; commercial-signal review and prospective reclassification |

**Rule for GTM:** Never promise cashback, a Promo Window, or MUCM to an individual seller. Never help a business register as an individual to obtain the 0.70 multiplier. Reclassification to business applies prospectively only; past transactions are not recomputed and no cashback is granted retroactively.

## 7.4 Merchant Pipeline

The merchant pipeline is managed explicitly with minimum fields:

* business name, category, location, contact, role,
* source (outreach, introduction, partner, walk-in),
* qualification score and notes,
* stage (Prospect → Qualified → Contacted → Demo → Commercial Fit → Onboarding → Verified → First Activity → Activated → First Transaction → Retained),
* owner, next step, expected activation date,
* first activity, activation status, first transaction,
* config state (cashback enabled/disabled; MUCM rate; cover mode),
* Promo Window/Dashboard review notes.

This allows Aura to determine where supply acquisition is breaking.

## 7.5 Merchant Qualification and Disqualification

Prioritize a prospect when it has:

* relevant customer demand and local relevance,
* appropriate products/services in a supported category,
* willingness to activate and maintain activities,
* operational reliability,
* suitable commercial economics,
* verification documents available.

Reject or defer a prospect that:

* cannot or will not complete business verification,
* expects a POF/rate discount or referral match that does not exist,
* is primarily an individual seller seeking business cashback,
* has a history or pattern of fraud, chargebacks, or misleading offers,
* cannot maintain accurate prices/hours/availability,
* materially undermines marketplace trust or operational viability.

---

# 8. Merchant Recruitment Playbook

## 8.1 Recruitment Methods

1. **Direct outreach:** founder networking, in-person visits, direct calls, direct messaging, local business communities.
2. **Warm introductions from existing merchants (non-financial):** participating businesses introduce other suitable businesses. No fee, reward, matching offer, or referral economics is offered or recorded in any ledger. Track only the source as `merchant_intro` for analytics.
3. **Local partnerships:** shopping destinations, coworking spaces, gyms, universities, residential communities, local media, event organizers, business associations. Evaluate on **activation and transactions**, not logo visibility.

## 8.2 Outreach Scripts

Scripts are starting points; localize naturally into Egyptian Arabic/English, personalize facts, and never add commitments.

### 8.2.1 In-person opening (walk-in)

> "Hi, I'm [Name] from Aura. We're building a local discovery app for [district] that helps nearby customers find businesses like yours and complete real purchases. We're not asking you to pay anything upfront — we'd like to understand how you get customers today, explain how our local launch works, and see whether it's worth a 10-minute demo. Could I ask who handles marketing or customer acquisition here?"

If asked "Is this Groupon or an ad agency?":

> "Neither. Aura is a local marketplace where you keep your price. You list an activity; customers discover and buy at your normal price. When a sale completes, there's one category-based platform fee — for example 8.5% for food and beverage — plus VAT and payment processing. Aura also funds base customer cashback for each customer's first three months at your business, subject to launch budget. After that, cashback is off unless you choose to enable and fund it."

### 8.2.2 Follow-up call / WhatsApp

> "Hi [Name], thanks for speaking with us. I'll keep this short: Aura is opening in [district]. There is no monthly fee on the Free plan, your item prices stay yours, and your transaction fee is set by category (for your category, [X]%). Aura funds base cashback for each new customer's first three calendar months at your business, and you can choose whether to offer merchant-funded cashback or match after that. We also show you the full cost breakdown and a cost simulator before you enable anything. Would a 30-minute onboarding/demo this week work?"

### 8.2.3 Local partner pitch

> "We're launching Aura in [district] with a curated group of local businesses and community partners. We're not asking for a sponsorship fee. We want to measure whether your community members actually discover and transact with nearby merchants through the app. We provide co-branded launch materials, a QR/landing path with source tracking, and an activation report showing users, transactions, and repeat behavior. Would a short pilot with clear measurement make sense for your members?"

## 8.3 Discovery Meeting Agenda (30–40 minutes)

1. Their current acquisition channels, costs, and pain points (10 min).
2. How Aura works — only the approved core pitch (5 min).
3. Walk through the merchant cost structure and a worked example using the cost simulator (10 min).
4. Show the dashboard, statements, and pair Promo Window behavior (5 min).
5. Explain cashback configuration defaults and consent, including what is off by default (5 min).
6. Next step: qualification/verification checklist and onboarding appointment (5 min).

## 8.4 Approved Core Pitch

**30-second merchant pitch:**

> "Aura helps nearby customers discover what's worth doing around you right now and buy from local businesses. You keep your listed price. When a sale completes, you pay a category-based Platform One Fee — for example 8.5% in food and beverage, 2.5% in real estate — plus VAT and payment processing; no subscription is required. Aura funds base customer cashback for each customer's first three calendar months at your business, within the published launch budget. After that, cashback is disabled unless you explicitly enable and fund it. You see every fee, the cashback funding source, and a cost simulator before anything is enabled. There is no paid referral program."

**Do not lead with:** "reward app", "cashback app", "free marketing", "we'll bring you customers guaranteed", "withdrawable points", "passive income".

## 8.5 Objection Handling

| Objection / question | Approved response |
|---|---|
| "What does it cost to join?" | "The Free plan is EGP 0. When a sale completes, you pay the category POF — [X]% — plus applicable VAT on POF and payment gateway pass-through. Optional Growth/Scale/Enterprise subscriptions buy software features only; they never reduce POF or change cashback rules." |
| "Who pays the customer cashback?" | "Inside each customer's first-three-calendar-month window with your business, Aura funds the base cashback as Promo PP, within the launch budget. You may optionally add MUCM. After the window, cashback is off by default; if you enable it, you fund the base plus any MUCM you choose." |
| "So I get free marketing forever?" | "No. Aura funds the base cashback inside the three-calendar-month window per customer pair, subject to budget and caps. After that, you choose whether to fund it. We're transparent about the window and the costs before you enable anything." |
| "Can I get a lower POF because I'm an early partner / high volume?" | "No. POF is set by item category and isn't negotiated by volume or subscription. Early partners get operational support, launch materials, and champion access — not a different fee schedule." |
| "What about the old welcome rate or volume tiers?" | "Those were retired. The current model is the category ladder: C1/C2 8.5% down to C11 2.5%, with individually listed items at 0.70×." |
| "Do I have to fund cashback from day one?" | "No. Inside each customer's window, Aura funds the base if budget is available. Your MUCM setting defaults to 0%. After the window, cashback is disabled by default. You choose whether to enable it." |
| "What if I enable cashback after the window and don't like it?" | "You can change settings prospectively; completed transactions are never repriced. You can also set an optional monthly cashback budget cap so your exposure is bounded." |
| "What happens during an Aura budget pause?" | "Your customer's window doesn't pause or extend. Aura-funded base pauses for the rest of the calendar month. You can enable cover mode to fund base + MUCM during the pause; any MUCM you already opted into continues even if cover mode is off." |
| "What is the PP Reserve Deposit? Am I charged twice?" | "No. It's the accounting allocation that backs merchant-funded PP; it is not a second charge on top of merchant-funded cashback. Your statement shows the cashback line and the reserve deposit as backing." |
| "Do you take a cut of customer tips / delivery?" | "No. Tips are 100% passed to the rider and never Aura revenue. Delivery fees are separate: 11% goes to Aura's delivery platform and 89% to the rider; delivery fees and tips never enter MNS, POF, or cashback." |
| "Can I see which customers are in their window?" | "Your dashboard shows the number of customers inside a Promo Window, the number rolling off in the next 30 days, and your Aura budget used/remaining. It does not expose individual customers' internal PP class, Payout Balance, or holdings." |
| "Is there a referral program?" | "No. There is no paid referral program, referral match, or referral subsidy. Invite/share links are for non-financial attribution analytics only." |
| "Can I run my own discount?" | "Yes, you can publish a discounted activity price. The customer sees it as your offer; MNS is the discounted price and POF applies to MNS. There is no hidden Aura markup." |
| "Why do you need my tax/business registration?" | "To verify you as a business merchant, apply the correct category POF, enable settlement, and prevent misclassification. Individually listed items have no cashback or Promo Window." |
| "Will Aura guarantee more customers?" | "No. We show you actual discovery, orders, repeat behavior, and the full cost breakdown. If Aura isn't producing measurable value, we expect you to leave — and we report the evidence honestly." |

## 8.6 Prohibited Sales Claims

Never say or imply:

* "Aura always funds cashback for three months" without the per-pair window, card-funded share, MNS ≥ EGP 150, business-only, and budget conditions.
* "You will get X new customers / X revenue" or any guaranteed ROI.
* "Refer a business and earn / get a discount / get matched."
* "Points are cash / can be withdrawn / are a wallet balance."
* "There is no cap" when discussing CEM or risk controls; say "no user-facing monthly cashback cap, and already-credited PP is never forfeited by a cap or program limit."
* "5% social fee" or "2% withdrawal fee."
* "Withdrawal launches soon / at MVP / after 14 days."
* "Subscription reduces POF / earns higher cashback / improves eligibility."
* "Delivery fees earn cashback."
* Any statement that misstates MUCM options, the default-off state, or cover mode.

---

# 9. Merchant Onboarding Playbook

## 9.1 Concierge Onboarding Steps

| Step | Action | Owner | Completion evidence |
|---|---|---|---|
| 1 | Confirm qualification and collect verification documents | GTM/Ops | Business registration/tax ID, payout account, owner ID where required |
| 2 | Create business profile and verify identity | Ops | Verified business merchant state |
| 3 | Set location, hours, contact, map presence | Ops | Location/hours accurate |
| 4 | Build catalog and assign item categories | Ops/Merchant | Item category maps to C1–C11 |
| 5 | Create first activity (simple, meaningful, easy to fulfill) | Merchant/Ops | Activity published |
| 6 | Deliver commercial model briefing (§9.3) | GTM | Merchant can restate POF and funding source |
| 7 | Deliver cashback configuration consent and defaults (§9.5) | GTM/Ops | Config versioned; default state confirmed |
| 8 | Run cost simulator for current category mix (§9.4) | GTM | Merchant predicts charge and answers scenario |
| 9 | Administer merchant disclosure quiz (Phase 4 §24.3) | Ops | ≥80% aggregate, no item <65%; otherwise retrain |
| 10 | Show dashboard, statement, and Promo Window counts | Ops | Merchant can locate rolling-off pairs and budget use |
| 11 | Publish and deliver launch kit (§10.2) | Ops | QR/source link, staff script, customer intro |
| 12 | Schedule day-7 and day-30 check-ins | GTM | First transaction and first PP credit reviewed |

The onboarding should help the merchant:

1. create the business profile,
2. verify the business,
3. configure location and hours,
4. create the catalog with accurate categories,
5. create the first activity,
6. understand the transaction model and category POF,
7. understand cashback funding: Aura Promo Window, MUCM, cover mode, post-window default-off,
8. understand what the merchant statement shows,
9. review analytics and rolling-off Promo Window counts.

**There is no "referral settings" step.** Do not mention or configure referral features.

## 9.2 Merchant Activation Definition

A merchant is **Activated** when all are true:

```text
Verified
+
Profile Complete
+
Activity Published
+
Activity Receives Exposure
+
Meaningful Customer Action (engagement or commercial)
```

A **Commercially Activated** merchant has at least one completed real transaction. Report both; track time from onboarding to first activity and first transaction.

## 9.3 Commercial Model Briefing (Talk Track)

> "Your customer pays your listed price. From a completed sale, your Platform One Fee is [category rate]% of MNS — the item price after any merchant discount you publish. VAT on POF is [where applicable] and payment gateway fees are passed through. You can optionally subscribe to Growth, Scale, or Enterprise for software features, but no subscription changes POF, cashback eligibility, MUCM, PP class, or a customer's Promo Window.
>
> For customer cashback: each customer has their own three-calendar-month Promo Window with your business. It starts at their first qualifying completed purchase of at least EGP 150 and ends exactly three calendar months later. Inside that window, Aura funds the base cashback as Promo PP, subject to Aura's per-merchant and platform launch budgets. You can optionally add a Merchant User-Cashback Match (MUCM) of 0%, 50%, 75%, or 100% of that base — default 0%.
>
> After the customer's window, Aura funding stops for that pair. Cashback is disabled by default. If you enable it, you fund the base cashback plus any MUCM you have chosen. You can set an optional monthly cap and change settings prospectively. If Aura's budget pauses inside a window, your customer's window does not extend; you can enable cover mode to fund base + MUCM during the pause, and any MUCM you already opted into continues even if cover mode is off."

## 9.4 Cost Simulator Walkthrough (Worked Example)

Use the merchant's actual category. The canonical example below uses **C1, EGP 200, 100% card-paid**:

```text
Inside Promo Window, Aura funding available, MUCM 0%:
  POF = EGP 200 × 8.5% = EGP 17.00
  VAT on POF (illustrative 14% where applicable) = EGP 2.38
  Gateway fee = pass-through
  Customer cashback = EGP 7.65 (3.825% of MNS) — Aura-funded Promo PP, NOT a merchant charge
  Merchant cashback cost = EGP 0

Inside Promo Window, MUCM 100%:
  Customer cashback = EGP 7.65 Aura Promo PP + EGP 7.65 merchant MUCM = EGP 15.30 total
  Merchant cost adds EGP 7.65 (FUNDED_PP; backed by PP Reserve Deposit)
  Aura-funded Promo base remains EGP 7.65

After Promo Window, cashback disabled (default):
  Customer cashback = EGP 0
  Merchant cashback cost = EGP 0

After Promo Window, cashback enabled, MUCM 0%:
  Customer cashback = EGP 7.65 (merchant-funded base)
  Merchant cost adds EGP 7.65

After Promo Window, cashback enabled, MUCM 50%:
  Merchant funds base EGP 7.65 + MUCM EGP 3.83 (≈ 3.825) = EGP 11.48 total

After Promo Window, cashback enabled, MUCM 100%:
  Customer cashback = EGP 15.30 (7.65% of MNS)
  Merchant cost adds EGP 15.30 (base EGP 7.65 + MUCM EGP 7.65)

Aura budget pause inside Promo Window:
  Cover mode ON: Aura base pauses; merchant funds base + MUCM at the configured rate
  Cover mode OFF: Aura base is not generated; previously opted-in MUCM continues
  The customer's three-calendar-month window does not pause or extend

Partial PP payment (EGP 400 ticket: EGP 250 PP + EGP 150 card):
  Cashback computed on the EGP 150 card-paid share only; EGP 0 cashback on the PP-paid share
  Merchant receives MNS in full; merchant pays POF on full MNS

PP-funded sale (100% paid in PP):
  Customer cashback = EGP 0; merchant pays POF on MNS; no cashback cost — merchant's best-margin channel
```

Ask the merchant to predict the merchant charge in each scenario. Correct any misconception immediately, re-ask, and record the result for the H9/VAL-010 comprehension metrics. Highlight that **cashback is not a discount**: the customer pays the listed price, and cashback is a Platform Points reward.

## 9.5 Cashback Configuration Consent (Defaults and Controls)

Before any enablement, show and read this consent summary:

> "Cashback is **disabled by default** after each customer's three-calendar-month Promo Window. Inside the window, Aura funds the base cashback when budget is available; your optional MUCM defaults to 0%. If you enable cashback:
> • you fund the base cashback and any MUCM you select for eligible post-window transactions, prospectively from the effective time of the change;
> • your setting also applies as cover mode during any Aura budget pause inside a customer's window;
> • you can choose a monthly cashback budget cap;
> • changes apply only to future transactions and never reprice completed transactions;
> • Aura's funding pause never extends a customer's window;
> • individually listed items and PP-funded purchase portions never earn cashback or MUCM."

Configuration fields:

* `cashback_enabled`: default **OFF** after the window (versioned, effective timestamp);
* `merchant_match_rate` (MUCM): default **0%**; options 0 / 50 / 75 / 100;
* optional merchant monthly cashback budget cap (default none; recommended to discuss);
* `cover_mode`: optional; only applies during an Aura budget pause inside a pair's window;
* changes are versioned and prospective.

## 9.6 Pre-Enable Prompt Playbook

Phase 3 requires the dashboard to prompt merchants to pre-enable merchant-funded cashback no later than **30 days before the earliest customer window ends**, with projected cost at their category mix and MUCM setting.

**Prompt content checklist:**

* number of customers currently inside Promo Windows;
* number rolling off in the next 30 days;
* Aura budget used/remaining for the month;
* projected cost if enabled at MUCM 0/50/75/100% using the cost simulator;
* clear statement that cashback is currently **off** after the window by default;
* link to settings and statement;
* no auto-enable, no pre-checked box, no dark pattern.

**Prompt talk track (phone/WhatsApp follow-up):**

> "Hi [Name] — a quick heads-up from your Aura dashboard: [N] of your customers are still inside their Aura-funded three-month Promo Windows, and [M] roll off in the next 30 days. After the window, cashback is off by default. If you want to keep offering it, you can enable it and choose MUCM 0/50/75/100%. Based on your category mix, the cost simulator projects about [EGP X] per [200 EGP] transaction at [MUCM]. No action is required if you prefer to keep it off. I can walk you through the simulator if helpful."

**Gates to track:**

* prompt delivered ≥30 days before earliest window end = **100%** of eligible merchants;
* pre-enable prompt review rate ≥ **60%**;
* post-window enablement ≥ **40%** by first eligible month-4 transaction;
* config changes are explicit and logged (`pre_enable_prompt_shown`, `pre_enable_prompt_opened`, `cashback_config_changed`).

## 9.7 Merchant Disclosure Quiz

Administer the Phase 4 v2 §24.3 quiz after onboarding/demo. Pass = ≥80% aggregate correct, no item <65%. If the merchant fails any item, retrain on that item and re-ask before activation or before enabling cashback. Track scores by item to improve copy and onboarding. Required comprehension includes POF category schedule, who funds in-window cashback, default-off post-window, MUCM options/default, cover mode, PP Reserve Deposit, subscription neutrality, and no referral program.

## 9.8 Merchant Statement and Dashboard Walkthrough

Show the merchant where to find:

* MNS, POF, VAT on POF, gateway fee, net payout;
* merchant-funded cashback: base (after window or cover mode), MUCM, each as its own line; the PP Reserve Deposit showing it backs that cashback and is not an extra charge;
* Aura-funded Promo base as a **memorandum line** (EGP 0 merchant charge);
* refunds, chargebacks, reversals, and negative-balance carryforward rules;
* Promo Window counts: inside window, rolling off in 30 days, Aura budget used/remaining;
* delivery fee split (if delivery live): 11% Aura / 89% rider and 100% tip pass-through, separate from MNS/POF/cashback.

> **Privacy rule:** The merchant never sees a customer's internal PP class, funding source, PP lots, Payout Balance, holds, KYC status, or withdrawal details. Show only the merchant's own charges/config and aggregate window counts.

---

# 10. Demand-Side Strategy

## 10.1 First User Acquisition Principle

Early user growth should primarily be:

> **Business-assisted rather than platform-funded.**

Participating merchants use their existing relationships to introduce Aura to customers. Channels include Instagram, WhatsApp, in-store signage, QR codes, receipts, direct customer messages, staff recommendations, and existing loyalty/community channels.

## 10.2 Merchant Launch Kit

Provide each participating business with:

* a unique QR code / store link with source tag `merchant_qr` or channel-specific tag;
* a short approved Aura introduction;
* the first activity link;
* social media assets (post/story templates);
* in-store material (counter card/poster/QR table tent);
* a staff explanation card (one approved script);
* a customer call-to-action;
* a "what to say if asked" FAQ covering PP is not cash, in-window cashback, and no referral rewards.

**Staff script example:**

> "If you're looking for [category] nearby, Aura shows live places and offers on a map. You can order and pay here in the app. If you're new, Aura funds base cashback in Platform Points for your first three months at this business, subject to the launch budget; after that it depends on the business. Points are spendable inside Aura and are not cash."

## 10.3 Consumer Funnel

```text
Merchant / Partner / Share / Organic Exposure
                  ↓
Landing / Store Link / QR
                  ↓
Install / Account Creation
                  ↓
Age / Eligibility Gate where applicable
  (PP purchase or gifting/donation: 18+; local majority; 19+ South Korea)
                  ↓
Location / Area Selection
                  ↓
Activity Discovery
                  ↓
Meaningful Discovery Action
                  ↓
Checkout Start (card and/or PP)
                  ↓
Payment Completed
                  ↓
Transaction Completed
                  ↓
PP Credit if eligible (card-funded share, business, MNS ≥150, window, budget)
                  ↓
PP Spend / Repeat Discovery / Gift or Donation (if live)
                  ↓
Return / Retention
```

## 10.4 Channel Hierarchy

### Tier 1 — Existing Merchant Customers (primary early acquisition)

Advantages: existing trust, relevant geography, existing purchase intent, lower acquisition friction.

### Tier 2 — Non-Financial Share / Invite Attribution

Users may share an invite link or code that identifies the acquisition source **for analytics only**. There is **no** referral reward, commission, match, subsidy, bonus, or transaction-level linkage. Share attribution cannot create value or liability.

**Approved explanation for users/merchants:**

> "If you share Aura with a friend, the link may let us see how they heard about us. There is no reward or commission for you or your friend — Aura doesn't run a paid referral program."

### Tier 3 — Organic Content

Local activity content, merchant stories, category discovery, neighborhood guides, social content, user-generated content. All content follows the claims rules in §11.3.

### Tier 4 — Paid Acquisition

Paid consumer acquisition is introduced only when all are true:

* merchant activation is working;
* discovery-to-transaction is measured;
* retention is measurable;
* merchant density exists in the district;
* customer acquisition economics can be evaluated per channel.

Aura should not use paid acquisition to hide a weak marketplace.

---

# 11. Launch Positioning and Messaging

## 11.1 Positioning Statements

**Consumer:**

> **Discover what's worth doing around you right now.**

**Merchant:**

> **Turn nearby demand into measurable business.**

The launch should communicate practical value, not technical features. Do not lead with "cashback", "rewards", or "points" as the headline; lead with local discovery and real places/activities.

## 11.2 Message Pillars

| Pillar | Consumer proof | Merchant proof |
|---|---|---|
| Local & live | Map-first discovery, nearby activities, fresh content | Verified profile, activity publishing, discovery exposure |
| Honest pricing | No hidden fees; in-store price parity unless merchant publishes a discount | Category POF ladder, VAT, gateway pass-through, total-cost breakdown |
| Transparent launch cashback | Aura funds base cashback for each customer pair's first three calendar months, subject to budget; PP is a virtual item, not cash | Dashboard shows in-window customers, rolling off, Aura budget; merchant chooses whether to fund after window |
| Real utility | PP spendable at merchants; no direct cash withdrawal; gift/donation conversion only if live | PP-funded sales earn no cashback — merchant's best-margin channel |
| Trust through transparency | Statements and disclosures before commitment | Full statement, Reserve Deposit explanation, cost simulator, no surprise charges |

## 11.3 Approved vs Prohibited Claims

| Topic | Approved wording | Prohibited / retire |
|---|---|---|
| PP nature | "Platform Points are a virtual item you can spend in the app. They are not cash and cannot be withdrawn directly." | "wallet", "cash balance", "withdraw your points", "e-money" |
| Cashback eligibility | "Earn PP cashback on eligible card-paid purchases at business merchants with MNS of at least EGP 150. Points paid portion earns no cashback." | "Earn cashback on everything you buy" (without conditions) |
| Promo Window | "Aura funds base cashback for your first three calendar months with each new business, starting from your first qualifying completed purchase there." | "Three months of free cashback at every merchant" (without conditions); "active merchant month"; "launch period" |
| After window | "After that, cashback depends on the business enabling and funding it." | "Cashback stops forever"; "Aura always funds three months" |
| Cap | "There is no monthly user cashback cap; a per-user anti-fraud ceiling and tiered per-transaction caps can limit future accrual, but already-credited PP is not forfeited." | "20,000 EGP cap", "20K cap", "cap takes your points" |
| Expiry | "Promo Points expire after 24 consecutive months of account inactivity, with at least 30 days' notice. Funded and Purchased Points have no time-based expiry while your account is open and in good standing." | "Points never expire"; "All points expire after 24 months" |
| Conversion | "A finalized gift or donation converts to the recipient's separate Payout Balance (EGP) after Aura's 50% all-in conversion commission (typically around 50%)." | "5% social fee"; "2% withdrawal fee"; "recipient gets your Points" |
| Withdrawal | "Payout Balance withdrawal is not available at MVP; it is Stage 2 only through a licensed partner, with minimum EGP 100, KYC, and holds." | "Cash out now/soon"; "withdraw after 14/21/30 days" without Stage-2 condition |
| Purchased PP | "Available at Stage 2 only, subject to age and licensing." | "Buy points now"; store price promises |
| Delivery | "Delivery fees and tips are separate from item prices and cashback. Tips are 100% passed to the rider." | "Delivery is included in cashback"; "Tips help Aura" |
| Referral | "Aura does not have a paid referral program." | "Refer and earn"; "invite bonus"; "referral commission" |
| Guarantees | "Here is the observed performance and the full cost breakdown." | "Guaranteed customers / income / ROI" |
| Subscription | "Software plans add features; they do not change POF or cashback." | "Upgrade to lower your POF / earn higher cashback" |

## 11.4 Store / Landing Page Disclosure Snippets

Every consumer landing page, app-store description, and launch asset must include (or link to) these plain-language disclosures:

* PP is a virtual item with no monetary value outside the app; no direct withdrawal.
* Cashback is earned only on the card-funded share of eligible purchases at business merchants (MNS ≥ EGP 150); no cashback on PP-paid portions or individually listed items.
* Aura funds base cashback for each user–merchant pair's first three calendar months from the first qualifying completed purchase, subject to Aura budgets (per-merchant EGP 50,000/month across all its customer windows; pilot aggregate budget). After the window, cashback depends on the merchant enabling and funding it; merchant match can add more.
* There is no user-facing monthly cashback cap and no cap forfeiture of credited PP; tiered per-transaction caps and an anti-fraud risk ceiling limit future generation.
* Promo PP expires after 24 consecutive months of account inactivity with ≥30 days' notice; Funded/Purchased PP do not expire on time while the account is open and in good standing; deletion (after 30-day grace), ban, or termination forfeits remaining PP without refund except where mandatory law requires otherwise.
* Gifts/donations, if available, require sender 18+ (local majority; 19+ South Korea), convert to the recipient's Payout Balance after the 50% all-in default commission, and never credit PP to the recipient. Withdrawal is Stage 2 only (MVP unavailable).
* Delivery fees and tips are excluded from cashback; fee split and 100% tip pass-through disclosed where delivery is live.
* Referral: no paid referral program.

## 11.5 Consumer FAQ / Scripts (GTM Version)

These are short GTM-facing versions; Phase 5.2 S1–S15 governs CX detail.

| Question | Approved answer |
|---|---|
| "What are Platform Points?" | "Platform Points (PP) are a virtual item you spend inside Aura. They have no value outside the app and can't be withdrawn directly." |
| "How does cashback work?" | "For eligible card-paid purchases at business merchants of at least EGP 150, base cashback is 45% of the POF on the card-funded share. If you pay partly in Points, only the card-paid part earns cashback. Individually listed sellers never earn cashback." |
| "How long does Aura fund cashback?" | "For each business you buy from, Aura funds base cashback for three calendar months starting at your first qualifying completed purchase there, subject to launch budgets. After that, cashback at that business is off unless the business enables and funds it." |
| "Is there a monthly cap?" | "There is no monthly user cashback cap and no program cap can take back credited Points. Per-transaction eligible-amount caps and an anti-fraud ceiling can limit how much new cashback is generated on very large or unusual activity." |
| "Can I withdraw my Points?" | "No. Points are spend-only. If you send a gift or donation (when available), it can convert to the recipient's separate Payout Balance after the disclosed commission; Payout Balance withdrawal is Stage 2 only and not available at MVP." |
| "What happens to my gift if it's declined?" | "If a gift is declined or not accepted within 72 hours, the exact Points return to you with no commission. A donation can be declined within 7 days and is fully reversed." |
| "Can I buy Points?" | "Not at MVP. Purchased Points are Stage 2 only." |
| "What if I delete my account?" | "Deletion has a 30-day grace period. At effective deletion, remaining Points are forfeited without refund except where law requires otherwise." |
| "Does delivery earn cashback?" | "No. Delivery fees and tips are separate and never count toward cashback. Tips go 100% to the rider." |

---

# 12. Local Partnerships and Merchant Champions

## 12.1 Local Launch Partnerships

Potential partners: shopping destinations, coworking spaces, gyms, universities, residential communities, local media, event organizers, business associations, community groups.

**Partnership test:**

```text
Partner Reach
+ Local Relevance
+ Merchant Access
+ Measurable Activation
```

A partnership that produces impressions but no meaningful marketplace participation is not a successful GTM channel.

**Partner engagement rules:**

* No sponsorship fee or co-marketing fee unless approved in the GTM operating budget and documented.
* No partner gets special POF, cashback, or referral economics.
* Source tracking via unique link/QR (`local_partnership` with partner label).
* Report activation, transactions, repeat behavior, and merchant leads back to the partner; never share customer PII.
* Written partner brief covering approved claims, prohibited claims, age restrictions, and disclosure links.

## 12.2 Merchant Champion Program

A small group of early merchants can become launch champions. Champions may receive:

* direct founder support,
* onboarding assistance,
* early product access,
* feedback channels,
* launch materials,
* case-study opportunities.

The program's purpose is operational learning and local credibility. It is **not** based on permanently discounted platform economics, POF rebates, or referral rewards. Champion content is reviewed against §11.3 before publication.

---

# 13. Local Launch Campaign Playbook

## 13.1 Campaign Types

| Campaign | Purpose | Example mechanics | Stage |
|---|---|---|---|
| Merchant launch kit | Drive first customers to a new merchant | QR table tent, staff script, Instagram story template, first-activity highlight | Stage 1+ |
| District discovery | Build awareness and app opens in the district | Neighborhood guide, map-based content, local creator visits, partner distribution | Stage 2+ |
| Category spotlight | Densify a category | "Best coffee in [district]" guide; category landing page; merchant stories | Stage 2+ |
| In-store QR push | Convert existing footfall | Window clings, receipt inserts, counter cards | Stage 1+ |
| Merchant onboarding clinic | Increase activation quality | Group session + 1:1 cost simulator + quiz | Stage 0–1 |
| Local partner activation | Reach a community | Co-branded launch weekend, community event, campus/residential program | Stage 2+ |
| Paid acquisition test | Evaluate CAC channel | Capped search/social campaign to district landing page with source tag | Stage 2+ (after gates) |

## 13.2 Campaign Brief Template

Every campaign (including small ones) must document:

```text
Campaign ID / name:
GTM stage and district:
Objective (hypothesis):
Audience:
Offer / message (approved claims only):
Channels and source identifiers:
Start / end date:
Budget and funding source (GTM operating / merchant-funded / none):
Owner:
Primary metric:
Guardrail metrics:
Decision rule / review date:
Disclosures required (PP virtual item, Promo Window, no referral, etc.):
```

No campaign may run indefinitely without evaluation. No campaign may offer a monetary reward not defined in Phase 3.

## 13.3 Launch Promotion Rules

Approved launch promotion mechanics:

1. **Merchant-funded offers/discounts** published by the merchant (e.g., a discounted activity price). Price transparency applies; MNS = gross sale − merchant discount; POF applies to MNS. Aura does not change POF.
2. **Aura-funded Promo base cashback** through the pair Promo Window, within `Launch_Subsidy_Budget` and per-merchant budget. This is automatic and rule-based, not a discretionary campaign.
3. **Merchant-funded cashback/MUCM campaigns** configured by the merchant (time-boxed MUCM uplift is permitted within 0/50/75/100% and monthly cap; default off after window).
4. **Non-financial marketing** (visibility, content, launch kits, events, badges) with no monetary value and no effect on POF or cashback.
5. **Paid media** inside the GTM operating budget with caps and source tracking.

**Not permitted without a Phase 3 amendment and ledger design:**

* signup bonus, first-transaction cash bonus, paid referral reward, referral match/subsidy;
* extra Aura-funded cashback above the 45%-of-POF formula;
* "double points" or promotional cashback multipliers funded by Aura;
* free or discounted POF, subscription-rate discounts, or welcome rates;
* delivery fee subsidies or tip subsidies that distort MNS/POF;
* any cash equivalent or withdrawal offer for PP.

## 13.4 Example Campaign Briefs

**Example 1 — In-store QR launch (Stage 1):**

```text
Objective: test whether merchant-led QR exposure produces activated users.
Audience: existing customers of 10–20 pilot merchants.
Channels: in-store QR (merchant_qr), staff script, receipt insert.
Duration: 14 days.
Budget: EGP 0 media; launch kit printing within GTM operating budget (cap EGP 5,000).
Primary metric: activated users / QR scan sessions.
Guardrails: discovery-to-transaction ≥5%; merchant comprehension quiz ≥80%; support contacts per 100 transactions.
Decision: scale kit to all pilot merchants if scan-to-activation meets threshold and no disclosure complaints.
```

**Example 2 — Category spotlight (Stage 2):**

```text
Objective: increase discovery in C1 while testing organic content quality.
Audience: district users interested in food & beverage.
Channels: organic social (organic_social), neighborhood guide (organic), merchant stories.
Duration: 21 days.
Budget: GTM operating EGP 20,000 cap.
Primary metric: meaningful discovery rate; completed transactions per 1,000 activity views.
Guardrails: no guaranteed-claims complaints; PP comprehension ≥80%; delivery/cashback disclosures present.
Decision: continue only if incremental transactions per 1,000 sessions beat district baseline and merchant value remains positive.
```

**Example 3 — Paid search test (Stage 2/3, after gates):**

```text
Objective: measure CAC of high-intent local search.
Audience: searches for [district] [category].
Channels: paid_search with UTM source.
Duration: 30 days, capped daily spend.
Budget: GTM operating EGP 100,000 cap.
Primary metric: cost per completed transaction (not cost per install).
Guardrails: refund rate, cancellation, support contacts, retention signal.
Decision: scale only if cost per incremental transaction is below contribution and no retention degradation.
```

---

# 14. Merchant Retention and Success Playbook

## 14.1 Retention Principle

Merchant retention depends on recurring evidence of value. The merchant experience should continuously answer:

> "What did Aura produce for me?"

## 14.2 Merchant Success Review Cadence

* **Week 1 after activation:** onboarding completion, first activity performance, launch kit usage.
* **Week 2:** first transactions, configuration check, statement review.
* **Day 30:** activity refresh, first-repeat behavior, first Promo Window roll-off review if applicable.
* **Monthly thereafter:** dashboard review (views, meaningful actions, completed transactions, new/repeat customers, MNS), statement reconciliation, cost simulator re-run, post-window prompt check.

Agenda template:

```text
1. Activity supply: live activities, freshness, refreshes.
2. Discovery: views, meaningful actions, conversion.
3. Commerce: completed transactions, MNS, refunds, chargebacks.
4. Customer mix: new vs repeat customers (aggregate; no PII).
5. Window/funding: customers in window, rolling off in 30 days, Aura budget use.
6. Cashback/config: current MUCM, cashback-enabled state, monthly cap, cover mode.
7. Delivery (if used): orders, split, rider issues.
8. Statement: charges, Reserve Deposit memo, payouts, open issues.
9. Merchant actions for next month.
10. Feedback/roadmap (entitlements, not rate discounts).
```

## 14.3 Merchant Health States and Interventions

| Health state | Signal | GTM action |
|---|---|---|
| New | Onboarded, not yet published | Onboarding completion call; create first activity together |
| Activated | Published and exposed, no transaction yet | Coach on activity quality, pricing clarity, launch kit use, customer messaging |
| Growing | Increasing transactions / repeat customers | Introduce cost simulator, post-window prompt preview, campaigns, statement review |
| Stable | Consistent activity and transactions | Regular reviews; measure VAL-012; explore subscriptions/ads/AI where valuable |
| At Risk | Declining activity or transaction trend, unresolved issue | Diagnostics: freshness, price parity, staff script, support issue, config confusion; escalate if operational |
| Inactive | No activity/transactions | Reactivation outreach; simplify; no unauthorized discount or rate change |
| Churned | Stopped participating | Exit interview; record reason; fix systemic issues |

## 14.4 Churn Reasons and Responses

| Reason | Response |
|---|---|
| "No customers came" | Review activity quality, category fit, launch kit execution, discovery exposure; set clear expectations |
| "Customers didn't return" | Review repeat rate and post-window cashback choices; coach on activity refresh |
| "I don't understand the fees" | Re-run cost simulator and statement walkthrough; check onboarding quiz gaps |
| "Why did cashback change after three months?" | Explain pair Promo Window; show dashboard rolling-off count; offer pre-enable prompt and cost simulator |
| "Unexpected cashback charge after I enabled it" | Review config effective timestamp, monthly cap, statement lines, and prompt/consent record; escalate if missing disclosure |
| "The subscription didn't lower my fee" | Restate subscription neutrality; correct any prior misstatement; escalate sales-script issue |
| "I expected referral income" | Clarify no paid referral program exists; non-financial attribution only |
| "Operational/support problem" | Escalate per CX ladder; track time to resolution |

---

# 15. Consumer Retention Playbook

Retention should come from real utility, not from incentives alone.

1. **Fresh discovery** — there is always something new to discover; merchants maintain current activities.
2. **Personal relevance** — recommendations improve based on location, saves, follows, and activity.
3. **PP utility** — PP is spendable at merchants; users see the EGP-equivalent value and clearly understand it is not cash.
4. **Relationships** — following businesses creates connection and follow-persistence on the map.
5. **Convenience** — discovery, business details, booking/ordering, payment, and PP tender in one flow.
6. **Trust** — honest disclosures, price parity, no hidden fees, no cap forfeiture, reliable support.

**Retention communications rules:**

* Transactional receipts, status updates, and service notices are always allowed as required.
* Promotional pushes require marketing consent and respect frequency limits.
* Promo PP inactivity-expiry notice must be sent at least 30 days before expiry (in-app and email/SMS where available), stating amount and date.
* Never imply withdrawal of PP or availability of Stage-2 features.
* No paid referral solicitations.

---

# 16. Delivery, Social, and Stage-Gated Messaging

## 16.1 Delivery (only if/when live)

If delivery is live in a pilot:

* Show delivery fee as a separate line item; never embed it in item prices.
* Split: **11% Aura / 89% rider** of the delivery fee; **100% of tips** pass to the rider. Tips are never Aura revenue.
* Delivery fees and tips are excluded from MNS, POF, cashback, CEM, and Promo Window calculations.
* No surge pricing; no small-order penalties.
* Where a third-party rider (e.g., BBM) is used, tell the user before payment that times may exceed merchant-delivered orders.
* Example disclosure: EGP 25 delivery fee → EGP 2.75 Aura delivery platform revenue, EGP 22.25 rider; EGP 10 tip → EGP 10 rider; total rider EGP 32.25.
* Merchant statements show the delivery split separately; delivery never changes POF.

If delivery is not live, do not advertise delivery capability or include delivery promises in launch assets.

## 16.2 Social Gifts and Donations (conditional at MVP; Stage 2 where deferred)

Gifting/donations are live **only if** legal confirms MVP accrual of a non-withdrawable Payout Balance is permissible. Otherwise social conversion defers to Stage 2. If enabled:

* Sender 18+ (local majority; 19+ South Korea); recipient withdrawal eligibility (Stage 2) also age/KYC-gated.
* Gifts: 72-hour escrow; decline/timeout returns exact original PP lots, no commission.
* Donations: minimum EGP 5; 7-day decline window; provisional non-withdrawable Payout credit; decline reverses and restores exact PP lots.
* Conversion commission default 50% all-in; recipient receives Payout Balance (EGP), never PP; Payout Balance is not spendable, transferable, giftable, or convertible to PP.
* No self-gifting/self-donation, gift rings, third-party resale, or trading. Velocity caps apply.
* Withdrawal remains OFF at MVP. If a user asks when they can withdraw: use Phase 5.2 S2/S14 — "not available at MVP; Stage 2 only; no launch date can be promised."
* Chat gift minimums by verified followers only if chat gifting is live: <1,000 free; 1,000–1,999 PP 5; 2,000–3,999 PP 10; 4,000–7,999 PP 15; ≥8,000 PP 20. Verified follower = KYC Tier 1+ verified, account age ≥90 days, not fraud-flagged.

**GTM rule:** Do not use gifts/donations as a headline acquisition promise. Any mention must clearly state "if available", "not withdrawable at MVP", and the commission. Do not target minors or run "earn by receiving gifts" claims.

## 16.3 Purchased PP and Virtual Card POS (Stage 2 only)

Neither is available at MVP. GTM must not market them as live or "coming soon" with a date. If asked, use approved language:

> "That feature is planned for a later stage and isn't available at MVP. I can't give you a launch date, but I can explain how it will work once enabled."

When Stage 2 is approved (per Phase 4 §23), pre-launch education may cover:

* Purchased PP age 18+/19+ South Korea, spending limits, taxes, FX fees;
* web vs App Store/Google Play pricing: `In_App_Price_pre_tax = P0 ÷ (1 − store_commission_rate)`; e.g., P0 EGP 100 → EGP 142.86 at 30%, EGP 117.65 at 15%, rounded to store tier plus tax;
* refunds: App Store/Google Play via the store; web via Aura support; unspent balance only; spent/gifted/converted generally non-refundable except where law requires;
* chargebacks may freeze balances, create negative balances, and ban;
* virtual card POS: no cash withdrawal; merchant/item eligibility; POF/cashback only for verified business merchants on eligible items; individually listed items POF only with no cashback.

---

## 16.4 Reality Expansion (Decision #214): Random, Play, Group Events, C2C, Hire — Date/Wagering Gated

GTM for the expansion follows the same density-first sequence (§4–§5): the pilot district proves entertainment/discovery depth first; expansion features launch into that density, never as cold-start substitutes.

| Feature | GTM motion |
|---|---|
| **Random** | Demand-side delight feature: launch messaging "one nearby thing worth doing — no scrolling." Merchant-assisted: businesses benefit when their discount/game/event is the Random pick; never sold as placement (organic rules §16/§11 apply). |
| **Group Events** | Community/compounds/cafés as host supply; merchant launch kits (§10.2) may showcase hosted gatherings. Free hosting allowance is the onboarding ramp; repeat hosting is the retention metric (§18). |
| **Play — sponsored** | **Venue/organizer-led supply:** padel/sports courts, clubs, and cafes sponsor tournaments (winner coupon/medal/prize) as advertising — recruit via §12 partnerships with prize-fulfillment accountability. Sponsored games are always free to enter: market them as no-cost participation, never gated. |
| **Play — regular** | User-created races/checkpoint games seeded by power users/creators in the pilot district; creation allowance + subscription/per-use is introduced only after organic creation volume exists. |
| **C2C Sell/Buy** | Individual-seller supply from existing users (phones, laptops, cars); buyer demand rides merchant-led acquisition (§10.4 Tier 1). Message honestly: individual terms, no cashback. |
| **Hire/Get Hired** | Person tasks: seed with neighborhood services. Business jobs: recruit via merchant pipeline (§7–§8) — cafes/restaurants (waiter), support/reception roles; sell the per-successful-hire fee as pay-per-result vs. classifieds. |
| **Date / wagering** | **No GTM before legal/safety gates.** No launch dates, no teaser assets (Gate E discipline, §25). Supervised Date, if/when cleared, markets safety mechanics (18+, trusted contact), never location-sharing as a spectacle. |

## 16.5 Entitlement Messaging Guardrails

- Free limits are communicated as allowances ("2 game creations free every day — joining is always free"), never as subscription traps; the two paid options (subscribe / pay-per-use) are always shown together with prices before commitment.
- Prohibited: implying sponsored games require payment/subscription, implying subscriptions discount transactions/cashback, or using Random to steer paid placement without label (organic integrity, §11.3).

---

# 17. Channel Strategy, Attribution, and Measurement

## 17.1 Channel Plan

| Channel | Source ID examples | Entry condition | Budget | Primary KPI | Guardrails |
|---|---|---|---|---|---|
| Merchant customers / in-store | `merchant_qr`, `merchant_instagram`, `merchant_whatsapp`, `merchant_instore` | Merchant activated | Launch kit / GTM ops | Activated users; first transaction | Support contacts; comprehension |
| Non-financial share | `share_link`, `invite_share` | Product share feature live | EGP 0 incentives | New-user activation; no reward expectation | Must not create reward/commission; monitor complaints |
| Organic content | `organic_social`, `organic_search`, `organic_content` | Stage 1+ | Content production in GTM ops | Activity views → transactions | Claim compliance; no misleading virality |
| Local partnerships | `local_partnership` + partner label | Partner brief signed; source tracking live | GTM ops cap | Merchant leads activated; user transactions | Activation over impressions; no special economics |
| Merchant introductions | `merchant_intro` | Existing merchant refers another business (no reward) | EGP 0 | Qualified merchant activation | No referral fee/match/ledger entry |
| Paid social/search | `paid_social`, `paid_search` | Stage 2+ and gates met | Capped campaign | Cost per completed transaction; incremental contribution | No install-only scaling; retention check |
| Events / community | `community_event`, `event_qr` | Stage 2+ | Per-event cap | Attendee activation and transactions | Data consent; age rules |
| Direct | `direct` | Always | — | Baseline | — |

## 17.2 Attribution Rules

* Every channel has a source identifier captured at first touch (or last non-financial touch documented in the campaign brief).
* Source identifiers are stored in analytics only; they must never create a reward, commission, match, subsidy, or transaction-level financial linkage.
* UTM/link parameters must be documented in the campaign brief and dashboard dictionary.
* No individual-customer PII is shared with partners/merchants. Report aggregates only.
* Attribution reports distinguish "Aura-attributed" from "incrementally caused" where possible.

## 17.3 Non-Financial Share Attribution Only

Allowed:

* A share/invite link or code that sets an `acquisition_source` analytics field.
* Campaign/source reporting by cohort.

Prohibited:

* Any reward to sender or recipient.
* Any referral commission, match, subsidy, or bonus.
* Any referral ledger account or transaction-level commission calculation.
* Any subscription plan sold on referral tooling.
* Any claim that sharing earns money or points.

## 17.4 Channel Evaluation

Evaluate each channel across three dimensions:

```text
Volume
+ Quality
+ Economics
```

High volume with weak retention is not sufficient. High conversion with unsustainable acquisition cost is not sufficient. High merchant signups without merchant activation is not sufficient.

Report for every channel:

* spend,
* activated users/merchants,
* completed transactions,
* cost per activated user and per completed transaction,
* 30-day retention (when observable),
* incremental contribution where a control exists,
* support/complaint rate,
* disclosure comprehension.

---

# 18. GTM Metrics and Dashboard

The GTM dashboard must present server-sourced metrics with formulas from Phase 4 v2 §25. Metrics are reported by district, stage, cohort, and channel.

## 18.1 Supply

```text
Prospects contacted
Qualified merchants
Discovery meetings held
Merchant qualification → demo conversion
Onboarded merchants
Verified merchants
Activated merchants (Activated Rate)
Commercially Activated merchants (first transaction)
Active merchants (verified business with activity or transaction in 30 days)
Activity creation, refresh, and 30-day survival
Merchant retention (D60)
```

## 18.2 Demand

```text
Acquisition source mix (non-financial; no referral metrics)
Installs / registrations
Activated users
New users viewing ≥1 activity
Activity views
Meaningful discovery action rate
Commercial action rate
Checkout starts
```

## 18.3 Commerce

```text
Completed eligible transactions
MNS
GMV
Discovery-to-transaction rate
Payment completion rate
Repeat transaction rate
Refund rate / chargeback rate
PP-tender share (PP-only, partial PP/card, card-only)
```

## 18.4 PP, Cashback, and Promo Window Health

```text
PP credited (EGP eq; internal class split)
PP spend rate / PP redeemer rate
Cashback on PP-funded share (must be 0)
PP outstanding liability / reserve backing coverage (must be 100%)
No-cap-forfeiture incidents (must be 0)
Valid Promo Window state rate (must be 100%)
Promo Window active pairs
Pairs rolling off in 30 days
Pre-enable prompt delivery ≥30 days (must be 100%)
Pre-enable prompt review rate (target ≥60%)
Post-window enablement rate (target ≥40%)
MUCM distribution (0/50/75/100%)
Cover-mode adoption
Aura budget pause incidence
Per-merchant Aura budget utilization (EGP 50,000/month cap)
Guardrail D utilization vs Launch_Subsidy_Budget
```

## 18.5 Retention and Merchant Value

```text
D7 / D30 retention (target D30 ≥20%)
Incentive-dependency check
Repeat customers (aggregate)
Merchant Incremental Gross Profit (method-labeled)
Merchant Aura Economic Cost
VAL-012 pass rate (>50% of sufficiently active merchants)
Merchant-funded cashback (base + MUCM + cover)
PP Reserve Deposit memorandum
```

## 18.6 Economics and GTM Efficiency

```text
POF revenue
Aura-funded Promo cost
PTC / PTC_Final
PTC / MNS
Guardrail A / B / D compliance (100%)
Six-ledger reconciliation difference (EGP 0)
Delivery platform revenue (11%) / rider earnings (89% + 100% tips) — if delivery live
Conversion commission revenue (if live)
GTM spend by channel
Cost per activated merchant
Cost per transacting user
Cost per completed transaction
Support contacts per 100 transactions
Disclosure quiz scores (merchant/user)
```

**Explicitly excluded metrics:** referral cost, referral signups, referral transaction share, referral subsidy, referral-attributed transactions, referral ROI, referral conversion. These metrics do not exist.

## 18.7A Expansion Health (Decision #214)

| Metric | Use |
|---|---|
| Random→offline action rate | H12a (Phase 4 §15A) |
| Hosted events + repeat-host rate | Community supply health |
| Sponsored games published + prize fulfillment rate | Organizer demand + accountability |
| Regular games created/joined/finished | Play liquidity (creations ≠ joins) |
| C2C listings + sell-through | Marketplace supply/demand |
| Tasks completed/released; jobs → confirmed hires | Work liquidity; fee-dispute watch |
| Limit-hit → subscribe/per-use conversion | Entitlement economics (§16.5 honesty checks) |
| Safety reports per feature | Hard pause input (§24) |

## 18.7 Dashboard Cadence

* **Daily during pilot:** payment failures, PP ledger reconciliation exceptions, fraud/freeze alerts, support escalations, campaign spend pacing.
* **Weekly:** funnel, supply pipeline, activation, transaction, comprehension, budget utilization, GTM spend vs plan.
* **Monthly:** Phase 4 gate scorecard, VAL-012, retention cohort, channel economics, budget review, pre-enable prompt/enablement rate, risk-controls review.

---

# 19. GTM Experimentation Framework

Every GTM experiment must define: hypothesis, stage, audience, channel, budget, expected outcome, primary metric, guardrail metrics, duration, stopping rule, decision rule, owner. Experiments may not alter economic rules or promise gated features.

## 19.1 GTM Experiment Library

| ID | Hypothesis | Arms | Primary metric | Guardrails | Decision rule |
|---|---|---|---|---|---|
| GTM-EXP-01 | Scripted cost-simulator onboarding improves comprehension and post-window quality | Scripted simulator + quiz vs basic demo | Merchant quiz score; post-window enablement with retention | Support contacts; prompt complaints | Adopt scripted if comprehension ≥80% with no increase in support burden |
| GTM-EXP-02 | Staff script + QR outperforms QR-only for merchant-led activation | QR + script + table tent vs QR only | Activated users per 100 scans; first transaction | Staff time; complaint rate | Adopt kit if activation improves without misleading claims |
| GTM-EXP-03 | Earlier pre-enable prompt (45 days) improves prompt review vs 30 days | 45-day prompt vs 30-day prompt | Prompt review rate; post-window enablement | Merchant complaints; unintended enablement | Adopt earlier only if review improves and no confusion |
| GTM-EXP-04 | Partner co-branded event drives higher quality than generic campus flyers | Partner event vs flyer | Completed transactions per attendee | Consent; comprehension | Scale winning channel with cap |
| GTM-EXP-05 | Neighborhood guide content produces more incremental transactions than paid search at equal spend | Organic content vs paid search | Incremental completed transactions per EGP | Retention; support | Shift budget to better incremental channel; no long-term blind spend |
| GTM-EXP-06 | Non-financial share link improves acquisition learning without reward expectations | Share link on vs off | Activation and source coverage | % users expecting reward; complaints | Keep only if no reward expectation and comprehension stays high |
| GTM-EXP-07 | Merchant success review at day 7 + day 30 improves activation/retention | Structured review vs standard support | First transaction; D60 retention | Ops workload | Adopt if retention/activation improves within capacity |
| GTM-EXP-08 | Local partner QR on receipts compared with in-store QR | Receipt QR vs table QR | Scan-to-transaction | Fraud; support | Adopt if incremental and no QR fatigue |

## 19.2 Experiment Rules

* Stage 2 gated features are never part of GTM experiments.
* No experiment may offer extra monetary rewards outside Phase 3.
* Experiments involving users must have consent where required and data-minimization rules (Phase 4 VAL-009).
* Segment by district, category, cohort, channel; report aggregate with sample size; do not overclaim small samples.

---

# 20. GTM Budgets and Spend Controls

## 20.1 Budget Rules

1. **No campaign without a cap, objective, conversion event, source identifier, and owner.**
2. **No campaign runs indefinitely**; every campaign has a review/stop date.
3. **Paid acquisition scales only on incremental completed transactions**, not installs.
4. **No reclassification of Promo budget as marketing spend** or vice versa; ledgers are separate.
5. **No off-ledger rewards, rebates, or credits.**
6. **Any campaign expected to exceed its cap requires written approval** from the GTM Lead and Finance owner; total GTM spend stays within the approved launch plan.
7. **Monthly budget review** compares:
   * `Launch_Subsidy_Budget` utilization and pause incidence;
   * GTM operating spend by channel vs plan;
   * merchant-funded campaign spend (not Aura cost).
8. **Guardrail D cannot be exceeded** by GTM activity. If Aura Promo budget is exhausted, customer-facing promises must reflect that cashback pauses; campaigns must not imply Aura-funded cashback will always be available.

## 20.2 Budget Justification Template

```text
Requested amount:
Funding source (Launch_Subsidy_Budget / GTM operating / merchant-funded):
Stage and gate condition:
Channel/campaign:
Expected outcome (primary metric):
Conversion event and attribution source:
Guardrail metrics and stop conditions:
Start/end date:
Owner / approver:
Review date:
```

---

# 21. GTM Operational Model, Roles, and Cadence

## 21.1 Roles

| Function | Responsibilities |
|---|---|
| **Founder / Commercial Lead** | Merchant recruitment, major partnerships, launch strategy, champion relationships, commercial feedback |
| **GTM Operations** | Onboarding, merchant support, launch kit delivery, campaign setup, prompt follow-up, pipeline hygiene |
| **Product** | Funnel analysis, user/merchant feedback, experiment design, dashboard requirements, feature gating enforcement |
| **Finance / Risk** | Budgets, PP ledger and reserve reconciliation, Guardrail A/B/D monitoring, fraud controls, refunds/chargebacks |
| **Support / CX** | Case handling per Phase 5.2, scripts, escalation, disclosure complaints, stage-gated responses |
| **Legal / Compliance** | Stage-2 gates, partner agreements, age controls, claims review, privacy/PDPL, consumer protection |
| **Engineering / Data** | Event instrumentation, source tracking, metric pipelines, idempotency, ledger integration |

## 21.2 Operating Rhythm

* **Weekly GTM review (60 min):** supply pipeline, activation, funnel, transactions, comprehension, budget pacing, experiments, support issues, blockers.
* **Weekly risk/ledger scrub:** PP/reserve, six-ledger reconciliation exceptions, refunds/chargebacks, budget pauses, cover-mode events, fraud flags.
* **Monthly gate review:** Phase 4 gate scorecard, VAL-012, cohort retention, channel economics, stage readiness, `Launch_Subsidy_Budget` review.
* **Stage transition review:** formal signed decision before advancing a stage; record fact / interpretation / decision.

## 21.3 Sales Pipeline Management

Maintain the pipeline in a shared tool with the fields in §7.4. Weekly review must answer:

* where is supply acquisition breaking (prospect → qualified → demo → onboarding → verified → first activity → first transaction)?
* which sources produce Activated and Commercially Activated merchants?
* which merchants are at risk and why?
* which onboarding steps show comprehension failures?

---

# 22. Local Market Expansion Rules

## 22.1 Geographic Sequence

```text
District
    ↓
Adjacent District
    ↓
District Cluster
    ↓
City Cluster
    ↓
City
```

Aura does not intentionally open large empty geographic areas.

## 22.2 GTM-001 — Expansion Gate

Aura expands from one geographic unit to another only after the existing market satisfies the Phase 4 scale gate (Gate D, §25).

Expansion without validated density is prohibited as the default strategy.

## 22.3 New Market Launch Sequence

When entering a new district after Gate D:

```text
Market Research & District Scoring
    ↓
Merchant Recruitment (Stage 0)
    ↓
Onboarding, Verification, Cost Simulator, Quiz
    ↓
Activity Density
    ↓
Seed Users via Merchant Launch Kits
    ↓
Controlled Transactions
    ↓
Public Opening (Stage 2 criteria)
    ↓
Local Expansion & Gate D Review
```

The new district does not open merely because the city has spare geographic capacity. A new district repeats the relevant Stage 0–2 readiness checks; it does not inherit a "launched" label without local supply and activation.

## 22.4 City Expansion Criteria

Before entering a new city, the current city cluster must demonstrate:

* sufficient active merchant density and sustained activity creation;
* meaningful user activity and repeat discovery;
* recurring transactions and stable payment completion;
* measurable merchant value (VAL-012 pass for majority of sufficiently active merchants) and acceptable retention;
* Phase 3 guardrails satisfied (A/B/D, reserve backing, six-ledger reconciliation);
* support workload manageable without unsustainable manual effort;
* GTM acquisition economics understood by channel.

---

# 23. Launch Readiness Checklists

## 23.1 Stage 0 — Market Preparation

```text
□ District selected and scored ≥70/100
□ 10–20 committed businesses identified
□ 30+ planned activities drafted
□ 20–30 business interviews and 30–50 consumer interviews completed (Phase 4 §24)
□ Baseline disclosure comprehension recorded
□ Legal accrual pre-screen requested/documented
□ Payment/verification path confirmed for pilot merchants
□ GTM scripts, claims guide, and merchant quiz ready
□ GTM operating budget and campaign brief templates approved
□ Support escalation path and Phase 5.2 scripts distributed
□ Stage 0 gate evidence signed
```

## 23.2 Stage 1 — Controlled Pilot

```text
□ 10–20 businesses onboarded and verified
□ 50–100 users recruited primarily through merchants
□ 30+ active activities
□ Payment reliability confirmed (≥95% success; unresolved double charges = 0)
□ PP ledger, class handling, reserve backing, and reconciliation tested
□ Promo Window logic and budget pause/cover-mode behavior tested
□ Cashback calculation, PP spend order, and PP-tender split tested
□ Zero cashback on PP-funded share verified
□ Refund/chargeback reversal and exact-lot restoration tested
□ Merchant statements reconcile to ledgers (≥1 full statement)
□ Merchant and user disclosure quizzes ≥80% aggregate
□ Support scripts and escalation ladder live
□ Event instrumentation and source attribution live
□ Legal gate status for social conversion recorded; zero live withdrawal
□ Stage 1 (Phase 4 Stages 2 + 3) gate evidence signed
```

## 23.3 Stage 2 — Local Public Launch

```text
□ Stage 1 exit criteria satisfied
□ 30–50 active businesses across ≥4 categories
□ 200–500 activated/active users
□ 60+ active activities
□ Recurring transactions observed
□ All disclosure surfaces live (landing page, app store, receipts, checkout)
□ Pre-enable prompt live and tested ≥30 days before earliest window end
□ Budget pause communications and cover-mode explainer tested
□ Bundle of merchant success assets and day-7/day-30 reviews active
□ GTM spend plan approved; paid acquisition gates defined
□ Risk/fraud monitoring and budget alerts live
□ Public-launch gate evidence signed
```

## 23.4 Stage 3 — Local Expansion

```text
□ Stage 2 (Phase 4 Stage 4) dataset collected
□ VAL-012 passes for >50% sufficiently active merchants
□ D30 retention ≥20%; incentive dependency reviewed
□ PP Spend Rate ≥40% within 60 days; PP Redeemer Rate ≥50%
□ Post-window enablement ≥40%; prompt review ≥60%; prompt delivery ≥30 days 100%
□ Guardrails A/B/D compliance 100%; per-merchant budget 100%
□ PP reserve backing 100%; six-ledger reconciliation EGP 0
□ Launch_Subsidy_Budget utilization reviewed and approved
□ Delivery (if live) verified 11/89 + 100% tips, exclusion from MNS/POF
□ Expansion plan, budgets, and new-district readiness approved
```

## 23.5 Stage-2 Gated Feature Readiness (GTM must not activate)

Before any Stage-2 feature is marketed or enabled, Phase 4 Stage 4B gates (legal opinion, licensed partner agreements, KYC/AML tooling, holds, destination verification, withdrawal controls, Purchased PP pricing/refund rules, POS controls, sandbox reconciliation) must be satisfied and signed. Until then, GTM claims remain strictly "not available at MVP / Stage 2 only / no launch date."

---

# 24. Launch Failure Modes and Risk Controls

## 24.1 Failure Modes

| Failure mode | Signal | Response |
|---|---|---|
| **Empty map** | Too few active activities per district | Narrow geography; focus onboarding on activity freshness |
| **Dead merchants** | Join but never publish | Onboarding completion call; simplify first activity; verify profile |
| **Tourist users** | Explore once and never return | Improve discovery relevance, activity quality, repeat value |
| **Incentive dependency** | Transactions only under unusually high rewards | Review reward incrementality; reduce Aura Promo spend before changing rates; run Phase 4 EXP-01 |
| **Merchant dependency** | One/two merchants dominate | Recruit complementary supply; concentration plan (§5.3) |
| **Paid acquisition leakage** | Accounts but no transactions | Stop/pause channel; shift to merchant-led/partners; track cost per completed transaction |
| **Commercial friction** | Merchants see cost > value | Review VAL-012; fix statement comprehension, category fit, and pricing clarity |
| **Operational overload** | Manual onboarding/support not scalable | Automate after process is understood; prioritize self-serve guides and templates |
| **PP comprehension failure** | Users think PP is cash/withdrawable; complaints | Immediate copy/UX fix; retrain support; track complaints per 100 transactions; Phase 4 kill/pivot criteria |
| **Cap-forfeiture claim** | Any complaint that a cap took points | Investigate immediately; verify ledger; never dismiss; target 0 incidents |
| **Promo Window confusion** | Merchant surprised by post-window cashback charge or window behavior | Check prompt delivery/consent/quiz; freeze at-risk enablement until copy fixed |
| **Budget-pause surprise** | Merchant/customer unaware cashback paused | Show pause state and cover mode; improve dashboard/notifications; no implied guarantee |
| **Gated feature leak** | Any asset implies withdrawal/Purchased PP/POS live or dated | Pull asset immediately; retrain team; review approval log |
| **Delivery contamination** | Delivery fee/tip enters MNS/POF/cashback | Disable delivery; reconcile; fix before re-enable |
| **Conversion ledger mismatch** | Payout Credit not backed; exact-lot restoration error | Stop conversion; investigate; legal/partner escalation |
| **Underage exposure** | Campaign reaches minors for PP purchase/gifting | Pause campaign; review targeting/age gate; legal review |
| **Expansion safety incident** | Harassment/stalking pattern in a game or meetup; Hide-and-Seek abuse; supervision failure | Pause implicated feature exposure immediately; safety fix before any growth push; no marketing until cleared |
| **Entitlement backlash** | Users perceive free limits as bait (joining charged, hidden fees, auto-conversion) | Correct copy to §16.5 guardrails; verify joining/sponsored entry is free in-product; pause paid promotion |

## 24.2 GTM Risk Controls

| Risk | Control |
|---|---|
| Low merchant density | Narrow district; recruit complementary categories; partner outreach |
| Low user density | Increase merchant-led acquisition; launch kits; local communities |
| Low activity freshness | Merchant coaching; simplify activity creation; dashboard nudges |
| Low conversion | Improve offer quality, activity presentation, checkout flow |
| Low retention | Improve discovery relevance and repeat value; avoid masking with rewards |
| Low merchant ROI | Review VAL-012, disclosure, cost simulation, category fit |
| High CAC | Reduce paid acquisition; improve organic loops; channel caps |
| High Aura Promo cost | Enforce Guardrail D and per-merchant budget; review pause incidence and cover mode |
| High fraud | Risk controls, velocity caps, KYC/sanctions at gated stages, monitoring |
| Operational overload | Automate after process understood; templates; prioritize highest-value merchants |
| Regulatory/legal block | Keep affected feature OFF; record "Blocked on Legal Gate"; no launch date |

---

# 25. GTM Decision Gates

All gate decisions use the Phase 4 fact / interpretation / decision format and are signed by the owner with date.

## Gate A — Market Entry / Stage 0

Proceed to controlled pilot when:

* district scored and selected;
* Phase 4 Stage 1 gate passed (H1 ≥60% of ≥20 interviews score ≥3; H4 directional; baseline comprehension recorded; legal accrual pre-screen requested);
* 10–20 committed businesses and 30+ planned activities;
* initial launch partners identified (if used);
* GTM scripts/claims/quiz ready;
* operational capacity confirmed.

## Gate B — Controlled Pilot / Stage 1

Proceed when:

* initial merchants are verified and activated;
* activities are live;
* initial users recruited;
* Phase 4 Stage 2 gates passed (merchant activation ≥60%; meaningful discovery ≥25%; repeated discovery behavior; merchant quiz ≥80% aggregate; Promo Window explanation correct);
* Phase 4 Stage 3 minimum evidence + gates passed (§4.3.1);
* support, instrumentation, and ledger reconciliation operational;
* zero live withdrawal; social legal gate status recorded;
* readiness checklist §23.2 signed.

## Gate C — Public Launch / Stage 2

Proceed when:

* Gate B satisfied and public-launch readiness checklist §23.3 signed;
* all required disclosures live across landing/app/checkout/receipts/CX;
* pre-enable prompt and budget-pause playbooks tested;
* GTM operating budget and campaign caps approved;
* risk/fraud and budget alerts live.

## Gate D — Expansion / Stage 3

Proceed only when Phase 4 Stage 4 gate and scale-ready gate are satisfied:

```text
H1–H5 supported
AND payment reliability confirmed
AND VAL-012 passes for >50% sufficiently active merchants
AND D30 retention ≥20% and not incentive-dependent
AND PP comprehension ≥80%; cap forfeiture = 0
AND Promo Window correctness 100%; prompt ≥30 days 100%; prompt review ≥60%; enablement ≥40%
AND Guardrail A/B/D compliance 100%; per-merchant budget 100%
AND PP reserve backing 100%; six-ledger reconciliation EGP 0
AND Launch_Subsidy_Budget utilization reviewed and approved
AND delivery (if live) 11/89 + 100% tips verified and excluded from MNS/POF
AND GTM spend/economics and district concentration reviewed
```

Stage 4B gates are **not** required for MVP expansion; they are required before any Stage-2 feature goes live.

## Gate E — Stage-2 Gated Feature Launch (separate; not part of MVP GTM)

No GTM activity may announce or imply availability until Phase 4 §23 (Stage 4B) gates are signed. At that point GTM may publish Stage-2 education consistent with this playbook and Phase 5.2.

---

# 26. Phase 4.1 v2 Acceptance Criteria and Success Definition

Phase 4.1 v2 is complete when:

* [ ] It maps GTM Stages 0–3 to Phase 4 v2 Stages 1–4 and Stage 4B without ambiguity.
* [ ] It contains no paid referral growth, referral settings, referral revenue, referral cost metric, or referral campaign.
* [ ] Non-financial share/invite attribution is clearly separated from the financial ledger.
* [ ] Merchant recruitment, qualification, onboarding, configuration consent, pre-enable prompt, quiz, and success playbooks are actionable and aligned to Phase 3 funding rules.
* [ ] Consumer acquisition, launch kit, funnel, messaging, and FAQ assets reflect the Virtual Items Policy, Promo Window, PP classes, no-cap-forfeiture, conversion commission, age gates, and stage-gated withdrawal/Purchased PP/POS.
* [ ] Stage-2 gated features are never marketed as live or dated.
* [ ] All budgets are separated: `Launch_Subsidy_Budget`, per-merchant Aura budget, per-user risk ceiling, GTM operating budget, and merchant-funded spend.
* [ ] Campaign brief template, example briefs, experiment library, channel attribution, and dashboard metrics are included; referral metrics are explicitly excluded.
* [ ] Delivery is disclosed as 11% Aura / 89% rider + 100% tips pass-through and excluded from MNS/POF/cashback (where live).
* [ ] Launch readiness checklists and Gates A–E align with Phase 4 v2.
* [ ] Claims and prohibited phrases prevent stale 5%/2% fees, 20K cap, e-money wallet, "withdraw PP", "active merchant month", "launch period", and gated-feature promises.

**Phase 4.1 Success Definition:** Aura has a defined initial market, a district-selection model, a merchant acquisition and onboarding playbook, a merchant-assisted user acquisition strategy, a non-financial share attribution model, an approved-claims system, campaign and budget controls, a retention playbook, channel measurement, and explicit gates from preparation through expansion.

---

# 27. Final GTM Position

Aura should enter the market as a **dense local marketplace**, not a broadly distributed application.

```text
Choose One Dense District
        ↓
Recruit & Verify Quality Businesses
        ↓
Run Cost Simulator, Quiz, and Explicit Config
        ↓
Make Their Activities Live
        ↓
Bring Their Existing Customers via Launch Kits
        ↓
Generate Real Transactions
        ↓
Credit Correct PP (Promo/Funded) and Educate Honestly
        ↓
Prove Merchant Value (VAL-012)
        ↓
Build Repeat Behavior Without Paid Referral
        ↓
Strengthen Organic Loops & Partnerships
        ↓
Expand Locally Only After Gate D
        ↓
Repeat
```

The objective is not:

> **"Get Aura everywhere."**

The objective is:

> **"Make Aura genuinely useful in one local market under honest, PP-integrated economics — then reproduce that success."**

---

**End of Phase 4.1 — Go-to-Market Strategy (Version 2)**
