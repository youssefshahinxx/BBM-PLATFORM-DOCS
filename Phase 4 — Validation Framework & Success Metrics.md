# Aura — Phase 4: Validation Framework & Success Metrics — v2 (PP-Integrated, Virtual Items Policy Edition — Actionable Validation Playbook)

**Status:** LOCKED — Version 2
**Date:** December 19, 2026
**Supersedes:** Phase 4 — Validation Framework & Success Metrics v1 (September 23, 2026): referral-effectiveness hypothesis and metrics, EGP 20,000 cashback-cap assumptions, referral-cost/incremental-value gates, and pre-Virtual-Items reward validation.
**Parent Document:** Phase 2.1 — Product Definition, Validation & Specification
**Depends On / Related Documents:** Phase 1 — Product Strategy & Technical Definition; Phase 2 — Problem Validation & Market Evidence; Phase 2.1 — Product Definition, Validation & Specification; Phase 3 — Business Model, Economics & Monetization (Unified Final, Virtual Items Policy Edition) — **authoritative economics**; Phase 3.1 — Monetization Architecture & Revenue Sources; Phase 3.2 — Delivery Monetization & Rider Economics; Phase 3.3 — Strategic Differentiation & Radical Transparency v2; Phase 4.1 — Go-to-Market Strategy v2; Phase 5 v3 — Commercial & Product Rules; Phase 5.1 v2 — Technical Product Rules; Phase 5.2 — Business CX Operations FAQ; Phase 6 v2 — User Experience; Phase 6.1 v2 — Business Experience
**Companion Playbook:** Phase 4.1 — Go-to-Market Strategy v2

> **Authority note:** Where this document conflicts with Phase 3 (Virtual Items Policy Edition), Phase 3 prevails. Phase 4 defines *how evidence is gathered and judged*; it does not change a rate, threshold, ledger rule, PP class, funding rule, hold, age gate, or stage gate. Phase 5.2 §18 controls disposition of retired legacy IDs. `Launch_Subsidy_Budget` is a Phase 4 pilot parameter bounded by the Phase 3 hard ceiling of EGP 3,000,000 per calendar month.

---

# 1. Purpose

Phase 4 defines how Aura determines whether the product is working before committing significant resources to broader rollout.

The purpose is not to generate attractive metrics. The purpose is to determine whether the fundamental assumptions behind Aura are supported by real evidence.

The validation system answers five questions:

```text
1. Is the problem real?
2. Do businesses and users adopt the product?
3. Does discovery produce meaningful action?
4. Does action produce real commerce?
5. Does that commerce create sustainable value — for merchants and for Aura?
```

Aura is not validated because it has:

* downloads,
* registered accounts,
* large impressions,
* many businesses listed,
* high GMV generated through incentives,
* a paid referral program (none exists),
* or a promise that a later-stage feature will fix the model.

Validation requires evidence that the marketplace creates useful behavior **without depending on artificial or economically unsustainable activity**, and that the economic model works under the Virtual Items Policy:

* cashback is credited as **Platform Points (PP)** — a virtual item, not cash;
* cashback is earned on the **card-funded share only**, with MNS ≥ EGP 150;
* Aura funds base cashback inside each verified **`(user_id, merchant_id)` pair's three-calendar-month Promo Window** (Promo PP), subject to the per-merchant Aura budget (EGP 50,000/month) and Guardrail D (hard ceiling EGP 3,000,000/month);
* after the window, cashback is **disabled by default** and merchant-funded only if enabled;
* **no cap or program-limit forfeiture** of already-credited PP;
* the only path from PP to withdrawable value is a **finalized gift/donation conversion** to a separate recipient **Payout Balance (EGP)** at the disclosed all-in commission (default 50%), with withdrawal **OFF at MVP and Stage 2 only**;
* delivery fees and tips are **outside MNS/POF/cashback**, split **11% Aura / 89% rider**, with **100% of tips passed to the rider**;
* **no monetary referral program exists**.

**What changed from v1:**

| Area | v1 | v2 |
|---|---|---|
| Referral hypothesis | H9 Referral Effectiveness; referral cost/share/subsidy gates | **Removed.** Non-financial share attribution is analytics-only and is not a financial hypothesis |
| Reward hypothesis | "Cashback and referral mechanisms" with referral metrics | H8 **Cashback & Platform Points Effectiveness** (PP accrual/spend, card-funded share, comprehension, no-cap-forfeiture) |
| Promo funding | Merchant-wide month / flat cap assumptions | H9 **Promo Window & Merchant-Funded Cashback Lifecycle** (per-pair window, roll-off, pre-enable prompt, post-window enablement, MUCM, cover mode, budgets) |
| Social conversion | Reward/withdrawal loosely referenced | H10 **Gift/Donation Conversion & Payout Balance** with MVP legal gate, non-withdrawable Payout Balance only if permitted, zero direct PP withdrawal |
| Economics | PTC = POF − cashback − referral subsidy | H11 **Platform Economic Viability**: `PTC_Final = POF − Aura_Funded_UCB − Other_Platform_Funded_Incentives`; delivery 11% separate; conversion commission incremental |
| Legacy cap | EGP 20,000 monthly cap assumed | **Retired.** No user-facing cap; tiered CEM caps, per-user risk ceiling (EGP 250,000/month; EGP 1,000,000/year), and risk-ceiling truncation never take back credited PP |
| Instruments | Framework only | Added interview guides, survey instruments, disclosure quizzes, cost simulator script, calculators, budget parameters, gate scorecards, report template |
| Launch subsidy parameter | Not set | **`Launch_Subsidy_Budget` pilot parameter set in §31** within the EGP 3,000,000/month hard ceiling |
| Delivery | Not validated | Delivery layer validation (11%/89%, 100% tips pass-through, outside MNS/POF) |
| Legacy IDs | — | Canonical **VAL-011** and **VAL-012** defined per Phase 5.2 §18.2 |

---

# 2. Validation Philosophy

## VAL-001 — Evidence Over Opinion

Product decisions must be supported by observed behavior, measured outcomes, or clearly documented qualitative evidence.

## VAL-002 — Behavior Over Intent

When survey or interview responses conflict with actual user behavior, observed behavior receives greater weight.

Statements such as:

> "I would use this"

are not equivalent to:

> "I used this."

## VAL-003 — Real Transactions Over Simulated Transactions

Economic validation requires real commercial transactions whenever the validation stage permits them. Tabletop, sandbox, or concierge simulations may validate flow correctness and comprehension, but they never count as proof of commercial demand or sustainable unit economics.

## VAL-004 — Net Economics Over Gross Volume

GMV is not sufficient evidence of business viability.

Aura must separately measure and reconcile:

* POF revenue,
* Aura-funded Promo base (platform expense / reserve deposit),
* merchant-funded cashback (merchant expense, **not** Aura cost),
* PP reserve deposits and outstanding PP liability,
* gift/donation conversion commission revenue (only when finalized),
* delivery platform revenue (11% of completed delivery fees) and rider/tip pass-through,
* gateway fees, VAT, store commissions, processor/FX fees (pass-through or tax, never Aura revenue),
* refunds, chargebacks, and clawbacks,
* merchant-funded promotion spend and subscriptions (merchant costs),
* platform transaction contribution,
* and PP/Payout breakage (never planned revenue).

## VAL-005 — Cohort Measurement

Metrics must be analyzed by cohort rather than relying only on aggregate totals.

Important cohort dimensions include:

* acquisition date and source,
* merchant,
* merchant category,
* geography / activity type,
* first eligible transaction date,
* user verification/age band (eligibility only; no unnecessary personal data),
* **pair Promo Window cohort** (window month 1/2/3 vs post-window month 4+),
* **merchant cashback configuration cohort** (disabled, enabled, MUCM 0/50/75/100, cover mode),
* **PP class/origin cohort** (internal: Promo, Funded, Purchased) and **Payout Balance origin cohort** (Stage 2 / conditional MVP).

`referrer involvement` and `referral status` are retired as cohort dimensions. Non-financial acquisition source may be retained for marketing analytics only.

## VAL-006 — Controlled Iteration

A failed test should change the product, commercial model, or market hypothesis rather than simply being repeated under identical conditions.

## VAL-007 — Stage-Gate Honesty

A feature that is OFF at MVP — Payout Balance withdrawal, Purchased PP, virtual card POS, iOS social monetization/gifting where deferred, or social conversion if legal does not confirm MVP accrual — must never be presented to users, merchants, or investors as live, imminent, or validated.

* Stage-2 features are validated through tabletop exercises, sandbox tests, and legal/partner readiness checks only.
* No launch dates are promised in UX, marketing, or GTM collateral.
* Any live pilot of a gated feature requires the Stage-2 gates in §23 to be satisfied first.
* Where a validation result depends on a legal opinion not yet received, the result is **Inconclusive — Blocked on Legal Gate**, never "pass."

## VAL-008 — Virtual-Item Comprehension

Because PP is a virtual item with no monetary value outside Aura and no direct withdrawal, validation must measure **user comprehension**, not merely satisfaction or reward attractiveness.

Users must correctly understand:

1. PP is not cash and cannot be withdrawn directly;
2. cashback applies only to eligible business purchases (MNS ≥ EGP 150), on the **card-paid share only**;
3. Aura funds base cashback for a three-calendar-month Promo Window per user–merchant pair; after that, cashback depends on the merchant enabling it;
4. no monthly cashback cap exists and no cap or program limit forfeits already-credited PP;
5. the only route to withdrawable value is a finalized gift/donation that converts PP to the recipient's separate **Payout Balance (EGP)** after the disclosed commission (default 50% all-in), and withdrawal is Stage 2 only;
6. Promo PP expires only after 24 consecutive months of account inactivity with ≥30 days' notice; Funded and Purchased PP have no time-based expiry while the account is open and in good standing; deletion (after 30-day grace), ban, or termination forfeits PP without refund except where mandatory law requires otherwise.

## VAL-009 — Data Minimization and Payout Privacy

Validation analytics must minimize personal data and must never expose:

* a customer's internal PP class, funding source, lot, or balance to a merchant;
* a customer's Payout Balance, conversion history, holds, KYC status, or withdrawal details to a merchant;
* full payment credentials, national IDs, or KYC documents in analytics events.

Merchants receive aggregate Promo Window counts and their own configuration/charges only. Call recordings, interview notes, and documents are stored under PDPL controls with consent and retention limits.

## VAL-010 — Merchant Commercial Comprehension

Merchants must be able to explain, in their own words, what they pay and who funds customer cashback:

* POF is category-scheduled and never changed by subscription plan;
* Aura funds base cashback inside a customer's Promo Window and it is never a merchant deduction;
* post-window cashback is disabled by default; if enabled, the merchant funds base + MUCM;
* MUCM is 0% (default) / 50% / 75% / 100% of base UCB;
* cover mode applies only during an Aura budget pause inside the window and never extends the window;
* the PP Reserve Deposit is the backing allocation of merchant-funded cashback, not a second charge;
* there is no referral program, referral match, or referral subsidy.

## VAL-011 — Value-Creating Transaction (North Star Definition)

A transaction counts toward the North Star Metric and "value-creating transaction" metrics only when **all** of the following hold:

```text
MNS ≥ EGP 150
AND PTC_Final ≥ category_floor_rate × MNS
    (category floor from Phase 3 §2.2/§3.1; ×0.70 for individually listed items)
AND transaction state = COMPLETED
AND not refunded, charged back, or fraud-flagged
```

This definition is canonical and also appears in Phase 5.2 §18.2. `PTC_Final = POF − Aura_Funded_UCB − Other_Platform_Funded_Incentives`. Delivery fees, tips, VAT, gateway fees, merchant-funded cashback, and PP/Payout principal are excluded from PTC.

## VAL-012 — Merchant Incremental Value Gate (Hard Gate)

For the majority of sufficiently active pilot merchants:

```text
Merchant Incremental Gross Profit > Merchant Aura Economic Cost
```

where `Merchant Aura Economic Cost` includes:

* POF,
* VAT on POF (where applicable),
* gateway fee / pass-through cost attributable to the transaction,
* **merchant-funded cashback** (MUCM in any period + post-window base + cover-mode base),
* promotion spend (Promotional Push, Banner, Sponsored Discovery),
* subscription fees,
* other directly attributable Aura costs.

**No referral match exists** and no referral match is included. `Merchant Incremental Gross Profit` must be based on incremental revenue/gross profit caused by Aura where measurable, not total merchant revenue. Where incrementality cannot be isolated, the report must label the estimate and its method; VAL-012 cannot pass on unverified attribution alone. This gate is also canonical in Phase 5.2 §18.2.

---

# 3. Validation Scope

Phase 4 validates the following system layers:

```text
Problem
   ↓
Business Adoption
   ↓
User Adoption
   ↓
Discovery
   ↓
Commercial Action
   ↓
Real Transaction
   ↓
PP Reward (card-funded share, Promo/Funded credits)
   ↓
PP Spend / Gift / Donation Conversion
   ↓
Retention
   ↓
Merchant Value (VAL-012)
   ↓
Platform Economics (Guardrails A/B/D, PTC, delivery)
```

Stage-2 gated features (Payout Balance withdrawal, Purchased PP, virtual card POS, iOS social monetization where deferred) are validated only through **Stage 4B readiness** — never live at MVP unless their gates are satisfied.

---

# 4. Hypothesis Register

| ID | Hypothesis | Primary gate (initial pilot) | Primary evidence |
|---|---|---|---|
| H1 | **Business Pain** — local businesses have a frequent, commercially meaningful customer acquisition/retention problem | ≥20 qualified businesses interviewed; ≥60% identify a relevant problem as frequent and commercially meaningful | Structured interviews, workflow observation, scoring rubric |
| H2 | **Business Value & Activation** — businesses see measurable value and activate | ≥60% of onboarded pilot merchants reach Activated state; ≥80% merchant comprehension quiz | Activation funnel, first transaction, VAL-010 quiz |
| H3 | **Activity Adoption** — businesses repeatedly create/maintain live activities | ≥60% publish ≥1 activity; ≥40% refresh within 30 days; ≥70% 30-day activity survival | Activity logs, refresh and survival |
| H4 | **User Discovery Demand** — users value finding live local opportunities | ≥60% of activated users view ≥1 activity; ≥25% of activity-view sessions produce a meaningful discovery action; consumer problem confirmation | Interview guide, funnel events, survey |
| H5 | **Discovery-to-Transaction Conversion** — discovery moves users to real commerce | ≥5% completed transactions from qualified activity-discovery sessions; payment completion reliable; reward/PP calculations correct | Funnel events reconciled to orders and ledgers |
| H6 | **Merchant Commercial Value** — Aura produces measurable merchant value | **VAL-012 hard gate** for majority of sufficiently active merchants; merchant retention tracked | Merchant economics calculator, control comparison where feasible, retention |
| H7 | **User Retention** — users return without depending on unusual incentives | D30 ≥20%; repeat transaction rate tracked; retention not solely incentive-driven | Cohort retention, reward-exposure vs control |
| H8 | **Cashback & Platform Points Effectiveness** — PP cashback produces incremental behavior justifying platform cost and is understood as a virtual item | PP ledger correctness 100%; PP spend ≥40% within 60 days; comprehension ≥80%; zero cap-forfeiture; incremental contribution value > Aura-funded Promo cost | PP ledger, reward incrementality experiment, disclosure quiz |
| H9 | **Promo Window & Merchant-Funded Cashback Lifecycle** — per-pair windows are correctly enforced and merchants make informed post-window funding choices | Window/budget logic correctness 100%; pre-enable prompt delivered ≥30 days before window end; post-window enablement ≥40% by first eligible month-4 transaction; cost comprehension ≥80% | Window state, config versions, prompt funnel, MUCM/cover distribution |
| H10 | **Gift/Donation Conversion & Payout Balance** — conversion is understood, correctly accounted, and safe, without implying MVP withdrawal | MVP legal accrual gate; if live: 100% age gate, escrow/decline correctness, exact-lot restoration, ledger/commission correctness; zero live withdrawal; comprehension ≥80% | Legal opinion, sandbox/ledger tests, disclosure quiz, only if permitted live non-withdrawable accrual |
| H11 | **Platform Economic Viability** — transaction engine is sustainable under real conditions | Guardrails A/B/D compliance 100%; PTC at or above floor for every category in sample; VAL-011 applied; delivery/conversion layers reconcile | Unit economics from six ledgers, calculator, Stage 4 dataset |

**No referral hypothesis exists.** Invite/share attribution is non-financial and analytics-only; it creates no transaction, commission, reward, or liability.

---

# 5. H1 — Business Pain

**Hypothesis:** Local businesses experience a meaningful problem acquiring and retaining nearby customers using existing channels.

## Evidence required

Businesses should consistently describe:

* difficulty reaching relevant nearby customers,
* fragmented promotion channels,
* poor attribution,
* difficulty filling underused capacity,
* weak visibility into campaign outcomes,
* or similar commercially relevant pain.

A business must describe a real business consequence, not merely express interest in the product concept.

## Method

* Structured business interviews (instrument in §24.1),
* Merchant workflow observation,
* Existing-channel analysis,
* Problem ranking and scoring.

## Scoring rubric (per interview)

Score each response; record verbatim evidence.

```text
0 = No relevant problem described
1 = Mild / generic complaint, no commercial consequence
2 = Clear problem mentioned, minor consequence
3 = Frequent problem with measurable commercial consequence
4 = Urgent problem actively being paid to solve, with consequence
```

**Minimum evidence gate:**

```text
≥ 20 qualified business interviews
AND
≥ 60% score 3 or 4 on at least one relevant problem
```

A qualified business is a decision-maker at a business with an active location/category, recent operating activity, and a real customer base. Interviews with only an employee or a business with no operating capacity do not count. Target at least 25 interviews to allow exclusions and no-shows.

---

# 6. H2 — Business Value & Activation

**Hypothesis:** Businesses perceive Aura as capable of producing measurable value that existing channels do not provide efficiently, and activate.

## Activation requirement

A merchant is **Activated** when all are true:

1. verified profile,
2. published activity,
3. discovery exposure,
4. meaningful user action (engagement or commercial).

A **Commercially Activated** merchant has at least one completed real transaction. Report both; the minimum activation gate uses Activated, while the stronger signal is Commercially Activated.

## Core metrics

```text
Merchant Activation Rate
=
Activated Merchants / Onboarded Merchants

Commercially Activated Merchant Rate
=
Merchants with ≥1 completed transaction / Onboarded Merchants
```

## Initial validation gate

```text
≥ 60% of onboarded pilot merchants reach Activated state
```

**Comprehension sub-gate (VAL-010):** ≥80% of activated merchants answer the merchant disclosure quiz correctly (§24.3), with no item below 65%. Comprehension failure triggers onboarding/copy changes even if activation passes.

**First-transaction check:** Track time from onboarding to first activity and first transaction. A merchant that activates but does not transact within the pilot window is routed to merchant coaching (Phase 4.1) before being treated as validated demand.

---

# 7. H3 — Business Activity Adoption

**Hypothesis:** Businesses will repeatedly create and maintain live activities rather than treating Aura as a static directory.

## Metrics

```text
Activity Creation Rate
=
Merchants creating ≥1 activity / Active merchants

Activity Refresh Rate
=
Merchants publishing a new or materially updated activity within 30 days
/ Active merchants

Activity Survival
=
Activities still valid and maintained after 30 days / Activities published
```

## Validation gates

For an active pilot cohort:

```text
≥ 60% publish at least one activity
AND
≥ 40% publish or refresh another activity within 30 days
AND
≥ 70% 30-day activity survival
```

The objective is not maximum activity volume. The objective is evidence that businesses naturally maintain a live marketplace presence. Low-quality or duplicate activity spam is excluded and reviewed.

---

# 8. H4 — User Discovery Demand

**Hypothesis:** Users value discovering live local opportunities through a location-first interface.

## Primary metrics

```text
Discovery Activation Rate
=
Users who view ≥1 activity / New users reaching discovery

Activity View Rate
=
Sessions containing an activity view / Discovery sessions

Meaningful Discovery Rate
=
Sessions with Save, Share, Business View, Claim,
Booking/Reservation, Checkout Start, or Purchase
/ Activity-view sessions
```

A **meaningful discovery action** includes both engagement actions (save, share, follow, business/activity detail view) and commercial actions (checkout start, booking, reservation, claim that creates a redemption, purchase). It is a blended diagnostic for H4.

**For H5 and all conversion metrics, only commercial actions count as "Action"** (Phase 5.2 §18 G9). Engagement actions never enter the discovery-to-transaction funnel.

## Initial targets

```text
≥ 60% of activated users view at least one activity
≥ 25% of activity-view sessions produce a meaningful discovery action
```

Consumer interviews must also support that discovery is a relevant problem: at least 50% of 30–50 interviewed eligible users describe a relevant local discovery pain or unmet need. Quote verbatims; do not lead the witness.

---

# 9. H5 — Discovery-to-Transaction Conversion

**Hypothesis:** Aura can move a user from discovery to real commerce.

This is the most important product validation hypothesis.

## Funnel

```text
Activity Impression
      ↓
Activity View
      ↓
Business / Commerce View
      ↓
Commercial Action (checkout start, booking, reservation, claim)
      ↓
Checkout / Payment Initiated
      ↓
Payment Completed
      ↓
Transaction Completed
      ↓
PP/Cashback Finalized
```

## Core formulas

```text
Activity View Rate
=
Activity Views / Activity Impressions

Commercial Action Rate
=
Sessions with a Commercial Action / Activity-view sessions

Checkout Rate
=
Checkouts Started / Sessions with a Commercial Action

Payment Completion Rate
=
Successful Payments / Payment Attempts

Transaction Completion Rate
=
Completed Transactions / Payment Attempts

Discovery-to-Transaction Rate
=
Completed Transactions / Qualified Activity Discovery Sessions
```

A **qualified activity discovery session** is a session in which the user viewed an eligible activity. Internal/test accounts, fraud-flagged traffic, and sessions with invalid activity state are excluded.

## Initial pilot gate

```text
≥ 5% completed-transaction rate
from qualified activity discovery sessions
```

Report by:

* activity category,
* acquisition source (including non-financial share attribution but never as referral reward),
* new vs returning user,
* merchant cohort,
* PP-tender status (PP-only, split PP/card, card-only).

**Payment reliability gate:** payment success ≥95% on valid attempts and no unresolved double-charge incidents. Reward/PP correctness is a separate 100% gate (H8/H11).

---

# 10. H6 — Merchant Commercial Value

**Hypothesis:** Aura-generated activity produces commercially meaningful outcomes for participating businesses.

Aura must distinguish **Aura-attributed revenue** from **incremental revenue caused by Aura**. Where a control group or pre/post baseline is feasible, use it; otherwise label the attribution method and do not claim causation.

## Core merchant metrics

* Aura-attributed transactions (attributed, not assumed causal),
* Aura-attributed GMV/MNS,
* new customers,
* repeat customers,
* booking value,
* claim-to-redemption rate,
* refund rate,
* merchant Aura economic cost,
* merchant incremental gross profit,
* merchant retention (active at D60 after activation),
* Aura-funded Promo base memorandum (never merchant cost),
* merchant-funded cashback / MUCM / cover-mode charges,
* PP Reserve Deposit backing allocation (not a second charge).

## Gate — VAL-012

For the majority (>50%) of **sufficiently active merchants** (defined for the pilot as merchants with ≥10 completed transactions or ≥EGP 5,000 Aura-attributed MNS in the assessment month):

```text
Merchant Incremental Gross Profit > Merchant Aura Economic Cost
```

with the cost components listed in VAL-012. If the measure fails for a majority, the commercial proposition must be reworked before scaling (see §32).

**Merchant retention diagnostic:** ≥60% of activated merchants remain active (publish or transact) at day 60. Failure triggers retention diagnostics, not immediate abandonment; the gate is reviewed with VAL-012.

---

# 11. H7 — User Retention

**Hypothesis:** Aura creates enough recurring value that users return without relying entirely on acquisition incentives.

## Cohorts

Track Day 1, Day 7, Day 30, Day 60, Day 90.

```text
D7 Retention = Users active on day 7 / Users in cohort
D30 Retention = Users active on day 30 / Users in cohort
```

## Secondary retention signals

* repeat activity views,
* repeat saves,
* repeat business visits,
* repeat transactions,
* repeat redemption,
* PP spend on a second visit,
* post-window or post-reward repeat behavior,
* retention after reward exposure ends.

## Initial gate

```text
D30 retained users ≥ 20%
```

**Incentive-independence check:** compare retention and repeat transactions between reward-exposed cohorts and eligible control cohorts where sample size permits. If repeat behavior collapses when cashback exposure is removed or reduced, report **Incentive Dependency** (§32) even if D30 passes.

---

# 12. H8 — Cashback & Platform Points Effectiveness

**Hypothesis:** PP cashback (subject to the Virtual Items Policy) increases desirable marketplace behavior enough to justify its platform cost, and users understand it correctly.

Aura must never assume "more rewards = better product." The question is:

> **Does the incremental behavior justify the incremental platform-funded reward cost?**

Merchant-funded cashback is evaluated as a **merchant advertising expenditure** under H9 and VAL-012, not as platform reward cost.

## 12.1 Metrics

**PP/cashback supply**

* Cashback calculated (`UCB_Gross`, `MUCM`, risk-ceiling truncation applied),
* PP credited (EGP equivalent; internal class split tracked for ledger integrity only),
* users earning PP,
* transactions earning PP,
* card-funded share of eligible MNS (drives CFEM),
* transactions with zero cashback (MNS < EGP 150, PP-funded portion, individual seller, post-window disabled, budget pause),
* **cashback on PP-funded share = EGP 0** (must be 100% correct).

**PP use**

```text
PP Spend Rate (cohort)
=
PP spent at merchants in EGP equivalent / PP credited in EGP equivalent

PP Redeemer Rate
=
Users spending ≥1 PP / Users credited PP

PP Tender Share
=
Σ PP applied at checkout / Σ order value where PP is accepted

Partial PP Tender Share
=
Transactions with both PP and card / Transactions using any PP
```

**Reversal and expiry**

* PP clawed back on refunds/chargebacks/fraud,
* Promo PP expired after 24 consecutive months of inactivity (tested via time-warp/QA; expected to be rare in a pilot),
* exact-lot restoration on declined/timed-out gifts/donations,
* no-cap-forfeiture compliance: **zero** PP voided because of a cap, budget, program limit, or risk-ceiling truncation.

**Comprehension and trust**

* user disclosure quiz score (§24.4),
* complaints/disputes alleging "cap took my points" (target 0; investigate every instance),
* support contacts about "why can't I withdraw my points?" (expected if comprehension fails; track and resolve with copy).

**No referral metrics exist.** No referral signups, referral transactions, referral cost, referral share, or RC/referral bonus metrics are tracked.

## 12.2 Reward incrementality test

Where sample size permits, compare:

```text
Eligible Reward-Exposed Group
vs.
Eligible Non-Exposure / Control Group (or stepped roll-off comparison)
```

Measure transaction conversion, repeat transaction rate, retention, and merchant value. Test must isolate Aura-funded Promo base inside Promo Windows; do not contaminate with merchant-funded MUCM when evaluating platform cost.

## 12.3 Reward decision rule

Expand or continue platform-funded cashback only when:

```text
Incremental Platform Contribution Value
>
Incremental Aura-Funded Promo Cost (Aura_Funded_UCB + reserve/admin cost)
```

with a sufficiently robust test result, and Guardrails A/B/D remain satisfied. If incremental value does not exceed cost, reduce or stop platform-funded Promo base before reducing POF or reworking the model.

## 12.4 Initial gates

```text
PP/cashback ledger and class correctness = 100%
Cashback on PP-funded share = 100% zero
PP Spend Rate ≥ 40% of cohort PP credited within 60 days
PP Redeemer Rate ≥ 50% within 60 days
User disclosure comprehension ≥ 80% aggregate
Cap-forfeiture incidents = 0
```

These are pilot gates, not permanent benchmarks; any change requires a recorded validation decision.

---

# 13. H9 — Promo Window & Merchant-Funded Cashback Lifecycle

**Hypothesis:** Aura can operate the per-user–merchant Promo Window correctly, and merchants make informed, economically sound choices about post-window cashback, MUCM, and cover mode.

## 13.1 Core mechanics being validated

* A verified `(user_id, merchant_id)` pair's window starts at the pair's first qualifying completed transaction (MNS ≥ EGP 150, verified business merchant, not fraud-flagged).
* `promo_end_at = promo_start_at + 3 calendar months` (end-of-month clamp where applicable).
* The window is immutable: no pause, stretch, restart, or reset on inactivity, refund, chargeback, merchant suspension/reactivation, device change, re-registration, or reclassification. Proven fraud may void it.
* Inside the window with Aura funding available: Aura funds base as `PROMO_PP`; MUCM is `FUNDED_PP` if opted in.
* On an Aura budget pause (per-merchant EGP 50,000/month or Guardrail D): Aura base pauses; cover mode ON → merchant funds base + MUCM; cover mode OFF → previously opted-in MUCM continues; already-credited PP is never forfeited; window continues on original calendar.
* After the window: cashback disabled by default; if merchant enables, merchant funds base + MUCM (`FUNDED_PP`).
* Individually listed sellers: no cashback, no Promo Window, POF 0.70×; no retroactive cashback on reclassification.

## 13.2 Metrics

```text
Valid Promo Window State Rate
=
Transactions with valid snapshotted pair-window state / Eligible business transactions

Promo Window Coverage
=
Eligible business transactions inside a valid Promo Window / All eligible business transactions

Promo Window Active Pairs
=
Distinct verified pairs currently inside their window (aggregate count)

Pairs Rolling Off in 30 Days
=
Distinct pairs with promo_end_at within next 30 days

Pre-Enable Prompt Delivery Rate
=
Eligible merchants receiving prompt ≥30 days before earliest pair window end
/ Eligible merchants

Pre-Enable Prompt Review Rate
=
Merchants opening the prompt / Merchants prompted

Post-Window Enablement Rate
=
Merchants with cashback enabled before a pair's first eligible month-4 transaction
/ Merchants with a pair reaching month 4

MUCM Distribution
=
Merchants by configured MUCM (0 / 50 / 75 / 100%) / Merchants with cashback config

Merchant-Funded Cashback Share
=
Merchant-funded PP credit / Total PP credit (business transactions)

Cover Mode Adoption
=
Merchants enabling cover mode / Merchants exposed to an Aura budget pause with a pair inside window

Aura Budget Pause Incidence
=
In-window eligible transactions where Aura base paused / All in-window eligible transactions

Per-Merchant Aura Budget Utilization
=
Σ Aura_Funded_UCB per merchant in calendar month / EGP 50,000

Guardrail D Utilization
=
Σ Aura_Funded_UCB platform-wide in calendar month / Launch_Subsidy_Budget
```

Also track: budget-pause geographic/merchant concentration; prompt-to-enable conversion; cost simulator use; merchant quiz performance on window/cost questions; support contacts about post-window cashback charges.

## 13.3 Initial gates

```text
Window state / snapshot correctness = 100%
Per-merchant EGP 50,000/month Aura budget and Guardrail D enforcement = 100%
No window extension or reset in any audited case = 100%
Post-window cashback disabled without explicit enablement = 100%
Pre-enable prompt delivered ≥30 days before earliest window end = 100% of eligible merchants
Pre-enable prompt review ≥ 60%
Post-window enablement ≥ 40% by first eligible month-4 transaction
Merchant cost comprehension ≥ 80% aggregate on H9 items
PP Reserve Deposit backing = 100% of merchant-funded PP
```

Report enablement and MUCM distribution by category and merchant size; do not aggregate one high-volume chain across the pilot.

---

# 14. H10 — Gift, Donation Conversion & Payout Balance

**Hypothesis:** The social conversion path (PP → finalized gift/donation → recipient Payout Balance) can be operated safely, transparently, and correctly, without implying or enabling MVP withdrawal.

## 14.1 MVP gate — legal accrual permissibility

At MVP, finalized gifts/donations may credit a **non-withdrawable Payout Balance** only if legal confirms that accrual is permissible. Otherwise gifting/conversion itself defers to Stage 2.

Therefore:

* If legal does **not** confirm MVP accrual: H10 MVP validation is limited to **sandbox/tabletop flow verification, ledger tests, and disclosure comprehension**. No live gift/donation conversion is enabled. Record result as "Deferred to Stage 2 — legal gate."
* If legal **does** confirm: live social gifting/donations may be enabled on **Android and web** (iOS social is deferred pending the App Store Guideline 3.1.1 decision), with **no withdrawal**. Payout Balance is accrual-only, non-withdrawable, clearly labeled as such.

## 14.2 Mechanics being validated

* Eligibility: sender 18+ (local age of majority; 19+ South Korea) to send gifts/donations; recipient payout/withdrawal also age/KYC-gated at Stage 2.
* Gifts: 72-hour escrow; decline/timeout returns exact original PP lots with no commission; release extinguishes sender PP and credits recipient Payout Balance after commission.
* Donations: minimum EGP 5; provisional Payout Credit for a 7-day decline window; decline reverses and restores exact original PP lots; day 7 finality recognizes commission and starts origin hold.
* Conversion commission: default 50% all-in (`Gift_Amount × 50%`), versioned, disclosed before send; recipient receives `Gift_Amount × (1 − 50%)` as Payout Balance; **no separate 5% social fee and no separate 2% Aura withdrawal fee**.
* No recipient ever receives PP from a gift/donation; Payout Balance is separate EGP, not spendable, transferable, giftable, or convertible to PP.
* Origin holds (Stage 2 withdrawal): Purchased T+30, Funded T+21, Promo T+14 from conversion finality; donations add 7-day decline window; mixed-source proportional; lots mature separately.
* Anti-abuse: no self-gifting/self-donation, no gift rings, velocity caps (gross received ≤ EGP 50,000/day and EGP 500,000/month per recipient), verified-follower chat tiers, KYC/sanctions at withdrawal, change-of-destination cooling.
* Withdrawal at MVP: **not live**; no payout can be initiated; Stage 2 only after legal/partner gates, minimum EGP 100, KYC tiers (None EGP 0; Tier 1 ≤ EGP 10,000/month; Tier 2 higher), own verified PayPal/Egyptian bank account, no third-party destination, partner fees pass-through disclosed.

## 14.3 Metrics

**Live only if legal permits MVP accrual:**

```text
Gift Escrow Acceptance Rate
=
Accepted/released gifts / Gift escrow opened

Gift Decline/Timeout Rate
=
Declined or timed-out gifts / Gift escrow opened

Exact-Lot Restoration Accuracy
=
Reversed gifts/donations restoring exact original PP lots / All reversals
    (target 100%)

Finalized Conversion Volume (gross EGP equivalent)
=
Σ finalized gifts + donations gross

Conversion Commission Revenue
=
Σ finalized gross × conversion_commission_rate
    (default 50% all-in; recognized only at finality)

Recipient Payout Credit
=
Σ finalized gross − conversion commission

Payout Balance Origin Mix (Stage 2 readiness)
=
Matured / pending Payout Credits by origin (Promo / Funded / Purchased)
/ Total Payout Credits

Hold Adherence (sandbox / Stage 2)
=
Lots released only after T+14 / T+21 / T+30 (plus 7-day donation window)
/ Lots attempted for withdrawal release
```

**MVP and sandbox checks (all) :**

* conversion ledger entries and reserve release matched 1:1 (no Payout Credit without reserve/safeguarding funds);
* zero live Payout withdrawal attempts accepted;
* zero recipient PP credits from gifts/donations;
* zero free-form PP transfers;
* self-gift/self-donation and velocity controls tested;
* fee/commission disclosure shown before send;
* no Payout Balance shown to merchants as a merchant capability;
* no Stage-2 feature presented as live or "coming soon" with a date.

## 14.4 Comprehension gate (all cases)

≥80% of surveyed users correctly answer:

* recipient receives Payout Balance, not PP;
* commission is 50% default all-in (not 5% social + 2% withdrawal);
* withdrawal is not available at MVP (Stage 2 only);
* gift decline/timeout restores the sender's original PP;
* Payout Balance cannot be spent/transferred/converted to PP;
* sender/recipient age rule 18+ (19+ South Korea).

Any live conversion requires the legal gate, ledger reconciliation, age gate, and zero-withdrawal controls to pass **before** enabling.

---

# 15. H11 — Platform Economic Viability & Unit Economics

**Hypothesis:** Aura's transaction engine remains economically positive under real transaction conditions while respecting all guardrails.

## 15.1 Core platform metric

```text
Platform Transaction Contribution (PTC)
=
POF
− Aura_Funded_UCB
− Other_Platform_Funded_Incentives

PTC_Final
=
PTC − Other_Platform_Funded_Incentives
(equivalent to POF − Aura_Funded_UCB − Other_Platform_Funded_Incentives)
```

`Merchant-funded cashback` (MUCM, post-window base, cover-mode base) is **excluded** from platform cost; it is merchant advertising spend. VAT on POF, gateway fees, store commissions, processor/FX fees, PP/Payout principal, refunds of principal, and rider tips are not Aura revenue and are excluded from PTC. Delivery platform revenue (11% of completed delivery fees) is tracked as a **separate revenue layer**, not as POF.

`Conversion commission revenue` (finalized gifts/donations × 50% all-in) is tracked as a separate incremental layer; it is **never required for core transaction viability**.

## 15.2 Guardrails

* **Guardrail A:** `PTC_Final ≥ category_floor_rate × MNS` for every transaction. Category floor = 50% of category POF; for individually listed items, floor and POF both scale ×0.70.
* **Guardrail B:** `Platform_Funded_Incentives ≤ 50% of POF`. Aura-funded Promo base is 45% of POF (inside the window); 5%-of-POF headroom is reserved. Merchant-funded cashback is excluded.
* **Guardrail C:** Merchant total-cost disclosure as a percentage of MNS before activation/settlement.
* **Guardrail D:** `Σ Aura_Funded_UCB per calendar month ≤ Launch_Subsidy_Budget`; hard ceiling EGP 3,000,000/month unless amended by Phase 3.
* **Per-merchant Aura budget:** `Σ Aura_Funded_UCB per merchant per calendar month ≤ EGP 50,000` across all its customer Promo Windows; sub-bound of D.
* **Per-user risk ceiling:** total accrual ≤ EGP 250,000/month and ≤ EGP 1,000,000/year (anti-fraud control, not a user-facing cashback cap).

## 15.3 Metrics

```text
PTC / MNS
PTC / Transaction
PTC / Active User
PTC / Merchant

POF Revenue / MNS
Aura-Funded Promo Cost / MNS
Platform-Funded Incentives / POF
Guardrail A Compliance = compliant transactions / all completed eligible transactions
Guardrail B Compliance = compliant transactions / all completed eligible transactions
Guardrail D Utilization = monthly Aura_Funded_UCB / Launch_Subsidy_Budget
Per-Merchant Aura Budget Utilization (distribution; max per merchant)

Delivery Platform Revenue = Σ completed delivery fees × 11%
Rider Delivery Earnings = Σ completed delivery fees × 89% + 100% of tips
Tip Pass-Through Rate = tips paid to riders / tips collected = 100%
Delivery Fee/Tip Contamination of MNS/POF = EGP 0

Conversion Commission Revenue (if live) = finalized gross × conversion rate
Refund Rate
Chargeback Rate
PP Reserve Backing Coverage = PP Redemption Reserve (and issuer/safeguarding) / outstanding PP liability = 100%
Six-Ledger Reconciliation Difference = EGP 0
```

## 15.4 Initial gates

```text
Guardrail A compliance = 100%
Guardrail B compliance = 100%
Guardrail D and per-merchant budget compliance = 100%
PP reserve backing coverage = 100%
Six-ledger reconciliation difference = EGP 0
No cap-forfeiture or program-limit forfeiture events = 0
Delivery 11%/89% and 100% tips pass-through = 100% correct where delivery live
```

**Value-creating transaction share:** Track the North Star Metric (`Completed Value-Creating Local Transactions per Active User`) using VAL-011. Any completed transaction failing VAL-011 is flagged and investigated; it must not be counted in North Star or merchant value metrics.

---

# 15A. H12 — Reality Expansion Effectiveness & Safety (Decision #214)

Interprets Phase 2 §7.3 (H12a–H12f). Expansion features are validated in staging order — Random, Group Events, C2C (MVP band), then Play, then Hire — with Date and wagering excluded from live validation until their legal gates pass (sandbox/tabletop only, §23.4 pattern).

## 15A.1 Core metrics

| Area | Metrics |
|---|---|
| Random | Opens, open→skip→stop rates, open→offline-action rate within 24h, category mix, tiredness-pause incidence |
| Play | Games created (free vs. entitlement vs. fee), joins per game, finish rate, sponsored games published, prize obligations fulfilled on time, safety reports per 100 sessions |
| Group Events | Hosted (free vs. fee/subscription), joins, attendance (check-in where used), repeat hosting |
| Date (gated) | Supervision invite accept/decline rate, stop-sharing usage, safety reports — **sandbox only until legal sign-off** |
| C2C | Listings, sell-through within 60 days, repeat sellers, fraud/dispute rate |
| Hire | Tasks posted, acceptance rate, completion/release rate, dispute rate; jobs posted, applications, confirmed hires, fee disputes |
| Entitlements | Limit-hit rate per feature, limit→subscribe conversion, limit→per-use conversion, allowance-farming signals, refund-on-failure rate (target: 100% auto-refund correctness) |

## 15A.2 Gates

- **Safety gate (hard):** any sustained pattern of harassment/stalking signals, or a serious incident traced to asymmetric game visibility or Date supervision failure, pauses the implicated feature's exposure pending Risk review — conversion metrics cannot override it.
- **Economics gate:** access revenue (subscriptions, per-use fees, organizer/job fees, task commissions) is reported as its own layer next to POF (VAL-012 unchanged: merchant incremental value still excludes consumer access fees paid by users).
- **Comprehension gate:** users must correctly state, in the Phase 4 disclosure-quiz pattern, what is free (joining/sponsored entry), what the limit counts (creation/hosting/initiation), and that a subscription changes usage only.

---

# 16. Unit Economics Calculator (Executable Template)

Every validation batch must populate this calculator from transactional records and ledger entries — never from ad hoc spreadsheet estimates.

## 16.1 Inputs

```text
Transaction ID
Merchant ID / verified business or individual seller
Category / seller_multiplier
MNS (Gross Sale − Merchant Discount)
Card-funded amount / PP-applied amount
Pair Promo Window state (inside month 1–3 / after month 4 / none)
Aura budget status (available / paused per-merchant / paused Guardrail D)
Merchant cashback enabled (Y/N) / MUCM rate / cover mode
Risk-ceiling remaining
Delivery fee / tip (if any)
Refunds / chargebacks
Conversion event (if any, Stage-gated)
```

## 16.2 Outputs

```text
effective_pof_rate = category_rate × seller_multiplier
POF = MNS × effective_pof_rate
VAT on POF (illustrative 14% where applicable) = POF × 14%
CEM = tiered min(MNS, 100K / 1M / 10M)
CFEM = CEM × (card-funded amount / MNS)
UCB_Gross = CFEM × effective_pof_rate × 45%
MUCM = UCB_Gross × merchant_match_rate
Base_Credited / MUCM_Credited after risk-ceiling truncation
Aura_Funded_UCB / Merchant_Funded_UCB by funding source and window/budget state
PP class credits (PROMO_PP / FUNDED_PP / PURCHASED_PP; internal)
Gateway fee (pass-through)
Merchant-funded cashback = Merchant_Funded_UCB (merchant expense)
PP Reserve Deposit backing = total PP credited
PTC = POF − Aura_Funded_UCB
PTC_Final = PTC − Other_Platform_Funded_Incentives
Guardrail A: PTC_Final ≥ floor × MNS?
Guardrail B: platform-funded incentives ≤ 50% POF?
Delivery: Aura 11% / rider 89% / tip 100%
```

## 16.3 Worked examples (validate engine against Phase 3)

**Example A — Business, C1 8.5%, inside pair Promo Window, MNS EGP 200, 100% card-funded, MUCM 0%, Aura budget available**

```text
POF = 200.00 × 8.5% = EGP 17.00
VAT on POF (illustrative 14%) = EGP 2.38
CEM = min(200, 100,000) = EGP 200
CFEM = 200 × 200/200 = EGP 200
UCB_Gross = 200 × 8.5% × 45% = EGP 7.65
MUCM = 0
Aura_Funded_UCB = EGP 7.65 (PROMO_PP)
Merchant_Funded_UCB = EGP 0
PTC = 17.00 − 7.65 = EGP 9.35 (4.675% of MNS)
Guardrail A floor = 8.50% × 50% × 200 = EGP 8.50 → pass
Guardrail B = 7.65 / 17.00 = 45% → pass
```

**Example B — Same, MUCM 50%**

```text
UCB_Gross = EGP 7.65
MUCM = 7.65 × 50% = EGP 3.825 (≈ EGP 3.83 rounded to ledger precision)
Aura_Funded_UCB = EGP 7.65 (PROMO_PP)
Merchant_Funded_UCB = EGP 3.825 (FUNDED_PP; merchant cost)
PTC = EGP 9.35 (unchanged; MUCM is merchant-funded)
```

**Example C — Same pair after Promo Window (month 4+), cashback disabled (default)**

```text
UCB = EGP 0; MUCM = EGP 0; PTC = POF = EGP 17.00
```

**Example D — Same pair after Promo Window, cashback enabled, MUCM 100%**

```text
UCB_Gross = EGP 7.65; MUCM = EGP 7.65
Merchant_Funded_UCB = EGP 15.30 (FUNDED_PP; merchant cost)
Total customer cashback = EGP 15.30 = 7.65% of MNS (C1/C2 reference; C3 7.20%; C11 2.25%)
Aura_Funded_UCB = 0; PTC = POF = EGP 17.00
```

**Example E — Partial PP payment: EGP 400 ticket, EGP 250 PP + EGP 150 card, C1 business, inside window**

```text
MNS = EGP 400; POF = 400 × 8.5% = EGP 34.00
CEM = EGP 400; CFEM = 400 × 150/400 = EGP 150
UCB_Gross = 150 × 8.5% × 45% = EGP 5.7375 (≈ EGP 5.74)
No cashback on the EGP 250 PP-paid share
```

**Example F — Individually listed item, C10 vehicle, MNS EGP 10,000**

```text
effective_pof_rate = 3.0% × 0.70 = 2.1%
POF = EGP 210.00
UCB = EGP 0; MUCM = EGP 0; Promo Window = none
PTC = EGP 210.00; floor = 1.50% × 0.70 × 10,000 = EGP 105.00 → pass
```

**Example G — Delivery fee EGP 25 + tip EGP 10**

```text
Aura Delivery Platform Revenue = 25 × 11% = EGP 2.75
Rider Earnings = 25 × 89% + 10 × 100% = EGP 22.25 + EGP 10.00 = EGP 32.25
MNS/POF/cashback impact = EGP 0 (delivery fee and tip excluded)
```

**Example H — Gift of 100 PP (60 Promo + 40 Funded), Stage-gated live conversion where legal permits**

```text
Gross = 100 PP (EGP 100 internal pricing reference)
Conversion commission (50% all-in) = EGP 50.00
Recipient Payout Balance credit = EGP 50.00
Origin split: 30 PP Promo-origin (T+14) + 20 PP Funded-origin (T+21) → EGP 30 / EGP 20 Payout Credits
Recipient receives no PP; withdrawal OFF at MVP / Stage 2 only
```

**Example I — Donation 100 Promo PP**

```text
Day 0–7: provisional Payout Balance credit (gross 100, 50% commission, net 50) non-withdrawable
Day 7 if not declined: final; commission recognized; origin hold Promo T+14 starts (withdrawable at Stage 2 only after hold)
If declined within 7 days: full reversal, commission reversed, exact original 100 Promo PP restored
```

**Example J — Stage 2 Purchased PP pricing (illustrative, NOT live at MVP)**

```text
Web base price P0 = EGP 100 (100 PP)
Store commission 30%: In_App_Price_pre_tax = 100 ÷ 0.70 = EGP 142.86
Store commission 15%: In_App_Price_pre_tax = 100 ÷ 0.85 = EGP 117.65
Rounded to store price tier plus applicable tax
```

**Example K — Budget utilization**

```text
Per-merchant Aura budget used in calendar month = Σ Aura_Funded_UCB (all pairs) ≤ EGP 50,000
Platform Guardrail D used = Σ all merchants Aura_Funded_UCB ≤ Launch_Subsidy_Budget (hard ceiling EGP 3,000,000/month)
When either binds: Aura Promo base pauses for remainder of calendar month; windows do not extend; cover mode may apply
```

---

# 17. Merchant Economics Validation — VAL-012 Calculator

## 17.1 Formula

```text
Merchant Aura Economic Cost
=
POF
+ VAT on POF (where applicable)
+ Gateway Fee (pass-through attributable)
+ Merchant-funded cashback (MUCM + post-window base + cover-mode base)
+ Promotion Spend (Promotional Push, Banner, Sponsored Discovery)
+ Subscription
+ Other directly attributable Aura costs
```

`Merchant Incremental Gross Profit` must be estimated from incremental orders/customers attributable to Aura (or from a controlled comparison/baseline), multiplied by the merchant's gross margin. Attribution claims must distinguish "Aura-attributed" from "incremental caused."

## 17.2 Worked example (validate calculator consistency only — not a forecast)

Merchant with 20 Aura-attributed C1 orders of EGP 200 each (MNS total EGP 4,000), all inside customer Promo Windows, no merchant-funded cashback yet, illustrative 30% gross margin, promotion spend EGP 100, gateway pass-through EGP 60.

```text
Incremental Gross Profit = 4,000 × 30% = EGP 1,200
POF = 4,000 × 8.5% = EGP 340.00
VAT on POF (14%) = EGP 47.60
Gateway Fee = EGP 60.00
Merchant-funded cashback = EGP 0 (Aura-funded Promo base is NOT a merchant cost)
Promotion Spend = EGP 100.00
Subscription = EGP 0
Merchant Aura Economic Cost = 340.00 + 47.60 + 60.00 + 100.00 = EGP 547.60
Merchant Incremental Gross Profit − Cost = 1,200.00 − 547.60 = EGP 652.40 → VAL-012 pass for this merchant
```

If all 20 pairs are post-window with cashback enabled and MUCM 100% (merchant-funded EGP 15.30/order = EGP 306 total):

```text
Merchant Aura Economic Cost = 547.60 + 306.00 = EGP 853.60
Net = 1,200.00 − 853.60 = EGP 346.40 → still positive for this merchant
```

The calculator must show the **Aura-funded Promo base as a memorandum only** (EGP 153.00 in this example: 20 × 7.65) so merchants and analysts see the correct funding source.

## 17.3 Gate

* VAL-012 passes for >50% of sufficiently active merchants in the Stage 4 assessment.
* Any merchant failing VAL-012 is reviewed for category economics, cashback configuration, promotion spend, and attribution method — never silently excluded.

---

# 18. Validation Stages

Aura validation proceeds through four progressively more expensive stages, plus a stage-gated readiness layer for Stage-2 features.

```text
Stage 1 — Problem & Concept Validation
        ↓
Stage 2 — Concierge Marketplace
        ↓
Stage 3 — Real Transaction Validation
        ↓
Stage 4 — Economic Validation
        ↓
Stage 4B — Stage-2 Gated Feature Readiness (no live gated features at MVP)
```

A stage is not complete merely because its calendar period has elapsed. It is complete when its decision gate has been met and the gate scorecard is signed.

---

# 19. Stage 1 — Problem & Concept Validation

## Objective

Determine whether the problem is sufficiently real to justify building the next layer, and establish baseline comprehension of the Virtual Items Policy and merchant economics.

## Methods

* business interviews (§24.1),
* consumer interviews (§24.2),
* prototype demonstrations,
* workflow observation,
* concept tests with disclosure exposure,
* baseline disclosure quizzes (§24.3–24.4).

## Sample

```text
20–30 qualified businesses
30–50 eligible users
```

## Outputs

* confirmed problems and rejected assumptions,
* language users and merchants naturally use,
* highest-value use cases and objections,
* baseline comprehension scores,
* willingness-to-test signals,
* legal/regulatory pre-screen for MVP social conversion accrual.

## Gate scorecard — Stage 1

| Criterion | Threshold | Evidence | Owner |
|---|---|---|---|
| H1 business problem | ≥60% of ≥20 qualified interviews score ≥3 | Interview scores + verbatims | Product/Research |
| H4 consumer problem | ≥50% of users describe relevant discovery pain | Consumer interview notes | Product/Research |
| Concept comprehension | Baseline recorded (not yet pass/fail) | Disclosure quiz | Product/UX |
| Legal accrual pre-screen | Opinion requested / decision path documented | Legal memo/status | Legal/Ops |
| H3/H5 direction | Qualitative signal of activity supply and transaction intent | Prototype tests | Product |

Proceed only if H1 gate passes and H4 is directionally supported; otherwise revise positioning or product proposition.

---

# 20. Stage 2 — Concierge Marketplace

## Objective

Prove supply and demand interaction without requiring the complete platform, while testing Promo Window visibility, merchant cost comprehension, and PP explanations in manual form.

## Initial market unit

```text
10–20 businesses
50–100 users
30+ active activities
```

## Manual activities may include

* merchant onboarding,
* activity setup,
* user matching/customer communication,
* basic redemption,
* manual analytics and cost simulator walkthrough,
* manually prepared transaction examples using the §16 calculator.

Manual stage does **not** activate live PP conversion or withdrawal; any simulated rewards must be clearly marked as simulation and never presented as live money or withdrawal rights.

## Primary measurements

* merchant activation,
* activity creation/refresh,
* user discovery,
* meaningful discovery actions,
* comprehension of PP/cashback disclosures,
* merchant cost comprehension,
* qualitative satisfaction and objections.

## Gate scorecard — Stage 2

| Criterion | Threshold | Evidence | Owner |
|---|---|---|---|
| Merchant activation | ≥60% | Activation funnel | GTM/Ops |
| Meaningful discovery action | ≥25% of activity-view sessions | Event funnel | Product |
| Repeated discovery behavior | Users demonstrate repeat discovery in cohort | Cohort events | Product |
| Merchant comprehension | ≥80% aggregate quiz; no item <65% | Merchant quiz | Product/Ops |
| Promo Window explanation | Merchants can correctly state Aura funds 3 months, disabled after, no referral | Quiz + role-play | Product/Ops |

Proceed to real transaction validation when all gates pass and operational readiness is confirmed.

---

# 21. Stage 3 — Real Transaction Validation

## Objective

Verify that the marketplace can move from discovery to real commerce and that the PP/cashback engine computes, records, reserves, and reverses correctly.

## Test conditions

Small controlled set of verified business merchants and genuine transactions. Must include:

* real customer,
* real merchant,
* real payment,
* real fulfillment,
* real cashback calculation and PP crediting,
* real refund/chargeback handling where applicable,
* at least some transactions using PP tender (fully and partially),
* at least some inside and after Promo Windows (as time allows; if not yet month 4, use controlled clock/QA for config tests but **do not fake live window dates** in reported evidence),
* social gifting/donations only if legal confirms MVP accrual; otherwise test in sandbox only.

## Minimum evidence set (initial)

```text
≥ 100 completed eligible transactions
≥ 10 merchants
≥ 2 categories (business merchants; include individual seller listing test where relevant)
≥ 20 active users
≥ 10 PP-tender transactions (including partial PP/card)
≥ 5 refund/chargeback scenario tests
≥ 1 complete merchant cost statement reconciled to ledgers
```

If a threshold is infeasible at this stage, record the achieved sample and label the result **Preliminary — Sample Below Minimum**; do not declare Stage 3 passed.

## Core metrics

* payment success and transaction completion,
* redemption completion,
* refund rate and reversal correctness,
* PP/cashback calculation correctness,
* PP reserve deposit backing,
* Promo Window state and funding-source correctness,
* merchant value evidence,
* user repeat behavior,
* disclosure comprehension.

## Gate scorecard — Stage 3

| Criterion | Threshold | Evidence | Owner |
|---|---|---|---|
| Payment reliability | Payment success ≥95% on valid attempts; zero unresolved double-charges | PSP/order logs | Engineering/Finance |
| PP/cashback correctness | 100% match to calculator/ledger; zero cashback on PP-funded share | QA audit vs PP ledger | Finance/QA |
| Guardrail compliance | A/B = 100%; D/per-merchant budgets = 100% | Guardrail snapshot | Finance/Risk |
| Promo Window correctness | 100% pair state, start/end, funding source, no reset | Window audit | Engineering/QA |
| Discovery-to-transaction | ≥5% qualified discovery sessions → completed transactions | Funnel + orders | Product |
| Merchant value | Directional VAL-012 evidence; no merchant harmed by undisclosed cashback charges | Merchant statements | Finance/GTM |
| Comprehension | User ≥80% aggregate; Merchant ≥80% aggregate | Quiz | Product/Ops |
| Social conversion | Legal gate status recorded; no live withdrawal; if live, 100% escrow/commission/exact-lot tests | Legal + ledger audit | Legal/Finance |

Proceed to Economic Validation when all Stage 3 gates pass.

---

# 22. Stage 4 — Economic Validation

## Objective

Prove that the marketplace can operate with sustainable transaction economics under realistic conditions and that merchants realize value.

## Minimum dataset

```text
≥ 500 completed eligible transactions
≥ 25 verified merchants (mix of categories; include at least one individual seller if in scope)
≥ 100 active users
≥ 2 calendar months of live operation (or sufficient cohort span for D30 retention)
At least one complete calendar month of Aura budget / Guardrail D observation
Transactions across:
  • multiple MNS values and at least two CEM bands where feasible
  • PP-only, partial PP/card, card-only
  • inside Promo Window and after Promo Window (if feasible)
  • MUCM 0/50/75/100% and post-window enabled/disabled where feasible
  • refunds and chargebacks
  • delivery (if live)
  • gift/donation conversion only if legal permits MVP accrual
```

Where the pilot cannot yet observe month-4 post-window behavior in live time, report it as **Not Yet Observable** and extend the observation or run a controlled future-cohort test; never fabricate a month-4 result.

## Economics evaluation chain

```text
Gross → Net (MNS) → POF → VAT on POF → Aura-funded Promo base → PTC_Final
→ Merchant-funded cashback → Gateway → Refunds/Chargebacks → Platform Contribution
→ Delivery platform revenue (separate) → Conversion commission (separate, if live)
```

## Gate scorecard — Stage 4

| Criterion | Threshold | Evidence | Owner |
|---|---|---|---|
| H6 VAL-012 hard gate | >50% of sufficiently active merchants: Incremental Gross Profit > Aura Economic Cost | Merchant calculator + control/baseline | Finance/GTM |
| H11 Guardrail A | 100% of completed eligible transactions at/above floor | Guardrail snapshot | Finance/Risk |
| H11 Guardrail B | 100% ≤50% POF platform-funded incentives | Guardrail snapshot | Finance/Risk |
| H11 Guardrail D / per-merchant budgets | 100% within limits; pause behavior correct | Budget ledgers | Finance/Risk |
| PTC aggregate | Positive and at/above category floor; reported by category | Ledger P&L extract | Finance |
| PP reserve backing | 100% | PP ledger vs reserve/partner | Finance |
| Six-ledger reconciliation | EGP 0 difference | Ledger reconciliation | Finance/Eng |
| Refunds/chargebacks | Reversals correct 100%; no cap-forfeiture | Reversal audit | Finance/QA |
| Retention | D30 ≥20%; incentive-dependency reviewed | Cohort retention | Product |
| PP effectiveness | Spend ≥40% within 60 days; comprehension ≥80% | PP ledger + quiz | Product |
| Promo lifecycle | Window correctness 100%; prompt ≥30d 100%; enablement ≥40% (where observable) | Prompt/config/window data | Product/GTM |
| Delivery (if live) | 11%/89%, 100% tips pass-through, outside MNS/POF 100% correct | Delivery ledger | Finance/Eng |

## `Launch_Subsidy_Budget` utilization review

The Stage 4 decision must include:

* monthly Aura-funded Promo base spend vs `Launch_Subsidy_Budget`,
* per-merchant budget utilization and concentration,
* budget-pause incidence and cover-mode response,
* whether increasing or decreasing the pilot `Launch_Subsidy_Budget` is justified,
* and confirmation that the hard ceiling EGP 3,000,000/month is not exceeded.

---

# 23. Stage 4B — Stage-2 Gated Feature Readiness (No Live Gated Features at MVP)

These features are **OFF at MVP** and may not be enabled until their gates are satisfied:

* Payout Balance withdrawal (consumer),
* Purchased PP (web and app store),
* virtual card POS acceptance,
* iOS social monetization/gifting where deferred,
* social gifting/conversion if legal does not confirm MVP accrual.

Validation at MVP is limited to tabletop, sandbox, legal, partner, and control tests. **No live money movement, no live withdrawal, no live Purchased PP sale, and no live POS acceptance may occur.**

## 23.1 Readiness scorecard

| Area | Required evidence | Gate |
|---|---|---|
| Legal — remittance/payout perimeter | Written legal opinion; CBE/partner approvals where required | Required before withdrawal/Purchased PP |
| Legal — obliged-entity allocation | Written legal opinion confirming Aura program-level AML obligations and partner allocation; MLRO, records ≥5 years, SAR/STR process | Required |
| Legal — MVP Payout Balance accrual | Written opinion on whether non-withdrawable accrual is permissible; if not, conversion defers to Stage 2 | Required before any live conversion |
| Legal — forfeiture enforceability | Written opinion on deletion/ban/termination forfeiture, escheatment, Payout Balance on closure | Required |
| Legal — age-control enforceability | Written opinion/design for 18+ / 19+ South Korea controls, KYC age verification, and store/age gating | Required |
| Legal — store pricing/anti-steering/iOS 3.1.1 | Written confirmation of store pricing, external purchase/link rules, and iOS social approach | Required before Stage 2 store/Purchased PP/iOS |
| Partner agreements | Executed licensed issuer, remittance/payout, PSP, and card-issuer agreements | Required |
| KYC/AML tooling | Sanctions/PEP/adverse-media screening, ID/liveness, transaction monitoring, MLRO escalation, independent audit plan | Required |
| Holds | Origin holds T+14/T+21/T+30, donations 7-day window, mixed-source proportional lots, change-of-destination cooling tested | Required |
| Destination verification | Own verified PayPal/Egyptian bank; name match; no third party; country/method support | Required |
| Withdrawal controls | Minimum EGP 100; KYC tiers None EGP 0, Tier 1 ≤ EGP 10,000/month, Tier 2 higher; partner fee disclosure; no separate Aura fee; negative balance/recovery; failed payout return | Required |
| Purchased PP | Web price P0; in-app `P0 ÷ (1 − store_commission_rate)` examples; unspent-only refund to original method; store refunds via Apple/Google; web via support; chargeback freezes/negative balance/ban; age/KYC; limits | Required |
| Virtual card POS | CBE-licensed issuer; semi-open prepaid; tokenization compliance; signed/active merchant + item-class check; no cash withdrawal | Required |
| Reconciliation sandbox | 100% match of conversion, commission, reserve release, Payout Credit, holds, payout, refund, chargeback; negative balances recovered | Required |

**Pass rule:** Every row marked required must have a dated, signed artifact and a named owner. Any missing row fails closed and the feature remains "Not available yet" with no launch date. A sandbox test is not a live-launch approval.

---

# 24. Actionable Research Instruments

All instruments are scripts — interviewers may adapt wording but must not lead, promise features, or imply Stage-2 dates. Record consent, role, date, and whether the business/user is in the pilot.

## 24.1 Merchant Interview Guide (30–45 minutes)

**Screen:** decision-maker at a business with an active location/category and recent operating activity. Record category, size, current channels, digital payment use.

**Opening:** "We are researching how local customers discover and choose businesses like yours. There are no right answers; I'll ask about what you actually do today, not what you think you should say."

**Core questions (with probes):**

1. Walk me through how a nearby customer usually finds you today. What works, what doesn't?
   - Probe: cost, time, predictability, attribution, repeat behavior.
2. Tell me about the last time you tried to fill a quiet period or promote an offer. What happened?
3. What have you tried to bring customers back? What did it cost, and how did you know it worked?
4. When a new customer comes from an app or promotion, how do you decide whether it was worth it?
5. Have you used delivery or marketplace apps before? What did you like/dislike about fees, pricing, and support?
6. Imagine a platform where item prices stay your real price, the category fee is disclosed (for example 8.5% for food & beverage), and Aura funds base cashback for a customer's first three months while you can choose to fund cashback after that. What questions or concerns does that raise?
   - Probe: understand POF vs cashback funding; ask "who pays the cashback inside the window?"
7. If post-window cashback is off by default and you can choose 0%, 50%, 75%, or 100% match, what would you need to know before enabling it?
8. What would make you say "this is not for my business"? What would make you try it once?
9. What would you need to see in a monthly statement to trust the fees and settlement? (Show blank statement template; ask what they look for.)
10. Is there anything about points, cashback, gifting, or payouts you would want explained before joining? (Do not pitch Stage-2; record misconceptions.)
11. What would make you stop using the platform after one month?
12. May we contact you for a pilot?

**Scoring:** H1 rubric 0–4 for problem severity; record verbatims for pains; record comprehension errors (not to "fix" the merchant, but to improve onboarding). Note whether the business mentions referral/referral match expectations (should be corrected to "no referral program" in any pilot conversation).

## 24.2 Consumer Interview Guide (20–30 minutes)

**Screen:** 18+ (local majority; 19+ South Korea), lives/works/visits target district, has ordered or booked local services in the past 30 days.

1. Tell me about the last time you looked for something to do or a place to eat nearby. How did you find it?
2. What frustrates you about delivery/booking apps — prices, fees, delivery expectations, support, rewards? Ask for a specific story.
3. When an app shows points or cashback, what do you assume it means? Can you withdraw it? What would you expect?
4. If points were a virtual item usable only inside the app — not cash, no direct withdrawal — how would that affect your interest? (Record comprehension; do not defend.)
5. What would make you trust a local discovery app enough to try it once? To use it again?
6. Show card: "Aura funds base cashback for your first 3 calendar months at each business; after that, the business may choose to fund it or not. There is no monthly cap." What questions does that raise?
7. If you could send points as a gift and the recipient gets a separate Payout Balance after a 50% default commission, and withdrawal is not available at MVP, what would you expect to happen? (Record; do not promise availability.)
8. What would make you stop using the app after one order?
9. Do you share or invite friends to apps? What would motivate you to share if there were no referral reward? (Non-financial only.)
10. May we contact you for a pilot?

**Scoring:** H4 problem evidence; VAL-008 comprehension items; trust objections; no leading toward reward desirability.

## 24.3 Merchant Disclosure Quiz (VAL-010)

Administer after onboarding/demo. Correct answers in parentheses. Pass = ≥80% aggregate correct and no item <65%.

1. How is the Platform One Fee set? (By item category, e.g., C1 8.5% to C11 2.5%; business ×1.00; individually listed ×0.70; not negotiated by volume and not changed by subscription)
2. Inside a customer's Promo Window, who funds the base cashback? (Aura; it is not deducted from your settlement)
3. After a customer's Promo Window ends, what happens if you do not enable cashback? (No base cashback is generated; disabled by default)
4. What are the MUCM options and default? (0% default, 50%, 75%, 100% of base UCB; merchant-funded; the total cashback % and EGP example are shown)
5. If Aura's Promo budget pauses during the window, what can you do to keep customer cashback? (Enable cover mode to fund base + MUCM; the window does not extend; already opted-in MUCM continues if cover mode is off)
6. What is the PP Reserve Deposit? (The backing allocation for merchant-funded Platform Points; not a second charge on top of merchant-funded cashback)
7. Does upgrading your subscription reduce POF or change cashback? (No; subscriptions are entitlements only)
8. Is there a referral program or merchant referral match? (No)

## 24.4 User Disclosure Quiz (VAL-008)

Correct answers in parentheses. Pass = ≥80% aggregate correct and no item <65%.

1. Are Platform Points cash that can be withdrawn directly to your bank or PayPal? (No; PP is a virtual item with no monetary value outside Aura and no direct withdrawal)
2. What part of an eligible purchase earns cashback? (Only the card-paid share; PP-paid portion earns no cashback)
3. Is there a monthly cashback cap that can take back points already credited? (No; a per-transaction CEM cap and an anti-fraud risk ceiling may stop excess from being generated, but already-credited PP is not forfeited by a cap or program limit)
4. How long does Aura fund base cashback at a new business? (Three calendar months from the first qualifying completed purchase for that user–merchant pair; after that it depends on the business enabling cashback)
5. If you send a 100 PP gift, what does the recipient receive? (A separate Payout Balance after the disclosed conversion commission — 50% default all-in — not PP; subject to eligibility and Stage-2 rules)
6. Can you withdraw Payout Balance at MVP? (No; withdrawal is Stage 2 only; minimum EGP 100, KYC/age and origin holds; recipient must be 18+/19+ South Korea)
7. When do Promo PP expire? (After 24 consecutive months of account inactivity with at least 30 days' notice; Funded PP and Purchased PP have no time-based expiry while the account is open and in good standing; deletion/ban/termination forfeits remaining PP without refund except where law requires otherwise)

## 24.5 Survey Instruments

**Merchant survey (target n ≥ 30; 5-point Likert + open):**

* usefulness of discovery exposure, cost transparency, settlement statement, and cashback controls;
* willingness to enable post-window cashback at 0/50/75/100% MUCM and with an optional monthly cap;
* willingness to pay for subscriptions/advertising/AI (entitlements described without any transaction-rate discount claim);
* comprehension spot-checks from §24.3 (two items);
* open: biggest concern about the commercial model.

**Consumer survey (target n ≥ 100; 5-point Likert + open):**

* relevance of nearby discovery, trust in price parity/no hidden fees, delivery expectation honesty;
* three §24.4 quiz items;
* likelihood to use PP at checkout once explained, likelihood to gift/donate once explained;
* open: "What would make you distrust this?"

**Survey analysis rules:** report aggregate and segment scores with n; no significance claims below n=30 per segment; open-text reviewed for comprehension/trust issues; survey data never used to override observed behavior (VAL-002).

## 24.6 Merchant Cost Simulator Script

Run during onboarding and at the pre-enable prompt. Inputs: category mix, card-paid share assumption, current/proposed MUCM, inside-window vs post-window vs cover-mode scenario.

**Script example (C1, EGP 200, 100% card-paid):**

```text
Inside window, Aura funding available, MUCM 0%:
  Customer cashback = EGP 7.65 (3.825% of MNS) — Aura-funded Promo PP, not a merchant charge
  Your cost = POF EGP 17.00 + VAT on POF (illustrative 14%) EGP 2.38 + gateway pass-through

After window, cashback OFF (default):
  Customer cashback = EGP 0; your cost = POF + VAT + gateway

After window, cashback ON, MUCM 0%:
  Customer cashback = EGP 7.65 (3.825% of MNS) — merchant-funded
  Your cost adds EGP 7.65 (backed by PP Reserve Deposit; not an extra charge)

After window, cashback ON, MUCM 100%:
  Customer cashback = EGP 15.30 (7.65% of MNS) — merchant-funded
  Your cost adds EGP 15.30 (base EGP 7.65 + MUCM EGP 7.65)

Aura budget pause inside window, cover mode ON:
  Aura base pauses; you may fund base + MUCM (same as enabled case)
  The customer's 3-calendar-month window does NOT pause or extend
```

Ask the merchant to predict the merchant charge in each scenario; record errors. Correct any misconception immediately and re-ask.

---

# 25. Metric Dictionary

Every production metric must define: name, formula, numerator, denominator, event source, time window, cohort, exclusions, owner, and version. Definitions below are canonical for Phase 4 unless Phase 3/Phase 5.1 define a ledger field.

## 25.1 Marketplace and commerce

| Metric | Formula |
|---|---|
| Active Merchants | Verified business merchants with ≥1 published activity or ≥1 completed transaction in trailing 30 days |
| Active Users | Verified users with ≥1 session or transaction in trailing 30 days (report discovery-active and transacting separately) |
| Merchant Activation Rate | Activated merchants / onboarded merchants |
| Commercially Activated Rate | Merchants with ≥1 completed transaction / onboarded merchants |
| Activity Refresh Rate | Merchants with new/materially updated activity in 30 days / active merchants |
| Activity Survival | Activities valid and maintained at day 30 / published activities |
| Discovery Activation Rate | Users viewing ≥1 activity / new users reaching discovery |
| Meaningful Discovery Rate | Sessions with meaningful discovery action (engagement or commercial) / activity-view sessions |
| Commercial Action Rate | Sessions with commercial action / activity-view sessions |
| Payment Completion Rate | Successful payments / payment attempts |
| Transaction Completion Rate | Completed transactions / payment attempts |
| Discovery-to-Transaction Rate | Completed transactions / qualified activity discovery sessions |
| Repeat Transaction Rate | Users with ≥2 completed transactions in 60 days / users with ≥1 completed transaction |
| D7 / D30 Retention | Cohort users active on day 7 / day 30 / cohort users |

## 25.2 PP, cashback, and Promo Window

| Metric | Formula / definition |
|---|---|
| Cashback Calculated | `UCB_Gross = CFEM × effective_pof_rate × 45%` before truncation; business only; zero on PP-funded portions and individual sellers |
| CFEM | `CEM × card_funded_amount / MNS`; zero when MNS < 150 or ineligible |
| PP Credited (EGP eq) | Sum of `Base_Credited + MUCM_Credited` (Promo + Funded; Purchased only Stage 2) |
| Cashback on PP-Funded Share | Sum of cashback generated on PP-applied amount; must be EGP 0 |
| PP Spend Rate | PP spent at merchants / PP credited in cohort (EGP eq; 60-day window initial gate) |
| PP Redeemer Rate | Users spending ≥1 PP / users credited PP |
| PP Tender Share | PP applied / order value where PP accepted |
| PP Outstanding Liability | PP ledger total balance by class (EGP eq) |
| PP Reserve Backing Coverage | Reserve/safeguarding funds / PP outstanding liability (target 100%) |
| Valid Promo Window State Rate | Transactions with valid snapshot / eligible business transactions |
| Promo Window Coverage | Eligible business transactions inside window / all eligible business transactions |
| Promo Window Active Pairs | Distinct verified pairs with `promo_start_at ≤ t < promo_end_at` |
| Pairs Rolling Off in 30 Days | Distinct pairs with `promo_end_at` in next 30 days |
| Pre-Enable Prompt Delivery Rate | Eligible merchants prompted ≥30 days before earliest window end / eligible merchants |
| Pre-Enable Prompt Review Rate | Prompt opened / prompted |
| Post-Window Enablement Rate | Merchants enabling cashback before a pair's first eligible month-4 transaction / merchants with a pair reaching month 4 |
| MUCM Distribution | Merchants by configured MUCM rate / merchants with cashback config |
| Cover Mode Adoption | Merchants enabling cover mode / merchants exposed to an Aura budget pause with active pair window |
| Aura Budget Pause Incidence | In-window transactions with Aura base paused / all in-window eligible transactions |
| Per-Merchant Aura Budget Utilization | Merchant `Σ Aura_Funded_UCB` in month / EGP 50,000 |
| Guardrail D Utilization | Platform `Σ Aura_Funded_UCB` in month / Launch_Subsidy_Budget |
| No-Cap-Forfeiture Incidents | Count of PP voided due to cap/budget/program limit; target 0 |

## 25.3 Gifts, donations, and Payout Balance

| Metric | Formula / definition |
|---|---|
| Gift Escrow Acceptance Rate | Accepted/released gifts / gift escrow opened |
| Gift Decline/Timeout Rate | Declined or timed-out gifts / gift escrow opened |
| Exact-Lot Restoration Accuracy | Reversals restoring exact original PP lots / all reversals (target 100%) |
| Finalized Conversion Volume | Σ finalized gift/donation gross (EGP eq) |
| Conversion Commission Revenue | Finalized gross × conversion_commission_rate (default 50% all-in) |
| Recipient Payout Credit | Finalized gross − commission |
| Payout Balance Outstanding | Sum of Payout Balance ledger credits not withdrawn (EGP) |
| Payout Balance Origin Mix | Matured/pending Payout Credits by origin (Promo/Funded/Purchased) / total |
| Origin Hold Adherence | Lots released for withdrawal only after T+14/T+21/T+30 (+7-day donation window) / lots attempted |
| Withdrawal Funnel (Stage 2 only) | Eligible Payout Balance → KYC tier eligible → matured lots → min EGP 100 → withdrawal requested → paid / failed |

## 25.4 Merchant value, economics, and delivery

| Metric | Formula / definition |
|---|---|
| Merchant Aura Economic Cost | POF + VAT on POF + gateway + merchant-funded cashback + promotion spend + subscription + other direct Aura costs (VAL-012) |
| Merchant Incremental Gross Profit | Incremental Aura-attributed revenue × merchant gross margin (method-labeled) |
| VAL-012 Pass Rate | Sufficiently active merchants passing VAL-012 / sufficiently active merchants |
| POF Revenue | Σ MNS × effective_pof_rate |
| Aura-Funded Promo Cost | Σ Aura_Funded_UCB |
| Platform-Funded Incentives | Aura_Funded_UCB + other approved platform incentives (≤50% POF, Guardrail B) |
| PTC | POF − Aura_Funded_UCB |
| PTC_Final | POF − Aura_Funded_UCB − Other_Platform_Funded_Incentives |
| Guardrail A Compliance | Transactions with `PTC_Final ≥ floor × MNS` / completed eligible transactions |
| Guardrail B Compliance | Transactions with platform-funded incentives ≤50% POF / completed eligible transactions |
| Value-Creating Transactions (VAL-011) | Completed eligible transactions with MNS ≥150 and PTC_Final ≥ floor × MNS, not refunded/charged back/fraud-flagged |
| North Star Metric | Completed Value-Creating Local Transactions per Active User |
| Delivery Platform Revenue | Σ completed delivery fees × 11% |
| Rider Earnings | Σ completed delivery fees × 89% + 100% of tips |
| Tip Pass-Through Rate | Tips paid to rider / tips collected (100%) |
| Delivery Fee/Tip MNS Contamination | EGP 0 (must never enter MNS/POF/cashback) |
| Six-Ledger Reconciliation Difference | Sum of differences across User Reward, Merchant, Platform+Clearing, Tax, PP, Payout ledgers (must be EGP 0) |

---

## 25.5 Expansion (Decision #214)

| Metric | Definition | Notes |
|---|---|---|
| Random→Offline Action Rate | Random opens producing a trackable offline action within 24h ÷ Random opens | H12a; reported by item kind |
| Game Creation Allowance Utilization | Creations by path (free / subscription / per-use fee) | Participation is never in this metric |
| Game Finish Rate | Finished games ÷ started games | By class (regular/sponsored) and format |
| Sponsored Prize Fulfillment Rate | Prize obligations fulfilled on time ÷ obligations due | Sponsor accountability signal |
| Hosted Event Repeat Rate | Hosts publishing a 2nd event within 60 days ÷ first-time hosts | H12b |
| Supervision Acceptance Rate | Accepted ÷ sent Date supervision invites | Sandbox until legal gate |
| C2C Sell-Through | Completed sales ÷ listings (60d window) | Individual sellers only |
| Task Completion / Release Rate | Released escrows ÷ accepted tasks | Disputes reported separately |
| Per-Hire Fee Dispute Rate | Disputed hire fees ÷ confirmed hires | |
| Limit→Paid Conversion | (Subscriptions started + per-use fees consumed) ÷ limit-hit users | By feature; H12f |
| Safety Report Rate (Play/Date) | Reports per 100 sessions/meetups | Hard gate input (§15A.2), never averaged away |

---

# 26. Event Instrumentation

Aura must capture the event stream required to reconstruct the funnel and reconcile financial facts. Financial events use server-confirmed states (EVT-002) and reference ledger entries where applicable.

## 26.1 Identity and eligibility

* `account_created`, `verification_completed`, `age_gate_result` (boolean/region only; no DOB in analytics), `kyc_tier_changed` (Stage 2/strict need-to-know), `login`, `account_activated`.

## 26.2 Discovery and engagement

* `map_opened`, `map_moved`, `search`, `activity_impression`, `activity_viewed`, `business_viewed`, `explore_viewed`, `save`, `unsave`, `follow`, `unfollow`, `share_clicked`, `like`, `comment`.
* Non-financial acquisition source may be captured at first touch (e.g., `acquisition_source`, `share_click`) for analytics only; it must never create a reward, commission, or transaction-level financial linkage. No `referral_*` financial events exist.

## 26.3 Commerce

* `checkout_started`, `pp_tender_selected`, `payment_started`, `payment_succeeded`, `payment_failed`, `order_completed`, `redemption_completed`, `refund_requested`, `refund_completed`, `chargeback_opened`.

## 26.4 Rewards / PP / Promo Window / configuration

* `cashback_calculated`, `pp_credited` (class internal), `pp_spent`, `pp_clawed_back`, `pp_reserve_deposited`, `pp_reserve_released`, `pp_expired_promo_inactivity`, `pp_forfeited_closure`;
* `promo_window_started`, `promo_window_rolloff_warning_30d`, `pre_enable_prompt_shown`, `pre_enable_prompt_opened`, `cashback_config_changed` (version + effective timestamp + prospective flag), `mucm_changed`, `cover_mode_changed`, `merchant_cap_changed`, `aura_budget_pause_started`, `aura_budget_pause_ended`, `guardrail_triggered` (A/B/D);
* `cost_simulator_opened`, `cost_simulator_scenario_viewed`.

## 26.5 Gifts, donations, and Payout (ONLY where legally enabled; otherwise sandbox tags)

* `gift_escrow_opened`, `gift_accepted`, `gift_declined`, `gift_timeout_returned`, `gift_released`, `donation_sent`, `donation_declined`, `donation_finalized`, `conversion_commission_recognized`, `payout_credit_created` (origin lot metadata internal), `payout_credit_matured` (Stage 2), `payout_withdrawal_requested` (Stage 2 only), `payout_paid`, `payout_failed`, `payout_negative_balance` (Stage 2);
* sandbox events tagged `environment = sandbox` and never mixed into live dashboards.

## 26.6 Merchant and delivery

* `merchant_onboarding_started`, `merchant_onboarding_completed`, `merchant_verified`, `activity_created`, `activity_published`, `activity_updated`, `analytics_viewed`, `statement_viewed`, `campaign_launched`;
* `delivery_fee_quoted`, `delivery_completed`, `delivery_refunded`, `tip_collected`, `tip_paid_to_rider`.

## 26.7 Event Quality Rules

* **EVT-001 — Unique Event ID:** every analytics event has a unique event ID.
* **EVT-002 — Server Confirmation:** financial events use server-confirmed states, never client-only events.
* **EVT-003 — Timestamp:** every event includes a server timestamp.
* **EVT-004 — Actor:** every event identifies the relevant user, merchant, or system actor (pseudonymous ID).
* **EVT-005 — Source:** every event records originating surface/channel.
* **EVT-006 — Version:** major event definitions are versioned.
* **EVT-007 — No Sensitive Payloads:** no payment credentials, government IDs, KYC documents, or unnecessary personal data.
* **EVT-008 — Idempotent Financial Event Keys:** financial events carry idempotency keys matching ledger entries; duplicate ingestion is deduplicated.
* **EVT-009 — No Class/Payout Leakage:** merchant-facing and advertising analytics never expose a customer's PP class, funding source, Payout Balance, holds, or withdrawal status.
* **EVT-010 — Stage Flag:** events for gated features include a stage/environment flag; live dashboards exclude sandbox and disabled-feature events.

---

## 26.8 Expansion (Decision #214)

Required events (server-emitted, correlation ids per §26.7): `random_presented`, `random_opened`, `random_skipped`, `game_created` (class + entitlement path), `game_joined`, `game_finished`, `sponsored_game_published` (prize obligation id), `prize_fulfilled`, `event_hosted`, `event_joined`, `date_supervision_invited/accepted/declined`, `date_sharing_started/ended`, `c2c_listing_published`, `c2c_transaction_completed`, `job_task_escrow_funded/released/disputed`, `job_hire_confirmed`, `entitlement_limit_reached`, `subscription_started/ended`, `per_use_fee_consumed/refunded`. No precise location coordinates in analytics payloads — aggregates/coarse cells only.

---

# 27. Experiment Library

Every experiment must define hypothesis, population, control, treatment, primary metric, guardrail metrics, duration, stopping rule, and decision rule. The following library is the approved starting set.

| ID | Experiment | Arms | Primary metric | Guardrails | Decision rule |
|---|---|---|---|---|---|
| EXP-01 | Cashback incrementality | Reward-exposed vs eligible control / step-down | Incremental transactions and PTC | Refund, fraud, margin, D30 | Continue platform-funded Promo only if incremental contribution > Aura Promo cost |
| EXP-02 | Promo Window transparency | Detailed window disclosure vs summary at signup/checkout | Comprehension score; PP spend; complaints | Confusion support contacts | Adopt variant with higher comprehension without lower conversion |
| EXP-03 | Post-window pre-enable prompt | Cost simulator + examples vs basic prompt | Prompt review and post-window enablement | Merchant complaints; unintended enablement | Adopt higher informed enablement; never auto-enable |
| EXP-04 | MUCM presentation | EGP worked example + total % of MNS vs generic % | Comprehension; MUCM 0/50/75/100 selection accuracy | Mis-selling complaints | Adopt clearer presentation |
| EXP-05 | Checkout delivery transparency | 11%/89% + tips disclosure vs basic fee line | Trust score; checkout completion | Checkout abandonment | Adopt if trust improves without material conversion loss |
| EXP-06 | Gift conversion preview | Full commission + net Payout + Stage-2 clarity vs brief | Comprehension; send completion | Misunderstanding; support contacts | Adopt full preview |
| EXP-07 | Subscription neutrality messaging | Explicit "no POF/cashback change" vs generic plan benefits | Upgrade conversion; comprehension | Refund/complaints | Adopt honest messaging |
| EXP-08 | Non-financial share attribution | Share link with analytics-only source vs no link | New-user activation; no referral reward | Any expectation of reward | Keep only if non-financial attribution improves learning without reward expectations |
| EXP-09 | DP / no-cap-forfeiture messaging | Explicit "no cap forfeiture; excess not generated" vs basic | Comprehension; complaint rate | Trust | Adopt clearer version |
| EXP-10 | Delivery fee split display | Split shown before payment vs fee shown only | Trust/completion | Abandonment | Adopt transparent display unless material harm |

**Stage-2 experiments** (withdrawal, Purchased PP, POS, iOS social) are designed but **not run live** until Stage 4B gates pass.

---

# 28. Cohort Structure

Every major experiment and validation report should define:

```text
Acquisition Cohort
+ Merchant Cohort
+ Activity Cohort
+ Transaction Cohort
+ Pair Promo Window Cohort
+ Cashback Configuration Cohort
+ PP/Payout Cohort (internal)
```

## 28.1 Merchant cohorts

Group by: onboarding month, category, location, GMV band, activity frequency, paid-plan status, cashback-enabled status, MUCM setting, cover mode, and whether the merchant reached post-window month 4. **No referral participation.**

## 28.2 User cohorts

Group by: acquisition source (including non-financial share attribution where present), signup month, geographic market, first activity viewed, first transaction, age/KYC eligibility band (minimum necessary), reward exposure, PP spend behavior. **No referral status.**

## 28.3 Transaction cohorts

Group by: MNS band, category, activity type, payment method (card vs PP split), pair window month (1–3 vs 4+), funding source (Aura Promo vs merchant-funded), MUCM rate, cashback status, refund/chargeback, delivery presence. **No referral status.**

## 28.4 PP / Payout cohorts (internal)

Group PP credits by class and origin lot; conversions by gross, commission, origin split, hold maturity; Payout Balance by origin mix and status. Merchant-facing views show only aggregates and the merchant's own charges.

---

# 29. Data Integrity, Reconciliation, and Exclusions

## 29.1 Reconciliation requirement

Validation data must reconcile across:

```text
Product Events
      ↕
Commerce Orders
      ↕
Six Ledgers (User Reward, Merchant, Platform+Clearing, Tax, PP, Payout)
      ↕
Merchant Statements / Settlement
      ↕
Partner / PSP / Store Reports where applicable
```

A validation report cannot use analytics totals without reconciling them to transactional records and ledger entries. The following must tie to EGP 0 difference for the report period:

* POF accrual vs merchant charges and platform revenue,
* cashback/PP credits vs PP ledger and PP Reserve Deposits,
* merchant-funded cashback vs merchant deductions and reserve deposits,
* refunds/chargebacks vs reversal entries and PP balances,
* delivery fee split vs rider earnings and Aura delivery revenue,
* conversion commission vs reserve release and Payout Balance credits (if live),
* VAT/tax ledger where applicable.

## 29.2 Exclusions

Validation metrics exclude:

* internal test accounts,
* known fraudulent transactions,
* reversed/refunded transactions where the final economic state is invalid (report refund rate separately),
* duplicate transactions,
* chargebacks where the final economic state is invalid,
* artificial founder-generated activity,
* known gaming behavior,
* sandbox or disabled Stage-2 feature events.

Excluded activity must still be retained for audit purposes. Report the excluded volume and rationale alongside the validated totals.

---

# 30. Success Dashboard

The Phase 4 dashboard contains the following sections. Every number is server-sourced and refreshable; filters default to the pilot cohort.

## 30.1 Marketplace

```text
Active Users (discovery-active / transacting)
Active Merchants (verified / active / commercially active)
Active Activities
Transaction Density (per active user, per active merchant)
```

## 30.2 Discovery and commerce

```text
Activity Views
Meaningful Discovery Action Rate
Commercial Action Rate
Checkout Starts
Payment Completion Rate
Completed Transactions
Discovery-to-Transaction Rate
Refund Rate / Chargeback Rate
```

## 30.3 Retention

```text
D7 Retention
D30 Retention
Repeat Transaction Rate
Incentive-Independence View (exposed vs control where feasible)
```

## 30.4 Merchant value

```text
Aura-Attributed Transactions / GMV (labeled attributed)
Repeat Customers
Merchant Incremental Gross Profit (method-labeled)
Merchant Aura Economic Cost
VAL-012 Pass Rate
Merchant Retention (D60)
Aura-Funded Promo Base memorandum (not a merchant deduction)
Merchant-Funded Cashback (MUCM + post-window + cover)
```

## 30.5 Cashback, PP, and Promo Window

```text
PP Credited (EGP eq; internal class split)
PP Spent and PP Spend Rate
PP Redeemer Rate
PP Tender Share / Partial PP Tender Share
Cashback on PP-Funded Share (must be 0)
PP Reserve Backing Coverage
Cap-Forfeiture Incidents (must be 0)
Promo Window Active Pairs / Rolling Off in 30 Days
Window State Correctness
Pre-Enable Prompt Delivery / Review Rate
Post-Window Enablement Rate
MUCM Distribution
Cover Mode Adoption
Aura Budget Pause Incidence
Per-Merchant Aura Budget Utilization
Guardrail D Utilization
```

## 30.6 Social conversion and Payout (only if legal MVP accrual permits live; otherwise sandbox readiness only)

```text
Gift Escrow Acceptance / Decline / Timeout
Exact-Lot Restoration Accuracy
Finalized Conversion Volume
Conversion Commission Revenue
Payout Balance Outstanding / Origin Mix
Withdrawal Funnel (Stage 2 sandbox; OFF at MVP)
```

## 30.7 Economics and delivery

```text
POF Revenue
Aura-Funded Promo Cost
Platform-Funded Incentives / POF
PTC and PTC_Final
PTC / MNS
Guardrail A / B / D Compliance
Six-Ledger Reconciliation Difference
Delivery Platform Revenue (11%)
Rider Earnings (89% + 100% tips)
Tip Pass-Through Rate
```

## 30.8 GTM and quality (owned with Phase 4.1)

```text
Acquisition Source Mix (non-financial attribution only; no referral cost/reward)
Channel Activation / Transaction / Retention / Value
Support Contacts per 100 Transactions
Comprehension Scores (Merchant / User)
Complaints (billing, cashback, forfeiture, withdrawal expectations)
```

---

## 30.9 Reality expansion (Decision #214)

| Metric | Target / use |
|---|---|
| Random→offline action rate | H12a gate (§15A) |
| Games/events hosted by path (free vs. paid) | Supply health; paid-path share must not crowd out free creation below pilot viability |
| Sponsored games + prize fulfillment | Sponsor demand and accountability |
| C2C sell-through, task completion, confirmed hires | Marketplace/work liquidity |
| Limit→paid conversion, allowance-farming signals | Entitlement economics + abuse watch |
| Safety reports (Play/Date) | Hard-gate input — any sustained adverse trend pauses exposure |

---

# 31. Scaling Gate, `Launch_Subsidy_Budget`, and Phase 4.1 Handoff

## 31.1 `Launch_Subsidy_Budget` pilot parameter

Phase 3 §2.2 sets Guardrail D: `Σ Aura_Funded_UCB per month ≤ Launch_Subsidy_Budget`, with a hard ceiling of **EGP 3,000,000/month** unless amended by Phase 3, and a locked per-merchant Aura budget of **EGP 50,000/month** across all its customer Promo Windows.

For Phase 4 pilot governance, the initial `Launch_Subsidy_Budget` is set at:

```text
Stage 1–3 (validation pilot): EGP 250,000 per calendar month
Stage 4 / local public launch: may be raised up to EGP 1,000,000 per calendar month
after Stage 3 + Stage 4 economic evidence
Hard ceiling: EGP 3,000,000 per calendar month (Phase 3); anything above requires a Phase 3 amendment
```

Rules:

* Any increase requires a recorded validation decision referencing: Guardrail A/B compliance, PTC by category, budget utilization, pause incidence, cover-mode impact, and merchant value evidence.
* The per-merchant Aura budget is locked at EGP 50,000/month and is subordinate to Guardrail D.
* When `Launch_Subsidy_Budget` is exhausted, Aura-funded Promo base pauses for new transactions for the remainder of the calendar month; windows do not pause or extend; merchant-funded cashback/MUCM and cover mode continue.
* Decreases are permitted when utilization or economics do not justify the budget; decreases must be documented with merchant communications where applicable.

## 31.2 Scale-readiness gate

A pilot market is **scale-ready** only when:

```text
Problem evidence (H1) supported
AND Merchant activation (H2) supported
AND Activity adoption (H3) supported
AND User discovery (H4) supported
AND Commercial action and ≥5% discovery-to-transaction (H5) supported
AND Real transactions occur with payment reliability
AND Merchant value (VAL-012) supported for majority of sufficiently active merchants
AND D30 retention ≥20% and not incentive-dependent
AND PP comprehension ≥80% and no-cap-forfeiture = 0
AND Promo Window correctness = 100%; prompt ≥30 days = 100%; enablement ≥40% (or Not Yet Observable with extension plan)
AND Guardrails A/B/D compliance = 100%; six-ledger reconciliation = EGP 0
AND Launch_Subsidy_Budget utilization reviewed and approved
```

Stage 4B gates are **not** required for MVP scale; they are required before any Stage-2 feature goes live.

## 31.3 Handoff to Phase 4.1

When the scaling gate passes, Phase 4.1 uses the evidence to decide district expansion, channel budgets, merchant messaging, and public launch readiness. Phase 4.1 must not launch a gated feature or promise a Stage-2 date; it must carry forward the same disclosures, scripts, and budget constraints.

---

# 32. Kill / Pivot Criteria

Aura should consider a major product or commercial pivot when repeated testing demonstrates:

### Problem Failure

Users/businesses do not experience the assumed pain (H1 fails after adequate sample).

### Adoption Failure

Businesses repeatedly refuse to activate despite reasonable onboarding (H2 fails).

### Discovery Failure

Users do not find activity-based discovery useful (H4 fails).

### Conversion Failure

Discovery produces attention but not commercial actions or transactions (H5 fails after iteration).

### Merchant Value Failure

Transactions occur but VAL-012 fails for a majority of active merchants.

### Economics Failure

Transactions cannot meet Guardrail A/B/D under realistic conditions, or PTC is negative/below floor, or PP reserve backing cannot be maintained.

### Retention Failure

Users transact once but do not return after incentives are reduced (H7 fails; incentive dependency).

### PP / Virtual-Item Failure

Users systematically misunderstand PP as withdrawable cash, or the product/UX cannot correct the misconception (H8 comprehension fails), or any cap-forfeiture occurs. Immediate remediation before further scale.

### Promo Lifecycle Failure

Windows cannot be enforced accurately, pre-enable prompts do not reach merchants ≥30 days before end, or merchants are surprised by post-window cashback charges. Freeze expansion and fix configuration/consent before proceeding.

### Conversion / Payout Failure

If live conversion (where legal) produces ledger mismatch, exact-lot restoration errors, commission misdisclosure, or any live withdrawal at MVP, disable the feature immediately and investigate; this is a stop-ship control failure.

### Delivery Failure (if live)

Delivery fees/tips contaminate MNS/POF/cashback, the 11%/89% split or 100% tip pass-through is incorrect, or refund reversal fails. Disable delivery layer until fixed.

### Expansion Safety Failure (Decision #214)
Sustained harassment/stalking signals in games or meetups, supervision failures, rigged/collusive sponsored games, or systematic allowance farming → pause implicated feature exposure, keep safety fixes ahead of growth metrics.

### Legal / Regulatory Block

A required legal opinion or partner/licence gate is not satisfied. The affected feature remains OFF; this is not a product failure, but launching would be.

The purpose of these criteria is to stop prolonged investment in an unsupported assumption and to prevent launching unsafe or non-compliant features.

---

# 33. Validation Reporting

Every completed validation stage must produce a report containing:

1. Hypotheses tested,
2. Population and cohort definitions,
3. Method and instruments used,
4. Sample size and exclusions,
5. Metric definitions and formulas,
6. Results (observed facts),
7. Segment breakdown,
8. Qualitative findings and comprehension scores,
9. Economic results (calculator + ledger extracts),
10. Data-quality limitations, legal gates, and open items,
11. Interpretation,
12. Decision (Pass / Iterate / Pivot / Stop / Blocked on Legal Gate),
13. Required changes and owners,
14. Gate scorecard sign-off and date.

## 33.1 Report standard — fact, interpretation, decision

Each result must distinguish:

```text
Observed Fact
from
Interpretation
from
Decision
```

Example:

```text
Observed:
18 of 30 merchants published an activity and 15 of those 18 completed
at least one transaction; merchant quiz average was 86% with two items below 65%.

Interpretation:
60% activation in the pilot cohort; comprehension is generally adequate but
the MUCM/Reserve Deposit explanation needs revision.

Decision:
H2 activation gate passes; H2 comprehension gate fails until copy is revised;
Stage 2 proceeds to a 2-week copy iteration, not public launch.
```

## 33.2 Stage 2 gated reporting

For any Stage-2 gated feature, the report must state clearly:

```text
Status: NOT LIVE AT MVP / Sandboxed only / Blocked on Legal Gate
Evidence: [legal memo, partner agreement, sandbox result]
Live launch recommendation: None / Recommend only after gates in §23
```

No report may imply that a sandbox or tabletop success is a live launch approval.

---

# 34. Phase 4 v2 Acceptance Criteria

Phase 4 v2 is complete when:

* [ ] The 11 hypotheses (H1–H11) are defined with evidence, methods, and gates; no referral hypothesis exists.
* [ ] VAL-001 through VAL-012 are defined; VAL-011 and VAL-012 match Phase 5.2 §18.2.
* [ ] Interview guides, survey instruments, disclosure quizzes, and cost simulator script exist (§24).
* [ ] The unit economics calculator and worked examples reproduce Phase 3 results (C1 EGP 200: POF 17.00, UCB 7.65, PTC 9.35; post-window MUCM 100%: total 15.30 = 7.65% MNS; C11 individual POF 1.75%; delivery EGP 25 → 2.75 / 22.25; gift 100 → 50 / 50).
* [ ] `Launch_Subsidy_Budget` pilot parameter is set within the EGP 3,000,000/month hard ceiling (§31).
* [ ] Stage 1–4 gates and Stage 4B readiness gates are defined with scorecards.
* [ ] Event instrumentation removes all referral financial events and includes PP, Promo Window, config, budget, gift/donation, Payout, delivery, and idempotency events.
* [ ] Metrics exclude referral metrics and include pair-window coverage, month-4 post-window enablement, MUCM distribution, PP accrual/spend/gift rates, conversion commission revenue, Payout Balance origin mix, hold/withdrawal funnel, Guardrail D and per-merchant budget consumption.
* [ ] No document text implies a monthly user cashback cap, cap forfeiture, 5% social fee, 2% withdrawal fee, referral subsidy/match, or live Stage-2 withdrawal/Purchased PP at MVP.
* [ ] Reporting template and stage-gated reporting rule exist.
* [ ] Phase 4.1 builds on these gates and metrics without conflicting definitions.

---

# 35. Final Position

Aura's validation philosophy is:

```text
Do not ask:
"Did people like Aura?"

Ask:
"Did real people and businesses repeatedly perform
the behaviors required for Aura to become a viable marketplace
under the Virtual Items Policy and honest unit economics?"
```

The validation chain is:

```text
Problem
  ↓
Adoption
  ↓
Discovery
  ↓
Commercial Action
  ↓
Transaction
  ↓
PP Reward (card-funded only, per-pair Promo Window)
  ↓
PP Spend / Finalized Gift or Donation Conversion
  ↓
Retention
  ↓
Merchant Value (VAL-012)
  ↓
Platform Contribution (Guardrails A/B/D)
  ↓
Platform Economy (delivery, subscription, conversion layers separate)
  ↓
Scale (Phase 4.1)
```

Only evidence that survives this chain should be used to justify the next stage of investment. Every gate result must be recorded in the fact / interpretation / decision format so assumptions are never presented as evidence, and Stage-2 features are never described as live before their gates are met.

---

**End of Phase 4 — Validation Framework & Success Metrics (Version 2)**
