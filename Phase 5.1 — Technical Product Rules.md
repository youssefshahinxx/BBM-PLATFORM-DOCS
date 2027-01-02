# Aura — Phase 5.1: Technical Product Rules — v2 (PP-Integrated, Virtual Items Policy Edition)

**Date:** December 19, 2026
**Document Status:** Locked Specification — Version 2
**Supersedes:** Phase 5.1 — Technical Product Rules v1 (September 23, 2026): 20,000 EGP cashback cap, referral allocation/match/subsidy, merchant-wide Active Merchant Month funding clock, Funded PP withdrawal, class-preserving gifts, 5% social platform fee / 2% withdrawal fee, and legacy reward/hold rules.
**Parent Document:** Phase 5 — Commercial & Product Rules v3
**Authoritative Economics:** Phase 3 — Business Model, Economics & Monetization (Unified Final), Virtual Items Policy Edition
**Related Documents:** Phase 1 — Product Strategy & Technical Definition; Phase 2.1 — Product Definition, Validation & Specification; Phase 4 — Validation Framework & Success Metrics; Phase 5.2 — Business CX Operations FAQ
**Next Phase:** Phase 6 — User Experience (UX) — Detailed Specification

---

# 1. Purpose

Phase 5.1 defines the **technical behavior of Aura's product rules**.

Phase 5 defines what the product and business rules are.

Phase 5.1 defines how those rules must behave technically so that the product remains:

* deterministic,
* secure,
* auditable,
* idempotent,
* state-consistent,
* resistant to abuse,
* measurable,
* and compatible with the financial model.

This document intentionally does **not** lock:

* database engine versions,
* infrastructure topology,
* cloud architecture,
* source-code structure,
* API implementation,
* deployment strategy,
* or exact framework versions.

Those decisions belong to:

* Phase 7 — Technology Stack
* Phase 7.1 — Technical Architecture
* Phase 7.2 — Technical Implementation Roadmap
* Phase 7.3 — Repository & Infrastructure Setup

**Rule family alignment (v2):** Phase 5 v3 defines 24 families, including `CWR` (Cashback, Promo Window & MUCM) and `PPR` (Platform Points & Payout Balance). Phase 5.1 implements them technically as `CWRT` (Cashback, Promo Window & Budget technical rules) and `PPT` (Platform Points, Gifting, Conversion, Payout & Purchased PP technical rules), alongside a rewritten `RWDT` family. Retired IDs are never reused.

---

# 2. Technical Rule Principles

## TPR-001 — Server Authority

Business-critical rules must be enforced by trusted backend logic.

Client applications may request actions but may not independently determine authoritative financial, reward, permission, risk, PP class, funding-source, or state outcomes.

---

## TPR-002 — Deterministic Results

The same valid input state must produce the same authoritative result.

Rules must not depend on client-local time, client-calculated monetary values, or non-versioned business logic. All monetary and PP arithmetic uses decimal arithmetic; floating point is prohibited. PP is stored as integer piasters (`BIGINT`).

---

## TPR-003 — Atomic State Changes

Related state changes must be committed atomically where consistency requires them.

Example:

```text
Transaction reaches COMPLETED
+
Promo Window evaluated / started (if first qualifying transaction)
+
Casback funding resolution (Aura / merchant / cover mode / disabled)
+
PP Ledger credit (correct class lot)
+
PP Redemption Reserve deposit or issuer mirror
+
Budget reservation commit
+
User Reward Ledger entry
+
Analytics reference
```

must not leave the system in an impossible partial state. If any backing or budget step fails, no PP is credited.

---

## TPR-004 — Idempotent External Events

External events may be received more than once. This includes payment provider webhooks, app-store purchase/refund notifications, licensed payout partner callbacks, and issuer notifications.

Processing the same event multiple times must not create duplicate financial or business effects. Every external event must carry a stable provider event ID and be deduplicated before any state change.

---

## TPR-005 — Immutable Financial Facts

Once a transaction, cashback credit, PP lot, gift escrow, donation conversion, Payout Balance lot, withdrawal, budget reservation, or merchant charge becomes authoritative, its historical record is immutable.

Corrections create new compensating events that reference the original event. Original entries, classes, and lots are never edited or deleted.

---

## TPR-006 — Rule Versioning

Any behavior that affects a historical calculation must be versioned:

* cashback formula and eligible-MNS (CEM) tier version,
* merchant cashback configuration version (enabled flag, MUCM rate, merchant budget cap),
* gift/donation conversion commission rate version,
* Purchased PP price schedule and store price-tier version,
* risk-ceiling limits version,
* scoring model version.

A later rule change must not silently recalculate historical transactions using the new rule. Each transaction or conversion snapshots the versions in force at initiation/completion.

---

## TPR-007 — Time Source

Server time is authoritative for:

* Promo Window start/end and month index,
* calendar-month budgets and risk ceilings (calendar boundary `Africa/Cairo`),
* gift 72-hour escrow and donation 7-day decline window,
* Payout Balance origin holds (T+14 / T+21 / T+30),
* Promo PP inactivity clock and 30-day expiry notice,
* deletion 30-day grace period,
* cooling periods and rate limits,
* subscriptions and campaigns,
* and scheduled jobs.

Client timestamps never extend, shorten, or reset any of these.

---

## TPR-008 — Auditability

Every material rule-enforced action must be attributable to:

* actor (user, merchant staff, system job, partner, or admin),
* timestamp,
* object,
* previous state,
* new state,
* and relevant rule/version.

Administrative actions capable of touching PP, Payout Balance, budgets, or merchant configuration require a logged reason and dual-control where value-affecting.

---

## TPR-009 — Ledger Authority and Backing

The **PP Ledger** is the sole authoritative store of PP balances, classes, lots, escrow, reserve backing, and expiry/forfeiture state. The **Payout Balance Ledger** is the sole authoritative store of converted EGP entitlements, origin lots, holds, withdrawal states, and partner mirror.

Both are append-only and double-entry where applicable. No PP or Payout Balance may be created without matching backing (reserve deposit, issuer mirror, or partner safeguarding mirror) in the same atomic unit of work.

---

## TPR-010 — Fail-Closed Financial Effects and Stage Gating

A financial or PP/Payout operation that cannot establish backing, eligibility, age/KYC clearance, or an active stage flag must **fail closed** and leave no partial ledger effect.

Stage-gated capabilities reject before any reservation or ledger write:

* Payout Balance withdrawal — **OFF at MVP; Stage 2 only**.
* Purchased PP — **OFF at MVP; Stage 2 only**.
* Virtual card POS — **OFF at MVP; Stage 2 only**.
* MVP Payout Balance accrual — permitted only if the legal-accrual gate is recorded as approved; otherwise gifting/conversion defers to Stage 2.

Rejection uses the canonical error codes in §15.3.

---

# 3. Identity Rules (`IDT`)

## IDT-001 — Canonical User Identity

**Statement:** Every consumer account has one canonical internal user identifier.

**Technical Requirement:** Authentication identity must resolve to exactly one internal user record.

**Enforcement:** Backend + Database.

---

## IDT-002 — Canonical Merchant Identity

**Statement:** Every merchant has one canonical merchant identifier independent of its individual locations.

**Technical Requirement:** Locations must reference the merchant rather than creating duplicate merchant identities.

---

## IDT-003 — Physical / Virtual Classification

**Statement:** Every merchant must have exactly one business type: `PHYSICAL` or `VIRTUAL`.

**Technical Requirement:** The classification is stored as a controlled enum.

**Violation:** Invalid value rejected.

---

## IDT-004 — Physical Location Requirement

**Statement:** A physical merchant must have at least one verified customer-facing location before publishing location-dependent activities.

---

## IDT-005 — Virtual Service Area

**Statement:** A virtual merchant may define a service area or operate without geographic restriction.

A virtual merchant must not be assigned a false physical map location.

---

## IDT-006 — Location Ownership

**Statement:** Every physical location belongs to exactly one merchant account.

Location reassignment requires an authorized ownership operation.

---

## IDT-007 — Staff Membership

**Statement:** Merchant staff are represented as memberships linking users to merchants.

The same user may have authorized memberships with multiple merchants.

---

## IDT-008 — Role Enforcement

**Statement:** Every merchant action is authorized against the user's current merchant role.

Roles:

```text
OWNER
MANAGER
STAFF
```

The client may display permissions but cannot grant permissions.

---

## IDT-009 — Account Status

Supported user and merchant states must be represented explicitly.

User account states:

```text
PENDING
ACTIVE
SUSPENDED
FROZEN
DELETION_GRACE
DEACTIVATED
TERMINATED
```

Merchant states:

```text
PENDING
ACTIVE
SUSPENDED
DEACTIVATED
```

Business logic must not infer account status from missing records. `DELETION_GRACE` begins at a valid voluntary deletion request and lasts 30 days; cancellation returns the account to its prior state. `FROZEN` blocks ledger-consuming and ledger-releasing actions (spend, gifting, conversion, withdrawal) while preserving read access and records.

---

## IDT-010 — Referrer Qualification — RETIRED

**Status:** RETIRED (Phase 5.1 v1). The monetary referral architecture is permanently removed (Phase 3 §6; Phase 5 `REF-030`/`REF-031`). No referrer qualification state exists.

Any invite/referral code retained is **non-financial acquisition attribution only**, stored in the analytics domain with no transaction link, no liability, and no reward. It cannot be read by financial or reward calculation paths.

---

## IDT-011 — Duplicate Account Detection

**Statement:** Risk systems may assign a duplicate-account risk state without automatically merging accounts solely from one signal.

Multiple signals may be combined for enforcement. Duplicate-account signals are used for Promo Window anti-reset and gift/donation ring detection (`CWRT-016`, `RSKT-021`–`RSKT-028`).

---

## IDT-012 — Identity Audit Trail

Changes to:

* merchant ownership,
* merchant type,
* seller classification (individual listed vs business),
* staff roles,
* account status (including freeze, grace period, termination),
* settlement identity,
* KYC/verification tier,

must create an audit record.

---

## IDT-013 — Age and KYC Eligibility

**Statement:** Age and identity requirements are server-enforced gates:

| Requirement | Rule |
|---|---|
| Age | 18+ (or local age of majority; **19+ in South Korea**) to buy PP (Stage 2), send gifts or donations, or receive/withdraw a Payout Balance |
| KYC — None | Withdrawal limit EGP 0 (no withdrawal) |
| KYC — Tier 1 | Standard KYC (national ID, liveness/selfie match, sanctions/PEP/adverse-media screening): withdrawal ≤ EGP 10,000 per calendar month |
| KYC — Tier 2 | Enhanced KYC (proof of address, source of funds/wealth, enhanced review): higher limits per partner and legal limits |
| Vendor/partner checks | Licensed payout partner or issuer may require additional verification |

**Technical Requirement:** Age/identity state is resolved from a dedicated compliance store, never from client claims or unverified profile fields. Non-compliance surfaces see only a derived status (e.g., `AGE_VERIFIED`, `KYC_TIER`). Verification data is restricted per `DAT-016` and retained per legal requirements (at least five years for AML records).

**Enforcement:** Backend + Compliance + Partner.

**Violation:** Gated action rejected with `ERR_AGE_NOT_VERIFIED`, `ERR_KYC_REQUIRED`, or `ERR_STAGE_NOT_LIVE`.

---

## IDT-014 — Verified Business Identity and Window Key

**Statement:** A Promo Window is keyed to a verified `(user_id, merchant_id)` pair.

* Verified merchant/business identity means business/tax registration, payout account, and verified owner are linked to the merchant record.
* Verified user identity means the canonical user account with verified account state.
* Merchant display names, devices, branches, legal-name variations, and new staff accounts are not identity keys.
* Seller classification is `INDIVIDUAL_LISTED` (no business registration) or `BUSINESS` (registered). Reclassification from `INDIVIDUAL_LISTED` to `BUSINESS` applies **prospectively only** from the effective timestamp; it never backdates a Promo Window across individual-listed transactions.

**Enforcement:** Backend + Registry.

---

## IDT-015 — Verified Follower Definition

**Statement:** A **verified follower** for chat-gift minimum tiers is a follower relationship where the follower: (a) has passed KYC Tier 1 or higher, (b) has account age ≥ 90 days at evaluation time, and (c) is not fraud-flagged.

Mechanically detected fake or purchased followers do not count. The verified follower count is computed server-side and snapshotted at gift initiation; tier changes apply prospectively only.

**Tiers:** < 1,000 free; 1,000–1,999 → PP 5; 2,000–3,999 → PP 10; 4,000–7,999 → PP 15; ≥ 8,000 → PP 20.

**Enforcement:** Backend + Risk.

---

## IDT-016 — Conversion and Withdrawal Identity Binding

**Statement:** A Payout Balance withdrawal destination (PayPal or Egyptian bank account) must be owned by and name-matched to the recipient's verified identity. Destination changes trigger a cooling period and may require step-up verification before any payout is submitted. Third-party destinations are rejected.

**Enforcement:** Backend + Compliance + Partner.

---

# 4. Activity Rules (`ACTT`)

## ACTT-001 — Activity Identity

Every activity has a globally unique activity identifier.

---

## ACTT-002 — Activity Ownership

Every activity belongs to exactly one merchant and, where applicable, one merchant location.

---

## ACTT-003 — Supported Activity Type

Activity type must come from the controlled activity-type registry.

Initial types:

```text
OFFER
EVENT
PRODUCT
SERVICE
BOOKING
OTHER
```

Unsupported types cannot be published.

---

## ACTT-004 — Activity Required Data

A publishable activity must contain the minimum fields required by its type.

At minimum:

* title,
* type,
* description where required,
* commercial information where required,
* availability,
* lifecycle information,
* seller classification (individual listed vs business) and category code for POF/cashback determination.

---

## ACTT-005 — Activity Versioning

Published activities are versioned.

A new materially different commercial version must not silently modify the historical version attached to an existing transaction.

---

## ACTT-006 — Immutable Transaction Snapshot

When an activity contributes to an order or transaction, its relevant commercial terms are copied into the transaction snapshot.

Historical transactions must not read current activity pricing. The snapshot includes category, seller classification, and effective POF rate in force at transaction time (`COMT-005`).

---

## ACTT-007 — Activity State Machine

Allowed states:

```text
DRAFT
→ PUBLISHED
→ ACTIVE
→ EXPIRED
```

Suspension:

```text
PUBLISHED / ACTIVE
→ SUSPENDED
```

Invalid transitions are rejected server-side.

---

## ACTT-008 — Automatic Expiry

The backend must automatically transition an activity to `EXPIRED` when its expiry condition is reached.

Client inactivity must not prevent expiry.

---

## ACTT-009 — Claim Counter Atomicity

Where an activity has a claim limit, claim count updates must be atomic.

The system must not allow:

```text
Available claims = 0
```

while another transaction successfully creates a claim beyond the defined limit.

---

## ACTT-010 — Eligibility Evaluation

Eligibility is evaluated against authoritative transaction/user state.

Client-submitted eligibility claims are not trusted.

---

## ACTT-011 — Activity Editing

Changes to published activities must create a new version where the change could affect:

* price,
* discount,
* eligibility,
* availability,
* expiry,
* or transaction terms.

---

## ACTT-012 — Activity Archiving

Activities are archived rather than physically deleted.

Historical analytics and transaction references must remain valid.

---

## ACTT-013 — Activity Moderation State

Moderation status is stored separately from lifecycle status.

Example:

```text
PUBLISHED
+
MODERATION_PENDING
```

rather than overloading one state field.

---

## ACTT-014 — Geo-Location

Physical activities inherit the verified merchant location unless the activity type explicitly supports another valid location model.

Virtual activities may have:

* service area,
* no location,
* or a location-specific service rule.

---

## ACTT-015 — Activity Freshness

The system records:

* creation time,
* publication time,
* last meaningful update,
* last engagement.

These values are available to discovery and analytics systems.

---

# 5. Commerce Rules (`COMT`)

## COMT-001 — Gross Price Authority

The gross item price used for a transaction must come from an authoritative catalog/activity version.

---

## COMT-002 — Merchant Discount

Merchant discount must be explicitly represented.

```text
MNS = Gross Sale − Merchant Discount
```

Delivery fees, rider tips, and Aura service fees are never included in Gross Sale or MNS.

---

## COMT-003 — MNS Authority

MNS is calculated server-side.

The client may display a calculated estimate but cannot submit an authoritative MNS. The threshold flag `mns_ge_150 = (MNS ≥ EGP 150)` is computed server-side from authoritative MNS.

---

## COMT-004 — Payment Amount

The payment amount shown for authorization must correspond to the current order snapshot.

A client cannot alter the payable amount after authorization.

---

## COMT-005 — Order Snapshot

At checkout confirmation, the system creates a commercial snapshot containing:

* items,
* quantities,
* prices,
* discounts,
* MNS,
* item category code,
* seller classification at transaction time (`BUSINESS` or `INDIVIDUAL_LISTED`),
* `effective_pof_rate = category_rate × seller_multiplier`,
* applicable fees and taxes (including VAT on POF),
* payment method,
* tender split: `pp_funded_amount`, `card_funded_amount`,
* PP lots reserved (lot IDs, classes, amounts in piasters),
* delivery fee and tip breakdown where applicable (never in MNS),
* applicable activity version,
* Promo Window snapshot reference or `null` (`CWRT-006`),
* merchant cashback configuration version and rule version,
* relevant consent/disclosure record IDs (Virtual Items, expiry/forfeiture, age, gift/donation conversion preview where applicable).

---

## COMT-006 — Payment State Authority

Payment state is controlled by the verified payment-provider event.

The frontend cannot change:

```text
PAYMENT_PENDING
→ PAID
```

---

## COMT-007 — Payment Idempotency

Each payment-provider event, app-store purchase event, and store refund notification must be uniquely identifiable.

A duplicate event must produce no additional transaction, PP credit, or reversal.

---

## COMT-008 — Order State Machine

```text
CREATED
→ PAYMENT_PENDING
→ PAID
→ COMPLETED
→ SETTLED
```

Alternative terminal or exceptional states include:

```text
CANCELLED
FAILED
REFUNDED
PARTIALLY_REFUNDED
CHARGEBACK
ADJUSTED
```

---

## COMT-009 — Transaction State Machine

```text
PENDING
→ PAID
→ COMPLETED
→ SETTLED
```

Invalid state transitions are rejected. Reversals (`REFUNDED`, `PARTIALLY_REFUNDED`, `CHARGEBACK`, `FRAUD_REVERSED`) are recorded as separate state transitions or compensating events, never by rewriting history.

---

## COMT-010 — Completion Authority

A transaction becomes `COMPLETED` only when the configured fulfillment condition is satisfied.

The exact condition depends on:

* purchase,
* booking,
* reservation,
* claim/redemption flow.

`PAID` is not `COMPLETED`. Cashback is credited and a Promo Window start is evaluated only on reaching `COMPLETED` and only where all eligibility conditions pass (`RWDT-002`, `CWRT-002`).

---

## COMT-011 — Redemption Uniqueness

A redeemable order may be successfully redeemed only once unless the order explicitly supports multiple redemptions.

---

## COMT-012 — Redemption Audit

Every redemption records:

* order,
* merchant,
* operator/user,
* method,
* timestamp,
* result.

---

## COMT-013 — Refund Atomicity

A refund request must generate one authoritative refund event. Repeated refund requests for the same refundable amount must not produce duplicate refunds.

For transactions that generated cashback, the refund handler must, in the same atomic workflow, reverse POF-proportional cashback against the exact original PP class and lot(s) (`RWDT-015`, `PPT-011`) and, where the refund concerns an app-store or web Purchased PP order (Stage 2), follow `PPT-020`.

---

## COMT-014 — Partial Refund Allocation

Partial refunds proportionally adjust the affected transaction components according to the Phase 3 calculation model:

* POF and VAT on POF reverse proportionally to the refunded item value;
* cashback reverses proportionally against the original PP lots and classes (task-order: most recent or original-lot-first per the versioned reversal algorithm; the algorithm is deterministic and versioned);
* delivery fee refunds are excluded from MNS/POF recalculation and reverse the 11% Aura delivery revenue; tip refunds reverse the rider tip entry (`COMT-021`);
* converted portions cascade to the recipient's Payout Balance (`PPT-011`).

---

## COMT-015 — Chargeback Processing

Chargeback events create a separate financial adjustment rather than mutating the original payment record.

On chargeback:

1. Reverse the transaction's POF/VAT/cashback via compensating entries; if the PP class balance is insufficient (spent or converted), record a negative balance in that class (`RWDT-010`, `PPT-032`).
2. If the PP was converted, reverse the recipient's Payout Balance credit and the related conversion commission; if already withdrawn or insufficient, record a negative Payout Balance/receivable (`PPT-011`).
3. Where risk policy requires, freeze affected PP and Payout Balance lots (`RSKT-015`, `RSKT-016`) and flag the account for review; a chargeback on Purchased PP may create a negative `PURCHASED_PP` balance and may lead to recovery and ban.
4. Refund/chargeback of the first qualifying transaction does not reset, extend, or void the pair's Promo Window dates; only proven fraud may void a window (`CWRT-004`, `CWRT-016`).

---

## COMT-016 — Gateway Cost Reconciliation

Gateway costs are recorded from provider data and reconciled separately from Aura revenue. Gateway fees are pass-through at cost and excluded from PTC and guardrails.

---

## COMT-017 — Price Historical Integrity

An existing order always uses the commercial terms captured when the order was created.

---

## COMT-018 — Transaction Testing Isolation

Internal/test transactions must be explicitly marked and must not enter normal GMV, cashback, PP credit, budget consumption, Promo Window start, or revenue metrics.

---

## COMT-019 — PP Tender Split and Atomic Debit

**Statement:** A purchase may be paid wholly or partly in PP at any PP-accepting seller.

At checkout the server:

1. Resolves the PP redemption amount requested (`pp_funded_amount`) against the amount payable in PP and the available PP lots in spending order (`PPT-003`).
2. Computes `card_funded_amount = purchase_amount_paid − pp_funded_amount` (fees/taxes outside item value are separate; the cashback-eligible split uses the item value paid by card vs PP).
3. Atomically reserves/debits the PP lots and authorizes the card amount; neither side may commit without the other, or the operation remains pending and recoverable.
4. Computes POF on the full MNS. Cashback, if otherwise eligible, is computed on the card-funded share only (`CFEM = CEM × card_funded_amount / MNS`); a fully PP-funded purchase has CFEM = 0.

PP cannot be used to fund a purchase from yourself, cannot be tendered as cash-out, and cannot be converted to money directly.

**Enforcement:** Backend + PP Ledger + Payment provider.

**Violation:** Duplicate spend, overspend, or cashback on PP-funded portion rejected/reversed.

---

## COMT-020 — Virtual Card POS Payments (Stage 2, CBE-Licensed Issuer)

**Statement:** The Aura virtual card is a semi-open prepaid card, **POS/online purchase only**, with **no cash withdrawal** (ATM/quasi-cash/P2P capabilities blocked) and **no link to PP direct withdrawal**. At authorization/clearing:

| Merchant state at transaction time | POF | Cashback |
|---|---|---|
| Signed, active **business** merchant | Category rate × 1.00 (normal) | Applies under normal rules, incl. pair Promo Window/funding snapshot |
| Signed, active **individual-listed** item | Category rate × 0.70 | EGP 0 (no window, no MUCM) |
| Non-signed merchant | EGP 0 | EGP 0 |

Card-issuer fees are pass-through at provider cost, excluded from PTC and guardrails, and never Aura revenue. Issuer authorization/clearing webhooks are idempotent (`TPR-004`). The card token is restricted to purchase transactions and cannot be used at ATM or quasi-cash terminals.

This feature is **OFF at MVP** and gated behind Stage 2 (`PPT-029`).

---

## COMT-021 — Delivery Fee and Tip Ledger Split

**Statement:** Delivery fees never enter MNS and POF never applies to delivery fees.

* `Delivery_Platform_Revenue = Delivery_Fee × 11%`, recognized only on completed deliveries.
* `Rider_Earnings = Delivery_Fee × 89% + 100% of tips`.
* Tips are 100% pass-through, never Aura revenue, and refundable to the customer until rider completion; a tip refund reverses the rider tip entry only.
* A delivery-fee refund reverses the corresponding 11% Aura revenue entry (and rider amount per cancellation policy).
* Delivery fee and tip are snapshotted separately at checkout.

**Enforcement:** Backend + Ledger.

---

# 6. Reward Rules (`RWDT`) — Cashback and PP Credits

## RWDT-001 — Reward Engine Authority

Cashback amounts are calculated only by the backend reward engine. Clients may display estimates and remaining capacity but never determine eligibility, tier, or amount.

---

## RWDT-002 — Cashback Eligibility

A transaction qualifies for cashback only when **all** hold server-side:

```text
MNS ≥ EGP 150
AND order/transaction reaches COMPLETED
AND merchant is an active, verified BUSINESS merchant at transaction time
AND item is not individually listed
AND transaction is not fraud-flagged
AND card_funded_amount > 0
```

A later refund or chargeback does not retroactively make an ineligible transaction eligible. Refund/chargeback of a completed eligible transaction reverses the cashback proportionally (`RWDT-015`).

**Violation:** Cashback on individual-listed items, PP-funded portions, or non-completed orders rejected/reversed.

---

## RWDT-003 — Eligible MNS Cap (CEM) — Tiered

```text
if MNS ≥ EGP 10,000,000:  CEM = EGP 10,000,000
else if MNS ≥ EGP 1,000,000: CEM = min(MNS, EGP 1,000,000)
else:                      CEM = min(MNS, EGP 100,000)
```

These tiers are versioned. Client-side display must not substitute a different cap.

---

## RWDT-004 — Cashback Formula

```text
CFEM      = CEM × (card_funded_amount ÷ MNS)
UCB_Gross = CFEM × effective_pof_rate × 45%
MUCM      = UCB_Gross × merchant_match_rate          (0%, 50%, 75%, 100%; default 0%)
UCB_Final = Base_Credited + MUCM_Credited             (after risk-ceiling truncation, RWDT-017)
```

Where:

```text
effective_pof_rate = category_rate × seller_multiplier
seller_multiplier  = 1.00 (business) | 0.70 (individually listed)
```

For individually listed items and PP-funded portions: `CFEM` contribution is zero and `UCB_Gross = MUCM = UCB_Final = EGP 0` (for individually listed items, `CFEM` is never used to generate cashback).

All intermediate values use decimal arithmetic and deterministic rounding at the posting boundary to piasters; rounding never creates value beyond the formula. Floating point is prohibited.

---

## RWDT-005 — Monthly Cashback Cap (EGP 20,000) — RETIRED

**Status:** RETIRED. The user-facing EGP 20,000 monthly cashback cap is permanently removed. No client, API, or configuration may enforce or display a 20K user cap.

Replaced by:

* tiered CEM transaction caps (`RWDT-003`),
* anti-fraud per-user risk ceiling of **EGP 250,000 per calendar month** and **EGP 1,000,000 per calendar year** of total cashback accrual (`CWRT-013`),
* merchant-level optional monthly cashback budget cap (`CWRT-014`).

Truncation of excess above the risk ceiling is **not** forfeiture: excess is not generated and never removes already-credited PP (`CWRT-018`).

---

## RWDT-006 — PP Credit State Machine

A cashback credit is first recorded as `PENDING` within the transaction workflow and commits as a PP lot in state:

```text
PENDING
→ CREDITED (available to spend)
→ RESERVED (spend/escrow in flight)
   → SPENT / ESCROWED / CONVERTED
→ REVERSED (clawback)
→ EXPIRED (PROMO_PP only, inactivity)
→ FORFEITED (closure/ban/termination)
```

Available-balance projection is derived from ledger lots. Full rules for lot state and backing are in `RWDT-019`–`RWDT-022` and `PPT-001`–`PPT-005`.

---

## RWDT-007 — Cashback Timing

Cashback becomes available only when the underlying transaction reaches `COMPLETED` and passes synchronous eligibility and risk checks. `PENDING` or `PAID` orders do not produce spendable PP.

If a transaction is `COMPLETED` while a risk hold is active, the credit remains pending/unavailable until cleared, reversed, or expired per policy (`RSKT-015`, `RSKT-016`).

---

## RWDT-008 — Reward Transaction Link

Every cashback credit references:

* the transaction/order ID,
* funding source (Aura Promo base / merchant-funded base / merchant-funded MUCM / cover-mode merchant base),
* PP class lot,
* Promo Window snapshot (if inside a window),
* merchant cashback configuration version,
* formula/rule version,
* budget reservation ID (for Aura-funded Promo base) or merchant charge ID (for merchant-funded amounts),
* reserve deposit reference.

---

## RWDT-009 — Cashback Spend Atomicity

Cashback spending must atomically reserve/debit the available PP lots in the class spending order (`PPT-003`).

Concurrent checkouts must not spend the same balance twice. Partial PP tenders are allowed; the card covers the remainder.

---

## RWDT-010 — Negative Balance

Where a valid clawback exceeds the available balance in the original PP class (because the PP was spent or converted), the PP Ledger records a **negative balance in that class** as an explicit negative lot/offset record.

* The negative balance is offset against future eligible cashback accrual in the same class in the order defined by the ledger algorithm (versioned), and against conversion proceeds where applicable.
* It never blocks legitimate customer support review; it may trigger recovery per partner/issuer rules.
* Negative balances are excluded from spendable balance display except a clear negative-status message where policy allows.
* Negative balance records are append-only and auditable; no manual deletion.

---

## RWDT-011 — Referral Allocation (RC) — RETIRED

**Status:** RETIRED. No referral commission is calculated or deducted from any cashback pool. This ID is never reused.

---

## RWDT-012 — Purchaser Cashback After Referral — RETIRED

**Status:** RETIRED. The purchaser receives the full calculated cashback; no referral deduction exists.

---

## RWDT-013 — Merchant Match on Referral Commission (MRM) — RETIRED

**Status:** RETIRED. Replaced by **MUCM** (`RWDT-004`, `CWRT-012`): merchant-funded match of 0% (default), 50%, 75%, or 100% of `UCB_Gross`.

---

## RWDT-014 — Platform Subsidy — RETIRED

**Status:** RETIRED. No platform referral/match subsidy exists. Aura-funded incentives are limited to Promo base within each pair's Promo Window, bounded by Guardrails B and D and the per-merchant Aura budget (`CWRT-008`, `CWRT-009`, `CWRT-017`).

---

## RWDT-015 — Reward Reversal (Clawback)

A refunded, charged-back, or fraud-reversed transaction must generate compensating reward entries. Original reward entries remain immutable.

Rules:

1. Reverse the exact original PP class and lot(s). When reversal applies to a converted gift/donation, cascade to the recipient's Payout Balance and commission (`PPT-011`).
2. Partial reversals reverse proportionally to the refunded item value.
3. If the original class lot is insufficient, record a negative balance in that class (`RWDT-010`).
4. Referral-era reversal rules are removed.
5. Clawback entries are idempotent per refund/chargeback event and reference the original credit.

---

## RWDT-016 — Reward Rule Version

Each reward transaction stores the formula, CEM-tier, eligibility, commission (for conversions), and configuration versions used for its calculation.

---

## RWDT-017 — Risk-Ceiling Enforcement (Anti-Fraud Truncation)

Per-user cumulative total cashback accrual is bounded by:

```text
EGP 250,000 per calendar month
AND EGP 1,000,000 per calendar year
```

When remaining headroom is less than `UCB_Gross + MUCM`, the engine truncates deterministically:

```text
Base_Credited = min(UCB_Gross, remaining_headroom)
MUCM_Credited = max(0, min(MUCM, remaining_headroom − Base_Credited))
```

Excess is **not generated**, not owed, not carried forward, and is not a forfeiture of already-credited PP. Client applications may display remaining headroom/limit-reached state but may not determine eligibility or allowance authoritatively. No referral deduction is applied.

---

## RWDT-018 — Risk-Ceiling Headroom Restoration

A full reversal of a transaction within the **same calendar month** (Africa/Cairo) restores that month's headroom. A reversal in a later calendar month does not restore a closed month's headroom; it only creates the class-level compensating reversal.

**Enforcement:** Backend.

---

## RWDT-019 — PP Lot and Class Immutability

Every PP credit creates a lot with:

```text
lot_id
user_id
class ∈ {PROMO_PP, FUNDED_PP, PURCHASED_PP}
principal_amount_piasters
remaining_amount_piasters (derived by ledger entries)
funding_source
origin_transaction_id / origin_order_id
backing_reference (reserve deposit or issuer mirror)
created_at
inactivity_anchor_at (for PROMO_PP)
state
```

A lot's class never changes to another PP class through spend, gift, donation, correction, or reversal. A declined gift/donation return restores the exact original lots (same class, original amount). Reversals restore/debit the same class. `PURCHASED_PP` is created only by a completed Purchased PP purchase (Stage 2).

---

## RWDT-020 — PP Arithmetic and Display Integrity

PP is stored in integer piasters as `BIGINT`. 1 PP = EGP 1 for internal pricing/display/accounting only. Foreign-currency display is indicative at the daily reference rate and never a guaranteed conversion. Deterministic rounding applies at posting boundaries only. Client-calculated PP amounts are never authoritative.

---

## RWDT-021 — PP Ledger Posting and Backing

All PP mutations are append-only PP Ledger entries referencing an idempotency key. Credit posting must atomically include or verify the matching backing:

* `PROMO_PP` / `FUNDED_PP`: `PP_RESERVE_DEPOSIT` from Aura or the merchant to the PP Redemption Reserve;
* `PURCHASED_PP`: `PP_ISSUER_MIRROR_DEPOSIT` from the licensed issuer/prepaid partner or store/PSP settlement (Stage 2).

No backing, no issuance. Ledger entries are double-entry balanced where applicable; reconciliation compares ledger balances to reserve/issuer/partner records 1:1.

**Violation:** Credit without backing is rejected with `ERR_PP_BACKING_MISSING` and alerted.

---

## RWDT-022 — Promo PP Inactivity Expiry Job

**Statement:** `PROMO_PP` expires after **24 consecutive months of account inactivity**, applied lot-by-lot to all Promo PP held at expiry. `FUNDED_PP` and `PURCHASED_PP` have no time-based expiry while the account is open and in good standing.

**Inactivity definition:** No successful sign-in AND no successful account activity (PP spend, gift/donation send, or completed transaction) for 24 consecutive months.

**Technical behavior:**

1. Eligible activity resets the inactivity anchor for the user before the deadline; a scheduled job computes inactivity from authoritative events.
2. At least **30 days before** scheduled expiry, the system sends notice (in-app and email/SMS where available) stating the affected Promo PP amount and expiry date (`PPR-014`, `TRA-012`/`NTF-014`).
3. On expiry, an idempotent job posts `PP_PROMO_EXPIRY` entries against the Promo lots and reduces the PP liability. The effect is a liability reduction, **never revenue**, never a refund or cash payout, and never recorded as revenue (`FIN-026`).
4. No expiry entry may post without a recorded notice attempt and legal review flag where required; non-Promo lots are never touched.
5. Expiry is blocked/suspended for accounts under legal hold, dispute, freeze, or mandatory-law restriction where expiry would be unlawful.

**Enforcement:** Backend + Scheduled job + Notification + Finance.

---

# 7. Cashback, Promo Window and Budget Technical Rules (`CWRT`)

## CWRT-001 — Promo Window Record and Key

**Statement:** Every verified `(user_id, merchant_id)` pair at a verified business merchant has at most one Promo Window record with a unique pair key. Users and merchants do not see a raw pair record; customer surfaces show the disclosed three-calendar-month policy and merchant dashboard shows aggregated window counts.

```text
promo_window_id
user_id
merchant_id
promo_start_at
promo_end_at
status ∈ {NOT_STARTED, ACTIVE, ENDED, VOIDED_FRAUD}
start_transaction_id
created_at, updated_at (status/audit only)
```

**Enforcement:** Backend + Unique pair constraint.

**Violation:** Second window for the same verified pair rejected (`ERR_WINDOW_ALREADY_EXISTS`).

---

## CWRT-002 — Start Trigger and Idempotency

**Statement:** A pair's window starts at the timestamp of its first qualifying completed transaction:

```text
MNS ≥ EGP 150
AND transaction reaches COMPLETED
AND merchant is an active, verified BUSINESS merchant at transaction time
AND transaction is not fraud-flagged
```

* A transaction refunded before completion never starts a window.
* A later refund or chargeback of the first qualifying transaction does **not** change `promo_start_at`/`promo_end_at`.
* A fraud-proven transaction does not start a valid window; later-confirmed fraud may void the window (`VOIDED_FRAUD`) for affected benefit and claw back Promo PP.
* Concurrent qualifying completions for one pair must resolve to exactly one window (atomic upsert on pair key; idempotent event handling).

**Enforcement:** Backend (transaction completion workflow).

**Violation:** Missing or duplicate window start flagged; incorrect start rejected/recomputed only through compensating correction referencing the original event.

---

## CWRT-003 — Duration and Month Index

```text
promo_end_at = promo_start_at + 3 calendar months   (end-of-month clamp where applicable)
promo_month_index = 1, 2, or 3 while timestamp < promo_end_at; 4+ at/after promo_end_at
```

* Calendar-month addition uses the `Africa/Cairo` calendar and clamps to the last valid day of the target month (e.g., Jan 31 → Apr 30; Nov 30 → Feb 28/29).
* The window is calendar-time and does **not** pause, stretch, restart, or extend for any reason, including Aura budget pauses, merchant suspension/reactivation, inactivity, or configuration changes.
* `promo_month_index` is derived at evaluation time and snapshotted on each transaction; it is not stored as mutable state.

**Enforcement:** Backend.

---

## CWRT-004 — Window Immutability

`promo_start_at` and `promo_end_at` are immutable after creation. The only permitted status changes are:

```text
NOT_STARTED → ACTIVE → ENDED
ACTIVE → VOIDED_FRAUD   (fraud-proven only, Risk/Compliance authorized)
```

All changes append audit records; no update may alter dates. Fraud void must record evidence reference and authorized actor.

**Violation:** Date mutation or unauthorized void rejected (`ERR_WINDOW_IMMUTABLE`).

---

## CWRT-005 — Per-Pair Independence

Each pair has its own clock. A user may be inside a Promo Window at merchant A while after the window at merchant B on the same day. Evaluations are always pair-scoped (`user_id`, `merchant_id`).

---

## CWRT-006 — Transaction-Time Window Snapshot

Every transaction snapshots at transaction time:

```text
promo_window_id (or null)
promo_start_at / promo_end_at (or null)
promo_month_index (or null)
window_status_at_txn
merchant_cashback_enabled (bool)
merchant_match_rate (0/50/75/100)
cover_mode_enabled (bool)
aura_budget_status: AVAILABLE | MERCHANT_CAP_EXHAUSTED | GUARDRAIL_D_EXHAUSTED
merchant_monthly_budget_cap_status (if configured)
config_version
rule_version
```

Historical transactions and reports read the snapshot, never current configuration or current window state.

---

## CWRT-007 — Funding Resolution Matrix

**Statement:** At cashback credit time, the engine resolves the funding source from the pair-scoped window state and merchant configuration:

```text
IF item is individually listed OR card_funded_amount = 0:
    UCB_Final = 0

ELSE IF inside pair window (timestamp < promo_end_at, status ACTIVE, not VOIDED_FRAUD):
    IF Aura budget available for merchant and Guardrail D:
        Aura_Funded = Base_Credited                    → PROMO_PP
        Merchant_Funded = MUCM_Credited                → FUNDED_PP (if MUCM > 0)
    ELSE (Aura budget paused):
        IF cover_mode_enabled (merchant):
            Aura_Funded = 0
            Merchant_Funded = Base_Credited + MUCM_Credited   → FUNDED_PP
        ELSE:
            Aura_Funded = 0
            Merchant_Funded = MUCM_Credited            → FUNDED_PP (previously opted-in MUCM continues)
            Base not generated

ELSE (after window, timestamp ≥ promo_end_at):
    IF merchant_cashback_enabled:
        Aura_Funded = 0
        Merchant_Funded = Base_Credited + MUCM_Credited    → FUNDED_PP
    ELSE:
        UCB_Final = 0   (cashback disabled by default)
```

The formula itself is unchanged across funding sources; only the funding source and PP class differ. Coverage after window or during a pause requires the merchant's explicit current configuration.

**Enforcement:** Backend + PP Ledger.

**Violation:** Misattributed funding source/class rejected or corrected via compensating entry.

---

## CWRT-008 — Per-Merchant Aura Budget

**Statement:** Aura-funded Promo base is capped at **EGP 50,000 per calendar month per merchant** across all that merchant's customer Promo Windows (`Africa/Cairo` calendar month).

**Atomicity:** Before crediting Aura-funded base, the engine atomically reserves the amount against the merchant's monthly Aura budget bucket. Concurrent transactions must never exceed the cap.

When the bucket has insufficient remaining capacity mid-transaction:

* If the requested Aura amount exceeds remaining capacity, the transaction follows the **budget pause** path (`CWRT-010`) — it does not partially credit from the merchant unless cover mode applies.
* Reservation and PP credit commit atomically, or both roll back.

**Reporting:** Budget usage is exposed read-only to the merchant dashboard (used/remaining/limit) and Finance.

---

## CWRT-009 — Guardrail D (Aggregate Aura Budget)

**Statement:** Aggregate Aura-funded Promo base across all merchants must not exceed **EGP 3,000,000 per calendar month** (hard ceiling unless amended by Phase 3).

The engine checks Guardrail D before committing Aura-funded base. When aggregate headroom would be exceeded, Aura-funded Promo base pauses for affected transactions platform-wide for the remainder of the calendar month. Merchant-funded cashback and already opted-in MUCM are excluded from Guardrail D and continue.

The stricter of Guardrails A, B, and D applies; the per-merchant Aura budget is subordinate to Guardrail D.

---

## CWRT-010 — Budget Pause and Resume

**Statement:** When a per-merchant Aura budget or Guardrail D is exhausted:

1. Aura-funded base is EGP 0 for affected transactions for the remainder of that calendar month.
2. `aura_budget_status` is snapshotted on affected transactions; windows do not pause, extend, or reset.
3. If cover mode is enabled by the merchant (inside the window), base + MUCM are funded by the merchant as `FUNDED_PP` (`CWRT-011`); if cover mode is off, only already opted-in MUCM continues as `FUNDED_PP`.
4. On the first transaction of the next calendar month, Aura funding resumes if the pair is still inside its original `promo_end_at`; if the pair is past `promo_end_at`, post-window rules apply.

**Enforcement:** Backend.

**Violation:** Aura credit during exhaustion rejected; window extension impossible.

---

## CWRT-011 — Cover Mode

**Statement:** Cover mode is an optional merchant setting that applies **only during an Aura budget pause inside a pair's Promo Window**. When enabled, merchant funds `Base_Credited + MUCM_Credited` as `FUNDED_PP` while Aura funds EGP 0. Cover mode is never charged outside a pause or after the window; it does not extend the window.

Cover mode changes are versioned configuration with effective timestamps and are snapshotted per transaction. Merchant statement lines itemize cover-mode base separately.

---

## CWRT-012 — MUCM Configuration and Snapshot

**Statement:** MUCM is optional, merchant-funded, always `FUNDED_PP`, and available to business merchants inside and after a pair's window, including cover mode. Permitted `merchant_match_rate` values: **0% (default/disabled), 50%, 75%, 100%** of `UCB_Gross`.

Configuration changes (enable flag, MUCM rate, optional monthly cashback budget cap, time-boxed campaign) are versioned with effective timestamps and apply prospectively only. Every transaction snapshots the configuration in force at transaction time. Any time-boxed MUCM campaign uses server-side start/end timestamps.

**Violation:** Invalid match rate or retroactive change rejected (`ERR_CONFIG_INVALID`).

---

## CWRT-013 — Anti-Fraud Risk Ceiling

**Statement:** Total cashback accrual per user is truncated against **EGP 250,000 per calendar month** and **EGP 1,000,000 per calendar year** (`RWDT-017`). Headroom is tracked server-side; full same-month reversal restores monthly headroom (`RWDT-018`).

**Enforcement:** Backend.

**Violation:** Credit beyond ceiling truncated (excess not generated), never clawed back from existing PP.

---

## CWRT-014 — Optional Merchant Monthly Cashback Budget Cap

**Statement:** A merchant may set an optional monthly cashback budget cap (EGP, calendar month). When reached:

* Further cashback generation for that merchant pauses for the remainder of that calendar month; customer-facing surfaces show no cashback offer for that merchant.
* Generation resumes next month or when the merchant raises the cap.
* Already-completed transactions and credited PP are unaffected.

**Atomicity:** Cap check and reservation occur in the same transaction as funding resolution.

---

## CWRT-015 — Merchant Charge and Reserve Deposit Atomicity

**Statement:** The merchant is charged at generation for every PP it funds:

* MUCM in any period,
* base UCB + MUCM after the pair's window when cashback is enabled,
* base UCB + MUCM in cover mode during an Aura budget pause.

Each merchant-funded credit atomically creates:

1. a merchant-funded cashback liability/charge in the Merchant Ledger,
2. a matching `PP_RESERVE_DEPOSIT` (merchant-funded) into the PP Redemption Reserve,
3. the `FUNDED_PP` lot in the PP Ledger.

Merchant is not charged for Aura-funded Promo base, PP-funded sale portions, individually listed items, or gift/donation conversion. If the merchant's settlement balance is insufficient, the shortfall becomes a negative merchant balance carried against future settlements (`RSKT-016`). Merchant statements must itemize POF, VAT, gateway fee, merchant-funded cashback (post-window base / cover base / MUCM), and PP reserve deposits.

---

## CWRT-016 — Transition Visibility and Pre-Enable Prompt Data

**Statement:** The merchant dashboard API must provide, scoped to the authenticated merchant:

* count of distinct customers currently inside Promo Windows at the merchant,
* count rolling off in the next 30 days,
* Aura budget used/remaining/limit for the current calendar month,
* current cashback-enabled flag, MUCM rate, effective timestamps, and optional monthly budget cap,
* projected merchant cost at the merchant's category mix and MUCM setting, including worked EGP example and total customer cashback % of MNS at 100% MUCM reference (C1/C2 7.65%, C3 7.20%, C11 2.25% before CEM/card-share effects),
* statement lines for merchant-funded cashback and reserve deposits.

The system triggers a pre-enable prompt no later than 30 days before the earliest customer window end, with projected cost. Customer-level identity is not exposed; privacy rules (PDPL) govern any aggregated output.

---

## CWRT-017 — Guardrail A and B Evaluation

**Statement:** For each eligible transaction:

```text
PTC       = POF − Aura_Funded_UCB
PTC_Final = PTC − Other_Platform_Funded_Incentives
Guardrail A: PTC_Final ≥ category_floor_rate × MNS   (floor scales ×0.70 for individual items)
Guardrail B: Aura_Funded_UCB ≤ 50% of POF
Guardrail C: merchant total cost disclosed as % of MNS before activation/settlement
```

If Aura-funded Promo base cannot be granted without violating Guardrail A or B, it is reduced or not generated (audited); merchant-funded cashback is excluded from Guardrail B. Aura-funded incentives are never granted in breach of a guardrail.

---

## CWRT-018 — No Cap or Program-Limit Forfeiture

**Statement:** A risk-ceiling truncation, CEM cap, Guardrail D exhaustion, or budget pause means excess cashback is **not generated**; it never erases, reduces, or forfeits already-credited PP. The only PP removal events are documented clawback (refund/chargeback/fraud), Promo PP inactivity expiry, and closure/ban/termination forfeiture, each with legally reviewed rules (`RWDT-015`, `RWDT-022`, `PPT-022`–`PPT-024`).

**Enforcement:** Backend.

**Violation:** Any cap- or budget-driven debit of existing PP rejected (`ERR_CAP_FORFEITURE_PROHIBITED`).

---

## CWRT-019 — Statement and Reporting Data

**Statement:** Merchant statements and Finance reporting derive from the ledgers and snapshots and include: MNS, POF, VAT on POF, gateway pass-through, Aura-funded Promo base (shown as Aura-funded, never a merchant deduction), merchant-funded cashback charges (base/MUCM/cover), PP reserve deposit lines, refunds, chargebacks, and settlement. Reports are reproducible from immutable records.

---

# 8. Platform Points, Gifting, Conversion, Payout & Purchased PP Technical Rules (`PPT`)

## PPT-001 — PP Nature and No Direct Withdrawal

**Statement:** PP is a virtual item — a limited, revocable license to use a digital item inside Aura; it is not currency, e-money, a security, property, or a claim on an external cash balance. No PP class is directly withdrawable or redeemable for cash.

**Technical Requirement:** No API, admin action, or migration may expose a "withdraw PP" operation. The only route from PP to withdrawable value is a finalized gift or donation conversion into the recipient's separate Payout Balance (EGP) (`PPT-008`, `PPT-009`). Direct transfer of PP between users is limited to the designated gifting flow; free-form P2P PP transfer endpoints do not exist.

**Violation:** Request rejected (`ERR_PP_NOT_WITHDRAWABLE`).

---

## PPT-002 — PP Classes and Display

**Statement:** Internal classes are `PROMO_PP` (Aura-funded), `FUNDED_PP` (merchant-funded), and `PURCHASED_PP` (user-bought; Stage 2, licensing-gated). These are not separate user wallets; the user sees one spendable PP balance derived from all classes. The class is used internally for expiry, reversal, and refund handling only.

APIs returning user PP balance return the aggregate spendable amount plus, where authorized, a class-agnostic breakdown flag; internal/admin APIs return lot-level class data only to authorized roles.

---

## PPT-003 — Spending Order and Concurrent Atomic Reservation

**Statement:** PP spend consumes **Promo PP first, then Funded PP, then Purchased PP**. The rule is applied server-side and is not surfaced as separate class spending in customer UI.

**Atomicity:** Spend/escrow reservation locks/deducts lot quantities in spending order in a single serializable transaction (or optimistic version check with retry). Concurrent requests must not double-spend or violate spend order. Partial PP + card tenders reserve the PP portion only; the card portion is authorized separately with compensating rollback on failure.

Example: user with 100 Promo, 50 Funded, 20 Purchased pays 120 PP → consumes 100 Promo + 20 Funded, leaving 30 Funded + 20 Purchased.

Negative class balances (`RWDT-010`) are never spendable; only positive available lots are consumed.

---

## PPT-004 — Issuance Channels and No Unbacked Creation

**Statement:** PP can be created only by:

1. cashback credit (`PROMO_PP` inside an Aura-funded window; `FUNDED_PP` for merchant-funded base/MUCM), with matching reserve deposit; or
2. a completed Purchased PP purchase (Stage 2), with matching issuer mirror.

Reversals restore existing lots; they never create new value. Administrative credits are prohibited except append-only compensating corrections approved and logged by Finance with dual control, referencing the original event and backed appropriately. Payout Balance credits are created only by finalized gift/donation conversion (`PPT-012`).

---

## PPT-005 — Backing Chokepoint

**Statement:** The PP Ledger rejects any credit without a matching backing record in the same atomic unit:

* `PP_RESERVE_DEPOSIT` (Aura or merchant funded) for Promo/Funded PP,
* `PP_ISSUER_MIRROR_DEPOSIT` for Purchased PP.

Externally, the PP Ledger mirrors reserve accounts for reconciliation. Gift/donation conversion releases/transfers backing into the safeguarded payout partner arrangement and recognizes only the conversion commission as revenue.

**Violation:** `ERR_PP_BACKING_MISSING`; alert to Finance; no partial credit.

---

## PPT-006 — Age Gate

**Statement:** Sending gifts/donations, buying PP (Stage 2), and receiving/withdrawing a Payout Balance require an age-eligible account: **18+** (local age of majority; **19+ in South Korea**), verified where required. Age status is resolved server-side from the compliance store (`IDT-013`).

Customer eligibility to *receive* gifts/donations also requires age eligibility; a recipient below the required age cannot accrue a Payout Balance or receive convertible value.

**Violation:** `ERR_AGE_NOT_VERIFIED`.

---

## PPT-007 — Gift Escrow (72 Hours)

**Statement:** Story gifts and chat gifts are debited from the sender's PP (any class, spending order) into a per-gift escrow with original lots preserved for **72 hours**.

State machine:

```text
INITIATED
 → HELD_IN_ESCROW (sender lots reserved/debited; recipient notified)
    → ACCEPTED_OR_RELEASED → CONVERTED (final)
    → DECLINED → RETURNED_TO_SENDER (exact original lots)
    → TIMED_OUT (72h) → RETURNED_TO_SENDER (exact original lots)
```

* Acceptance/release rules: story gift accepted by recipient; chat gift released on recipient's first reply or at the 72-hour release point per the product flow.
* Chat gifts are one per chat start (or first reply after conversation expiry), with minimum amounts by verified follower tier (`IDT-015`). Chat tier < 1,000 verified followers is free (PP 0) and cannot carry gifted value.
* Decline/timeout returns exact original PP lots with no commission.
* Escrow jobs run server-side; client clock never starts or ends the timer.

**Violation:** Escrow release before acceptance/72h, wrong-lot return, or conversion of unbacked value rejected.

---

## PPT-008 — Gift Conversion Finalization

**Statement:** On acceptance/release, conversion finalizes atomically:

```text
Conversion_Commission = Gift_Amount × conversion_commission_rate   (default 50% all-in)
Payout_Credit         = Gift_Amount − Conversion_Commission
```

* Sender PP lots are extinguished; recipient's separate Payout Balance (EGP) is credited with `Payout_Credit`, split proportionally by original PP class of the escrowed lots.
* Conversion commission is recognized as Aura revenue, with VAT treatment per Phase 3 §18; backing moves from PP reserve to the safeguarding arrangement with the licensed payout partner.
* The recipient never receives PP of any class.
* Idempotency prevents double conversion of one escrow.

**Violation:** PP credited to recipient, wrong split, or duplicate commission rejected (`ERR_CONVERSION_INVALID`).

---

## PPT-009 — Donation Provisional Conversion and 7-Day Decline Window

**Statement:** Streaming donations (minimum **EGP 5**, any PP class, spending order) debit/extinguish sender PP at donation time and create a **provisional** Payout Balance credit in state `PENDING_DECLINE` (non-withdrawable) at the same commission rate for **7 days**.

```text
DONATION_CREATED → PROVISIONAL (non-withdrawable)
   → DECLINED (within 7 days) → REVERSED: exact original PP lots restored; commission reversed; provisional balance removed
   → FINALIZED (at day 7 if not declined) → conversion final; commission recognized; origin hold clock starts
```

Donations have no 72-hour escrow. A recipient cannot decline after day 7 except through refund/chargeback/fraud clawback. Sender must be age-eligible; recipient must be age-eligible; self-donation is prohibited (`RSKT-022`).

**Violation:** Early finalization, premature withdrawal, or wrong-lot return rejected/reversed.

---

## PPT-010 — Conversion Commission Versioning and Disclosure

**Statement:** The conversion commission rate (default **50% all-in**, "typically around 50%") is versioned in the Monetization Price Registry and disclosed before send. Rate changes apply prospectively only with required notice; the rate snapshotted at gift/donation initiation governs that conversion.

**Disclosure payload before send (server-provided):**

* gross gift/donation amount in PP and EGP-equivalent display,
* applicable conversion commission rate and commission amount,
* net `Payout_Credit` the recipient will receive,
* statement that the recipient receives Payout Balance (EGP), not PP,
* absence of a separate social platform fee and separate Aura withdrawal fee,
* decline/escrow rule (72h gift; 7-day donation),
* origin hold duration for each applicable class (T+14/T+21/T+30) and that partner/processor/FX fees may apply at withdrawal (Stage 2),
* stage availability statement if withdrawal is not live.

The client must display the server-provided preview; attempts to submit a conversion/commission mismatch are rejected (`ERR_QUOTE_MISMATCH`).

---

## PPT-011 — Conversion Reversal and Payout Clawback

**Statement:** When the underlying transaction of a converted/escrowed gift/donation is refunded, charged back, or fraud-reversed:

1. Reverse the conversion: debit the recipient's Payout Balance by the original `Payout_Credit` lot(s), reverse the related commission revenue and VAT as applicable.
2. Restore/reverse the sender's original PP class lots via compensating entries; if the sender's class balance is insufficient (spent), create a negative balance (`RWDT-010`).
3. If the recipient already withdrew the funds, record a negative Payout Balance (or lawful receivable), block further payouts, offset future credits/payouts, and apply partner recovery/debt processes.
4. Do not delete ledger entries; all reversals append and reference the original conversion, commission, and transaction.
5. Proven fraud may void affected benefits and trigger freezes/ban (`RSKT-015`–`RSKT-028`).

Idempotent per refund/chargeback event.

---

## PPT-012 — Payout Balance Ledger and Separation

**Statement:** Payout Balance is a separate EGP ledger balance representing converted, finalized gift/donation proceeds owed to the recipient. It is **not** PP, is non-spendable, non-transferable, non-giftable, non-purchasable, and not convertible back to PP.

**Technical controls:**

* No merchant checkout, gift-send, or purchase endpoint accepts Payout Balance as a tender.
* No API converts Payout Balance to PP or PP to Payout Balance except through the gifting/donation conversion flow.
* The Payout Balance Ledger is append-only, double-entry where applicable, and mirrored 1:1 to the licensed payout partner's safeguarding records.
* Created only by finalized gift/donation conversion; provisional donation credits are non-withdrawable entries.

---

## PPT-013 — Origin Lots and Holds

**Statement:** Each Payout Balance credit is tracked by origin lot derived proportionally from the original PP class lots:

| Origin of PP converted | Hold after conversion finality |
|---|---|
| `PURCHASED_PP` | T+30 days |
| `FUNDED_PP` (merchant-funded) | T+21 days |
| `PROMO_PP` (Aura-funded) | T+14 days |
| Mixed-source gift/donation | Proportional split by original lot; each origin lot matures under its own hold |
| Donation (any origin) | 7-day decline window first, then the origin hold from finality |

Example: gift of 60 Promo + 40 Funded at 50% → recipient credit EGP 50 split into EGP 30 Promo-origin (T+14) and EGP 20 Funded-origin (T+21).

Hold clocks are server-side timestamps (`finality_at + hold`). A hold is not extended by inactivity; withdrawal is blocked until the lot matures and KYC clears. Sponsor/partner rules may impose additional holds; those are additive and disclosed.

**Violation:** Withdrawal of immature or provisional lots rejected (`ERR_PAYOUT_HOLD_ACTIVE`).

---

## PPT-014 — Payout Withdrawal Eligibility and State Machine (Stage 2)

**Statement:** Withdrawal is **OFF at MVP** and Stage 2 only, executed through a CBE-licensed remittance/payment partner to the recipient's own verified PayPal or Egyptian bank account.

Eligibility checks (all enforced server-side before partner submission):

```text
stage_flag(withdrawal) = LIVE
AND account status = ACTIVE (not FROZEN / DELETION_GRACE / TERMINATED)
AND age eligibility verified
AND KYC tier permits requested amount (Tier 1 ≤ EGP 10,000/month; Tier 2 higher per partner/legal)
AND amount ≥ EGP 100
AND origin lots matured (T+14/T+21/T+30; donations after 7-day window)
AND destination is own verified PayPal/bank account, name-matched, cooling period elapsed
AND no active risk/fraud/AML/sanctions hold
AND partner limits not exceeded
```

State machine:

```text
REQUESTED → VALIDATED → PARTNER_SUBMITTED → PAID (terminal)
                                 ↘ FAILED_RETURNED (funds returned to Payout Balance; retry rules)
VALIDATED → REJECTED (ineligible; no debit)
Any active state → FROZEN (risk/compliance/legal hold)
```

Withdrawal debit/reservation is atomic with lot selection; failed partner callbacks return funds to the exact original lots (`PPT-016`). Minimum EGP 100 is per withdrawal request; partial withdrawals of matured amounts are allowed. No third-party payout, cash, crypto, or unlicensed channel.

**Violation:** `ERR_STAGE_NOT_LIVE`, `ERR_PAYOUT_MIN_THRESHOLD`, `ERR_PAYOUT_HOLD_ACTIVE`, `ERR_KYC_REQUIRED`, `ERR_DESTINATION_NOT_VERIFIED`.

---

## PPT-015 — KYC Tier Enforcement

**Statement:** Withdrawal limits are enforced against verified KYC tier:

* No KYC: EGP 0 (cannot withdraw).
* Tier 1: standard KYC — national ID, liveness/selfie match, sanctions/PEP/adverse-media screening; withdrawal ≤ EGP 10,000 per calendar month.
* Tier 2: enhanced KYC — proof of address, source of funds/wealth, enhanced review; limits per partner and legal requirements.

The partner may require additional verification; Aura's program-level AML obligations apply where confirmed (`PPR-012`). KYC tier changes apply prospectively; monthly used-withdrawal counters are server-side and per calendar month (`Africa/Cairo`). Where tier upgrade is in progress, withdrawal is held pending completion.

---

## PPT-016 — Withdrawal Failure and Return

**Statement:** Failed, rejected, or returned partner payouts record `PAYOUT_WITHDRAWAL_FAILED_RETURN` and restore the reserved amount to the recipient's Payout Balance in the same origin lots and hold status (matured lots remain matured). Reasons are captured via partner reason codes; repeated failures or destination-name mismatch may require manual review, destination re-verification, or cooling-period reset. Reversals of paid withdrawals create a negative Payout Balance/receivable (`PPT-011`).

---

## PPT-017 — Destination Binding, Change Cooling Period, and Step-Up

**Statement:** Payout destinations (PayPal email/account, Egyptian bank account) must be owned by the verified recipient and name-matched to KYC identity. Adding or changing a destination starts a server-side cooling period (duration configured by Risk/Compliance and disclosed) during which new withdrawals to that destination are blocked. Destination changes may require step-up verification (re-authentication and/or liveness). Third-party accounts are rejected. Destination history is audited.

---

## PPT-018 — Payout Partner Integration and Reconciliation

**Statement:** All partner interactions are idempotent (`TPR-004`) with stable idempotency keys per withdrawal/return. Partner webhook signatures verified. Partner callbacks can only advance a withdrawal state along valid transitions; out-of-order events are stored and reconciled. Daily reconciliation compares Payout Balance Ledger lots/balances and safeguarding mirror to partner records; any variance creates an incident, blocks affected withdrawals where prudent, and is owned by Finance/Compliance. Payout partner/processor/FX fees are recorded as pass-through, disclosed before confirmation, and never Aura revenue.

---

## PPT-019 — Purchased PP Purchase Flow (Stage 2, Licensing-Gated)

**Statement:** Purchased PP is **OFF at MVP** and Stage 2 only, subject to licensing, issuer/prepaid partner integration, app-store and web integration, legal/tax confirmation, age/KYC controls, and store anti-steering confirmation.

Channels: iOS App Store, Google Play, Aura web checkout.

**Pricing (server-authoritative):**

```text
Web_Price_pre_tax     = P0
In_App_Price_pre_tax  = P0 ÷ (1 − store_commission_rate)
In_App_Price_rounded  = round up to the store's available price tier
Tax                   = per applicable store/tax rules, displayed before payment
```

Example for 100 PP with web base P0 = EGP 100 (pre-tax): web EGP 100.00; iOS/Google 30% commission → EGP 142.86; 15% → EGP 117.65. Users receive 100 PP in every channel. Store commissions are deducted by Apple/Google and are never Aura revenue. The client displays the server-provided price and formula-based cross-channel explanation; client-calculated prices are rejected at purchase verification.

**Purchase flow:**

1. Age-eligible user passes verified age/identity checks; spending limits (per region, payment method, account age/history, verification tier) and purchase-balance limits checked server-side.
2. Purchase initiated via store or web checkout; server creates `PURCHASED_PP_ORDER` with price-version snapshot and idempotency key.
3. Store receipt / PSP confirmation verified server-side (store server-to-server notification preferred; receipt validation against store APIs). Duplicate receipts issue no additional PP.
4. On verified settlement, atomically post `PP_ISSUER_MIRROR_DEPOSIT`, credit `PURCHASED_PP` lot, and record receipt/order state.
5. Purchased PP spends after Promo and Funded PP; no time-based expiry while account open and in good standing.

**Violation:** `ERR_STAGE_NOT_LIVE`, `ERR_AGE_NOT_VERIFIED`, `ERR_PURCHASE_LIMIT`, `ERR_RECEIPT_INVALID`, `ERR_IDEMPOTENCY_REPLAY`.

---

## PPT-020 — Purchased PP Refunds and Chargebacks

**Statement:**

* Purchases are generally final except where local law requires otherwise; refunds are for **unspent** balance only.
* **App Store / Google Play:** refunds are requested from and decided by Apple/Google. Aura processes verified store refund/revocation notifications by reversing the corresponding **unspent** `PURCHASED_PP` (proportionally if partial). Store commission treatment follows store rules. Aura cannot directly issue store refunds.
* **Web purchases:** refund requests go to Aura support; Finance approves within statutory/consumer windows for unspent balance and returns to the original payment method; FX differences and non-refundable payment fees may reduce the refund. Refund is recorded as compensating reversal (`PURCHASED_PP` lot debit) with issuer mirror adjustment.
* **Spent, gifted, or converted PP:** generally non-refundable except where mandatory law requires otherwise. If refunded under mandatory law or chargeback, apply clawback/negative balance/Payout reversal (`PPT-011`, `PPT-021`).
* Partial refunds reverse proportionally against unspent lots; deterministic versioned algorithm.

---

## PPT-021 — Chargeback on Purchased PP and Balance Freeze

**Statement:** A chargeback on Purchased PP (or any Aura charge) triggers:

1. Reversal of the unspent `PURCHASED_PP` balance; if PP was spent/gifted/converted, a negative `PURCHASED_PP` balance and/or negative Payout Balance plus receivable is recorded (`RWDT-010`, `PPT-032`).
2. Risk-configurable freeze of affected PP and Payout Balance lots pending review; freeze entries are explicit state changes, not ledger deletion.
3. Recovery routing to partner/issuer rules; fraudulent chargebacks may result in ban/termination and forfeiture where legally permitted (`PPT-023`).

Chargeback reversal never edits original payment or PP records; all effects are append-only compensating entries.

---

## PPT-022 — Voluntary Deletion: 30-Day Grace and Forfeiture

**Statement:** A voluntary account deletion request transitions the account to `DELETION_GRACE` for **30 days** (server-side). During grace:

* the user may cancel deletion and the account returns to its prior active state;
* normal rules apply (no new gifting/conversion abuse; high-risk activity may be restricted);
* a matured Payout Balance may be withdrawn if Stage 2 withdrawal is live and the account is not frozen.

At effective deletion:

* all remaining PP (Promo, Funded, Purchased) is forfeited without refund via idempotent `PP_FORFEITURE` ledger entries, **except where mandatory law requires otherwise** (legal review flag blocks automatic forfeiture where not permitted);
* unpaid Payout Balance is handled under the licensed partner's rules, applicable law, and escheatment; it is not automatically treated as Aura revenue and forfeiture occurs only to the extent legally permitted;
* financial, AML, and tax records required by law remain retained for required periods (e.g., ≥ 5 years for AML records); personal data is removed/de-identified as permitted.

Forfeiture is a liability extinguishment, not revenue (`FIN-026`), and is never forecast.

---

## PPT-023 — Ban or Termination Forfeiture

**Statement:** On ban or termination, remaining PP balances are forfeited without refund via `PP_FORFEITURE` effective on termination, **except where mandatory law requires otherwise**. Prior credits may be clawed back for fraud/chargeback with negative balances recorded. Payout Balance is frozen and handled per `PPT-024`. An authorized Trust & Safety/Legal actor must record reason and evidence reference; dual control applies. Forfeiture outside policy or without legal basis is blocked (`ERR_FORFEITURE_NOT_PERMITTED`).

---

## PPT-024 — Payout Balance on Closure, Ban, or Legal Hold

**Statement:** On deletion effective, ban, termination, legal hold, or compliance freeze, Payout Balance lots are frozen (except matured withdrawals permitted during voluntary deletion grace where Stage 2 is live and account not frozen). Handling follows the licensed partner's rules and applicable law:

* valid accrued obligations are not automatically erased by a ban; proven fraud/chargeback losses may be offset;
* release/payment only after KYC/AML, fraud clearance, and legal review where required;
* forfeiture/escheatment only to the extent legally permitted;
* all actions recorded in the Payout Balance Ledger with actor, reason, and legal/partner reference.

---

## PPT-025 — Gift/Donation Velocity Caps and Anti-Abuse Controls

**Statement:** Recipient gross received gifts/donations are capped at **EGP 50,000 per day** and **EGP 500,000 per calendar month** per recipient across all senders (measured on gross gift value before commission). Per-send, per-sender, and cumulative limits apply and are configurable by Risk within policy.

**Technical controls:**

* Server-side limit checks against ledger-derived counters in the same transaction as escrow/conversion; concurrent sends cannot exceed caps.
* Self-gifting and self-donation blocked by identity, device, payment-instrument, bank/payout-account, and graph checks (`RSKT-021`, `RSKT-022`).
* Ring detection flags circular/closed-loop gifting and collusive conversion (`RSKT-023`); flagged gifts may be held/blocked pending review.
* KYC-tier payout limits and source-of-funds review apply at withdrawal (`PPT-015`).
* Velocity thresholds and model versions are versioned and audited.

---

## PPT-026 — Chat Gift Minimum Enforcement and One-Gift Rule

**Statement:** Chat gift minimum is derived from the recipient's verified follower tier at initiation (`IDT-015`): < 1,000 free (PP 0); 1,000–1,999 PP 5; 2,000–3,999 PP 10; 4,000–7,999 PP 15; ≥ 8,000 PP 20. The server rejects gifts below the applicable minimum (`ERR_GIFT_MINIMUM`) and allows one gift per chat start (or first reply after conversation expiry). Tier changes apply prospectively; the snapshot at initiation governs. Mechanically detected fake/purchased followers do not count toward tier and may trigger review.

---

## PPT-027 — Gift and Donation Disclosure and Preview Integrity

**Statement:** The conversion preview (`PPT-010`) must be fetched from the server with a short-lived signed quote (or deterministic server recomputation) and displayed before send. Submission must reference the quote/config version; if rate/config changed between preview and submit, the server rejects with `ERR_QUOTE_MISMATCH` and returns a fresh preview rather than applying an undisclosed rate. The recipient sees a Payout Balance credit notification with conversion details, decline window/escrow state, and hold status.

---

## PPT-028 — Reconciliation and Safeguarding Mirror

**Statement:** PP is always 100% cash-backed. The PP Ledger, Payout Balance Ledger, PP Redemption Reserve account, issuer mirror, and payout partner safeguarding records reconcile 1:1 (or by approved reconciled clearing states). Any unreconciled difference creates a Finance/Compliance incident; issuance/withdrawal features may be paused for affected cohorts. Aura never holds customer PP principal or Payout Balance principal as operating float.

---

## PPT-029 — Stage Gates and Legal Gates (Feature Flags)

**Statement:** Stage-gated capabilities are controlled by versioned feature flags that default OFF and cannot be enabled without recorded approval per gate:

| Capability | MVP | Stage 2 gate |
|---|---|---|
| Payout Balance withdrawal (licensed partner rail, min EGP 100, KYC) | OFF | Partner agreements; legal opinion on remittance/payout perimeter and obliged-entity allocation; KYC/AML tooling; tested hold/negative-balance controls; independent AML audit |
| MVP Payout Balance accrual (non-withdrawable) | Conditional | Legal opinion confirming accrual is permissible; if not approved, social gifting/conversion defers to Stage 2 |
| Purchased PP | OFF | Licensing/issuer/prepaid structure; store + web integration; legal/tax confirmation; age/AML controls; App Store anti-steering confirmation |
| Virtual card POS | OFF | CBE-licensed issuer agreement; POS-only controls; PSP integration |
| iOS social monetization | Deferred (Android/web only at launch) | App Store Guideline 3.1.1 decision; store review |
| Cashback & Promo Window, Funded PP, PP spend | LIVE | n/a |

Enabling a flag without all gate approvals recorded is prohibited (`ERR_STAGE_NOT_LIVE`). Legal gates include: obliged-entity allocation, remittance perimeter, MVP accrual permissibility, forfeiture enforceability, age-control enforceability, and store pricing/anti-steering.

---

## PPT-030 — Conversion Tax and Receipt Data Capture

**Statement:** Each finalized conversion records gross amount, commission, net Payout Credit, applicable VAT/tax treatment fields as confirmed by law, origin-lot split, and receipt/e-receipt references. Tax classification of cashback PP, Purchased PP, conversion commissions, recipient income, expiry, and forfeiture remains an open item until confirmed before the respective launch (`Phase 3 §18.4`). This rule does not determine tax advice or outcomes; Finance/Compliance confirms and updates the versioned tax configuration.

---

## PPT-031 — Data Retention and Deletion

**Statement:** Financial, PP, Payout, conversion, KYC/AML, and tax records are retained for statutory periods (at least five years for AML records or longer if required) after account deletion/termination. Deletion processing removes/de-identifies personal data outside legal retention and restricts access by role (`DAT-016`). Retained records are not used for marketing.

---

## PPT-032 — Negative Payout Balance and Debt Recovery

**Statement:** When a reversal exceeds the recipient's Payout Balance (e.g., funds already withdrawn), the Payout Balance Ledger records a negative balance (or lawful receivable) in the correct currency/origin context. Future credits and payouts offset the negative balance automatically before any withdrawal is permitted; partner recovery/debt processes apply; legal review governs any external recovery. Negative balances are never netted against other users' balances and never charged as undisclosed fees.

---

# 9. Engagement Rules (`ENGT`)

## ENGT-001 — Save Idempotency

A user may save an activity once.

Repeated save requests do not create duplicate save relationships.

---

## ENGT-002 — Save Toggle

Unsave removes the active relationship without deleting historical engagement events where analytics requires them.

---

## ENGT-003 — Follow Idempotency

A user may follow a merchant once.

Verified follower counts for chat-gift tiers use the verified-follower definition (`IDT-015`), not raw follow counts.

---

## ENGT-004 — Follow Toggle

Unfollow removes the active follow relationship while preserving historical analytics.

---

## ENGT-005 — Like Idempotency

Likes are represented as a unique user/content relationship.

Duplicate likes are impossible at the data level.

---

## ENGT-006 — Share Attribution

Shares use trackable destinations where measurement is intended.

A share event is not treated as proof of an external successful click. Share links may carry non-financial acquisition attribution only (`IDT-010`).

---

## ENGT-007 — Comment Creation

Comments require:

* authenticated user,
* valid target object,
* accepted content state.

---

## ENGT-008 — Comment Rate Limit

A user may create no more than:

```text
20 comments / hour
```

unless an authorized platform rule changes the limit.

---

## ENGT-009 — Moderation State

Comments have explicit moderation states such as:

```text
VISIBLE
PENDING_REVIEW
REMOVED
```

---

## ENGT-010 — Engagement Counter Integrity

Displayed counters are derived from authoritative engagement relationships/events.

Clients cannot directly increment public counters.

---

## ENGT-011 — Historical Engagement

Removing a like, save, or follow must not corrupt historical event analytics.

---

## ENGT-012 — Abuse Throttling

Excessive engagement activity may trigger temporary throttling without automatically suspending the account.

---

# 10. Discovery Rules (`DSCT`)

## DSCT-001 — Discovery Source Integrity

Only content eligible for discovery may enter discovery indexes.

Archived, suspended, deleted-from-publication, or prohibited content is excluded. Individually listed and business items follow their own disclosure rules; discovery eligibility never modifies seller classification.

---

## DSCT-002 — Geographic Eligibility

For location-based discovery, distance is calculated server-side from authoritative coordinates.

---

## DSCT-003 — Default Discovery Radius

The initial map discovery radius is:

```text
5 km
```

The user may expand the geographic area.

---

## DSCT-004 — Map State

The MVP supports:

```text
NORMAL
ACTIVE
LIMITED
```

activity-driven pin states.

---

## DSCT-005 — Limited State

An activity may enter `LIMITED` when its remaining participation/capacity meets the configured platform threshold.

The threshold is evaluated from authoritative availability data.

---

## DSCT-006 — Search Eligibility

Search results include only content that:

* is published,
* is discoverable,
* is not suspended,
* satisfies access restrictions.

---

## DSCT-007 — Search Ranking

Initial search ranking considers:

```text
Text Relevance
+
Proximity
+
Freshness
```

Additional signals may be introduced through versioned ranking models.

---

## DSCT-008 — Explore Ranking

Explore ranking may consider:

* relevance,
* proximity,
* freshness,
* engagement,
* category relevance,
* availability.

Ranking inputs must be versioned.

---

## DSCT-009 — Organic Ranking Isolation

Paid campaigns must not silently mutate the organic ranking score.

---

## DSCT-010 — Sponsored Separation

Sponsored results carry a separate sponsorship state and are never indistinguishable from organic results at the data layer.

---

## DSCT-011 — Personalization

Personalized ranking may use approved first-party behavior such as:

* saves,
* follows,
* transactions,
* location,
* explicit preferences.

---

## DSCT-012 — Personalization Fallback

If insufficient user data exists, the system falls back to non-personalized discovery ranking.

---

## DSCT-013 — Freshness Calculation

Freshness is derived from server timestamps such as:

* publication,
* meaningful update,
* availability change.

Client timestamps cannot determine ranking freshness.

---

## DSCT-014 — Discovery Cache Safety

Cached discovery results may be used for performance but must not expose content that has entered a prohibited state.

---

## DSCT-015 — Ranking Version

Every production ranking model has a version identifier.

Analytics must record which ranking version produced a displayed result when experimentation or measurement requires it.

---

# 11. AI Rules (`AIAT`)

## AIAT-001 — Merchant Data Boundary

An AI assistant may access only data belonging to the merchant to which the session is attached.

---

## AIAT-002 — Approved Data Sources

Initial AI knowledge sources include:

* business profile,
* catalog,
* activities,
* merchant-approved content.

---

## AIAT-003 — Prompt Versioning

System instructions and merchant instructions are versioned.

Changes create new prompt/configuration versions.

---

## AIAT-004 — Merchant Guardrails

Merchant-defined guardrails are stored separately from platform safety rules.

Platform rules always override merchant instructions.

---

## AIAT-005 — Platform Safety Precedence

The AI system must never follow merchant instructions that conflict with:

* legal requirements,
* platform policy,
* security boundaries,
* privacy restrictions,
* or safety rules.

---

## AIAT-006 — No Cross-Merchant Access

An AI session must never resolve records belonging to another merchant.

---

## AIAT-007 — Tool Allowlist

AI actions are available only through explicitly authorized tools.

The model cannot execute arbitrary backend commands.

---

## AIAT-008 — Read vs Write Separation

AI read operations and write operations are distinct capabilities.

Write capabilities require explicit authorization.

---

## AIAT-009 — Transaction Confirmation

Any AI-initiated transaction with financial consequences requires the user-facing confirmation flow defined for the applicable commerce operation.

AI cannot independently finalize a financial transaction merely from conversational intent. AI cannot initiate PP gifting/donations, conversion, withdrawal of Payout Balance, or PP purchases on a user's behalf.

---

## AIAT-010 — Booking Confirmation

Bookings created through AI require explicit confirmation before the booking becomes authoritative.

---

## AIAT-011 — Human Escalation

Users may request human assistance.

The AI session records the escalation event and transfers the relevant context to the merchant workflow.

---

## AIAT-012 — AI Usage Metering

Every billable AI interaction records:

* merchant,
* session,
* usage unit,
* timestamp,
* entitlement,
* billing state.

---

## AIAT-013 — AI Entitlement

Advanced AI functionality is available only when the merchant has the required entitlement.

---

## AIAT-014 — AI Spend Limit

The system must block or restrict additional AI usage when the merchant reaches the configured usage limit. AI usage is never unlimited on a fixed-price plan.

---

## AIAT-015 — Conversation Audit

AI sessions retain the metadata required for:

* quality analysis,
* billing,
* dispute handling,
* safety investigation.

Content retention follows applicable privacy rules.

---

## AIAT-016 — AI Disclosure

Users must be informed when they are interacting with an AI assistant.

---

## AIAT-017 — AI Uncertainty

Where the AI cannot reliably answer from approved merchant data, it must not fabricate an answer.

The system should return a controlled fallback or human handoff.

---

# 12. Advertising Rules (`ADVT`)

## ADVT-001 — Campaign Identity

Every advertising campaign receives a unique campaign identifier.

---

## ADVT-002 — Campaign Ownership

Every campaign belongs to one merchant account or approved advertising customer.

---

## ADVT-003 — Campaign State

Campaigns use explicit states such as:

```text
DRAFT
REVIEW
APPROVED
SCHEDULED
ACTIVE
PAUSED
EXHAUSTED
COMPLETED
REJECTED
```

---

## ADVT-004 — Budget Reservation

A campaign cannot begin delivery unless its authorized spending budget is available.

---

## ADVT-005 — Budget Atomicity

Concurrent ad-delivery events must not spend more than the authorized campaign budget.

---

## ADVT-006 — Delivery Record

Each billable advertising delivery must be attributable to:

* campaign,
* placement,
* user/impression context where permitted,
* timestamp,
* billing unit.

---

## ADVT-007 — Sponsored Label

Sponsored discovery content must carry a machine-readable sponsorship state so the UI can consistently render sponsorship disclosure.

---

## ADVT-008 — Organic Separation

Advertising status must not overwrite organic ranking state.

---

## ADVT-009 — Frequency Limits

Platform-level frequency caps are enforced centrally rather than by each ad campaign independently.

---

## ADVT-010 — User Suppression

Users who are not eligible for a promotional communication must not be included in the delivery audience. Consent/opt-out state is checked at delivery time against the versioned consent record (`NTF-006`, `NTF-013`).

---

## ADVT-011 — Campaign Targeting

Targeting must use approved audience signals.

Merchants do not receive raw private user datasets through targeting.

---

## ADVT-012 — Campaign Budget Stop

Delivery stops automatically when the campaign reaches:

* budget,
* end time,
* inventory limit,
* or platform safety limit.

---

## ADVT-013 — Pricing Version

Every campaign stores the price schedule version under which it was purchased.

---

## ADVT-014 — Delivery / Billing Reconciliation

Billable delivery counts must reconcile with campaign delivery records.

---

## ADVT-015 — Campaign Refund State

Refunded campaign amounts create financial adjustment entries rather than altering historical delivery records.

---

# 13. Scoring Rules (`SCRT`)

## SCRT-001 — Score Versioning

Every score uses a versioned calculation model.

Historical scores are not silently overwritten by a later formula.

---

## SCRT-002 — Business Performance Score

The Business Performance Score is an internal composite measurement of merchant performance.

Potential dimensions include:

* discovery,
* engagement,
* activity quality,
* commerce conversion,
* customer outcomes,
* operational reliability.

The exact weighting model is controlled by the approved scoring version.

---

## SCRT-003 — User Participation Score

The User Participation Score measures legitimate marketplace participation.

Potential inputs include:

* discovery,
* saves,
* follows,
* transactions,
* social participation,
* repeat activity.

**Removed:** referrals (monetary referral architecture retired; non-financial invite attribution must not feed a score).

---

## SCRT-004 — Excluded Events

The following must not improve a score:

* known fraudulent events,
* internal test activity,
* reversed transactions,
* invalid duplicate events,
* prohibited engagement.

---

## SCRT-005 — Transaction Weight Integrity

A transaction may contribute to a score only after reaching the qualifying state defined by the scoring model.

---

## SCRT-006 — Score Range

Publicly displayed scores must use the score range defined by the active score version.

The initial public presentation target is:

```text
0–100
```

---

## SCRT-007 — Score Calculation Snapshot

When a score is published for a period, the system records:

* score version,
* calculation period,
* source metric snapshot.

---

## SCRT-008 — Score Recalculation

A correction to source data may trigger a recalculation.

The prior published score remains historically preserved.

---

## SCRT-009 — Score Anti-Gaming

Suspicious activity must not increase a score until it is cleared by the risk system.

---

## SCRT-010 — Score Non-Financiality

Scores do not directly create financial rewards unless a separate approved commercial rule explicitly references that score.

---

## SCRT-011 — Score Transparency

Where the score is exposed to merchants, the merchant may see the approved contributing categories rather than inaccessible or misleading opaque explanations.

---

## SCRT-012 — Score Experimentation

Alternative scoring models may be tested through versioned experiments without corrupting the canonical production score.

---

# 14. Risk and Abuse Rules (`RSKT`)

## RSKT-001 — Risk Decision Authority

Risk decisions affecting transactions, rewards, PP/Payout balances, accounts, or campaigns are authoritative only when generated by approved backend risk logic or authorized operations.

---

## RSKT-002 — Risk State

Objects may have explicit risk states independent of their commercial state.

```text
CLEAR
MONITOR
REVIEW
HELD
BLOCKED
```

These states are visible to authorized operations (`RSKT-021` in Phase 5) and never overwrite financial state.

---

## RSKT-003 — Self-Referral Protection — RETIRED

**Status:** RETIRED. The monetary referral architecture is removed. Related protections are replaced by self-gifting/self-donation and ring protections (`RSKT-021`, `RSKT-022`).

---

## RSKT-004 — Circular Referral Protection — RETIRED

**Status:** RETIRED. Replaced by gift/donation ring detection (`RSKT-023`).

---

## RSKT-005 — Duplicate Referral Attribution — RETIRED

**Status:** RETIRED. No referral attribution exists; non-financial attribution is analytics-only (`IDT-010`).

---

## RSKT-006 — Referral Window Enforcement — RETIRED

**Status:** RETIRED. No referral window exists. Promo Window immutability and anti-reset are governed by `CWRT-004`/`CWRT-016`.

---

## RSKT-007 — Referral Tier Integrity — RETIRED

**Status:** RETIRED. Replaced by verified-follower integrity for chat-gift tiers (`IDT-015`, `PPT-026`).

---

## RSKT-008 — Cashback Velocity Monitoring

High transaction velocity may trigger risk review.

Risk logic may temporarily delay cashback availability (pending state) without altering the formula result.

---

## RSKT-009 — Claim Abuse

Repeated claims from the same user/device/payment context may trigger throttling or investigation.

---

## RSKT-010 — Account Linking Risk

Risk systems may consider:

* device relationships,
* payment relationships,
* payout/bank account relationships,
* behavioral patterns,
* identity signals.

No single signal is automatically treated as conclusive unless explicitly approved.

---

## RSKT-011 — Rate Limiting

Sensitive actions must have server-side rate limits.

Examples:

* login attempts,
* verification attempts,
* comments,
* gift/donation initiation,
* claims,
* payment initiation,
* redemption,
* withdrawal requests,
* destination changes.

---

## RSKT-012 — Bot Resistance

Public endpoints must support automated-abuse detection and throttling.

---

## RSKT-013 — Reward Farming

Patterns indicating artificial generation of:

* cashback,
* gift/donation rings or collusive conversion,
* streaks,
* claims,
* engagement,
* payout spurts,

must be eligible for risk review.

---

## RSKT-014 — Campaign Abuse

Advertising campaigns exhibiting abnormal delivery or interaction patterns may be paused automatically.

---

## RSKT-015 — Risk Hold

A risk hold prevents the affected operation from becoming final where the rule requires additional review.

A risk hold on PP or Payout Balance lots blocks spend, gift conversion, and withdrawal for those lots while leaving underlying records intact; it does not delete or rewrite ledger history.

---

## RSKT-016 — Financial Hold Separation

A risk hold must not rewrite the underlying financial event.

It changes the settlement/reward/payout availability state only. Separately, merchant settlement shortfalls from merchant-funded cashback charges are carried as negative merchant balances, not as changes to customer PP.

---

## RSKT-017 — Reversible Enforcement

Where possible, temporary risk actions should be reversible without destroying the underlying records. Ledger reversals are append-only.

---

## RSKT-018 — Risk Evidence

A risk decision must reference the signals or rule version responsible for the decision.

---

## RSKT-019 — Manual Override

Authorized Operations/Risk staff may override an automated risk decision only through a logged action; value-affecting overrides (PP/Payout release, forfeiture, freeze) require dual control and recorded reason.

---

## RSKT-020 — Risk Audit Trail

Risk events retain:

* actor,
* timestamp,
* rule,
* evidence reference,
* previous state,
* resulting state,
* review outcome.

---

## RSKT-021 — Gift Ring and Collusive Conversion Detection

**Statement:** The risk engine analyzes the account graph across sender/recipient relationships, shared devices, payment instruments, bank/payout accounts, IP ranges, and KYC identities. Closed loops, reciprocal gifting, rapid ring rotation, and coordinated conversion patterns are flagged; affected escrows, credits, and withdrawals may be held or reversed per policy. Ring detection models are versioned and audited.

---

## RSKT-022 — Self-Gifting and Self-Donation Block

**Statement:** Sends where sender and recipient resolve to the same person or controlled entity — same user ID, same verified KYC identity, shared payout destination, or overwhelming linked-account evidence — are rejected server-side (`ERR_SELF_GIFT`). Repeated attempts are risk-flagged.

---

## RSKT-023 — Promo Window Reset Attempt Detection

**Statement:** Attempts to obtain a fresh Promo Window via new accounts, devices, addresses, or re-registered/similar merchant identities for the same verified user or business identity are detected. Confirmed attempts void Promo benefits for affected pairs (`VOIDED_FRAUD`) and may claw back Promo PP and restrict accounts. Verified identity keying (`IDT-014`) makes reset technically impossible on the same verified pair.

---

## RSKT-024 — Synthetic and Duplicate Identity Detection

**Statement:** Duplicate/synthetic account clusters use combined signals (device, phone, payment instrument, behavioral, KYC document checks). Accounts may be restricted or frozen while under review; age/KYC status is re-verified on suspicion.

---

## RSKT-025 — Payout Destination and Name-Match Monitoring

**Statement:** Withdrawal destinations are screened for name mismatch, reuse across unrelated accounts, high-risk jurisdictions, and recent changes. Mismatches block submission to the partner until resolved; destination changes trigger cooling and step-up verification (`PPT-017`).

---

## RSKT-026 — Sanctions, PEP, and Adverse Media Screening

**Statement:** Identity and payout screening against applicable sanctions/PEP/adverse-media lists occurs at KYC, at withdrawal, and on list updates. Confirmed matches freeze Payout Balance and block withdrawals pending Compliance/MLRO review; false positives may be cleared with documented rationale. Screening is never waived by customer support.

---

## RSKT-027 — Source of Funds Review

**Statement:** Tier 2 KYC or source-of-funds review is triggered by high-risk, high-value, or unusual gift/donation/withdrawal patterns. Payouts may be held pending documentation and compliance clearance. Refusal to complete required checks prevents payout of the held amount.

---

## RSKT-028 — Freeze and Unfreeze Authority

**Statement:** Account, PP, and Payout Balance freezes are authorized state changes with defined scope (account/lot/destination), actor, reason code, evidence, and expiry/review date. Unfreeze requires authorized review or override (`RSKT-019`). Freezes do not alter ledger balances; they gate availability and release.

---

# 14A. Expansion Technical Rules (`ENTL`, `GAME`, `EVNT`, `DATE`, `C2C`, `JOB`) — Decision #214

Technical enforcement for the January 2, 2027 expansion. Commercial statements live in Phase 5 §16A (`ENT/GAM/EVT/DTE/C2C/JOB`); all amounts are Phase 3 §16.7 parameters. Every rule below is server-enforced (`TPR-001`) and testable in the §17 categories.

## ENTL-001 — Server-Side Entitlement Counters

Free allowances are counters owned by the server per canonical user, windowed on the `Africa/Cairo` calendar (`TPR-007`): `game_creations/day`, `event_hosting/month`, `date_initiations/month`. The gated action and its counter increment commit in **one transaction** under one idempotency key: a replayed request neither double-counts nor double-charges, and a failed action consumes nothing. Clients may display remaining allowance but never report usage.

## ENTL-002 — Subscription Entitlement Check

Before any gated action, the server resolves entitlement in order: (1) sponsored exemption (`ENTL-004`), (2) active Platform Subscription for the current billing period, (3) remaining free allowance, (4) per-use fee. Subscription semantics follow Phase 3 §14.1.4 exactly: it grants access, and creates **no** Profile Unlock, follow, verified-follower count, Payout Credit, or PP effect. Entitlement ends at period end; no grace conversion or silent renewal charge beyond the subscriber's confirmed billing terms.

## ENTL-003 — Per-Use Fee Lifecycle

A per-use fee is authorized, then **consumed atomically with the gated action's success** (game created, event published, meetup confirmed) under the action's idempotency key. If the action fails server-side before its success point, the authorization reverses in full automatically. Fees are EGP integer piasters via the payment provider; they are never PP, never MNS, and earn no cashback.

## ENTL-004 — Sponsored Exemption Verification

Sponsored classification requires, server-verified at publish time: creator account type ∈ {business, organization, platform} with verified organizer status, **and** a recorded sponsor prize obligation. A client-supplied `sponsored` flag is ignored. Sponsored entry consumes no counter and charges no fee, for any participant, subscriber or not.

## ENTL-005 — Limit-Evasion and Duplicate-Account Linkage

Allowance farming across duplicate accounts is a risk signal (`IDT-011`, `RSKT`): linked accounts' counters may be consolidated by Risk, allowances obtained via evasion may be voided prospectively, and repeat evasion may restrict creation/hosting — without auto-merging accounts or touching earned PP/Payout history.

## GAME-001 — Game Classes and State Machine

A game is exactly one of `REGULAR` or `SPONSORED`, fixed at creation. Lifecycle: `LOBBY → LIVE → FINISHED | CANCELLED`. Regular games may be created only by consumer accounts; sponsored games only by verified business/organization/platform accounts. Sponsors cannot fund, prize, or relabel a regular game (reclassification is impossible; a sponsored game is a new object).

## GAME-002 — Creation Allowance vs Free Participation

Creation executes `ENTL-001/002/003` against the **creator's** entitlement. Joining, spectating where permitted, and finishing a game never check the participant's counters, subscription, or fees. Duplicate join requests are idempotent per `(game_id, user_id)`.

## GAME-003 — Sponsored Prize Obligation

Before a sponsored game may open, its prize obligation (type, value, funder, fulfillment path) is recorded as a liability snapshot with rule/price versions (`TPR-006`). Money prizes disburse through payment-provider rails (§19 pattern) — never as PP lots. Coupon prizes redeem only under normal commerce rules. Unfulfilled prize obligations block the organizer from publishing further sponsored games until resolved.

## GAME-004 — Session-Scoped GPS and Asymmetric Visibility

Live positions exist only while the game is `LIVE` and only for opted-in players. Visibility matrix: race formats = mutual among racers; Hide-and-Seek = hunter receives prey position, prey receives **no** hunter position. Game positions are written to a game-session store, **never** to general `person_presence`, and are discarded at game end (finish metadata may persist). Leaving/blocking revokes that user's sharing immediately. Every start/end/visibility change appends a server-written privacy/audit event.

## GAME-005 — Voice Session Controls and Moderation

Voice is provisioned server-side per session with per-participant mute/block/report. No recording by default; any recording requires explicit disclosed consent and a retention rule. Reports freeze evidence references (session ids, timestamps) for Risk review; voice abuse follows reversible-enforcement rules (`RSKT-017`).

## GAME-006 — Wagering Gate (Fail-Closed)

Any stakes/pool mechanic (money or PP) rejects with `ERR_STAGE_NOT_LIVE` before any escrow, reservation, or ledger write, until the Phase 3 §16.7.4 legal gate is recorded (`INV-012`). Regular-game rewards are social records only and must not write PP/Payout ledgers.

## GAME-007 — Physical-Format Organizer and Safety Requirements

Formats with physical contact, speed, or height risk require a certified organizer/venue, per-format age minima, and capacity/zone bounds (parameters versioned in the price/rule registry). Uncertified organizers are capped to low-risk formats (checkpoints, races on public paths, quizzes).

## EVNT-001 — Group Event Object and Lifecycle

A group event is a distinct object from business Activities (`ACTT`) and people stories: `UPCOMING → LIVE → ENDED | CANCELLED`, with host, place, time window, optional capacity. Publishing executes the host's `ENTL` entitlement; joining is free and idempotent per `(event_id, user_id)`. Capacity enforcement is atomic under concurrency (no over-admission).

## EVNT-002 — Event Presence Boundaries

Event surfaces reuse standing presence rules (app-open, visible, consented; Phase 8 §8.2.2). Hosting an event never grants background location, never publishes the host outside the event's own surfaces, and never overrides a user's visibility withdrawal.

## DATE-001 — Age Gate Enforcement

Date endpoints resolve age from the compliance store (`IDT-013`) at request time: not verified 18+ (local majority; 19+ South Korea) → `ERR_AGE_NOT_VERIFIED`, no counter/Fee consumption, no partial meetup object. The trusted contact's own account must also be in good standing.

## DATE-002 — Trusted-Contact Supervision Lifecycle

States: `INVITED → ACCEPTED | DECLINED | EXPIRED`, bound to one meetup and one named trusted contact (registered app user). The meetup may be confirmed only from `ACCEPTED`. Decline/expiry cancels the meetup and refunds any consumed per-use fee (`ENTL-003` reversal). Re-inviting a different contact creates a new supervision record; silent contact swaps mid-meetup are prohibited.

## DATE-003 — Event-Window Location Sharing

On meetup start, a scoped sharing grant opens: the participant's live position (app-open only, per standing presence rules) is readable **only** by the participant and the accepted trusted contact, and **only** until meetup end, participant stop-sharing, or safety termination — whichever is first. Expiry is server-enforced (`TPR-007`); the client cannot extend it. Every grant, stop, expiry, and access appends server-written privacy events readable by the participant.

## DATE-004 — Pricing Attachment and Random Exclusion

The initiator's allowance/fee is consumed at confirmation (`ENTL-001/003`). Date objects carry a hard `exclude_from_random = true` server-side flag; discovery/Random queries filter them out unconditionally, regardless of client parameters.

## C2C-001 — Listing Eligibility and Classification

A C2C listing requires an account classified `INDIVIDUAL_LISTED` (no business/tax/VAT registration on file; `IDT-014`, Phase 3 §3.3) or an explicitly individual listing under a business account where Phase 3 permits. Services are rejected for individual listings. Prohibited-item categories are a versioned server-side registry. Repeat/commercial-volume signals route to review and prospective reclassification (`IDT-014`).

## C2C-002 — C2C Transaction Economics Snapshot

Checkout snapshots seller classification and the 0.70× multiplier at initiation; cashback, MUCM, and Promo Window evaluation are forced to zero for the transaction. Completion, refund, and chargeback follow `COMT` state machines with compensating entries; classification changes never rewrite history.

## JOB-001 — Person-Task Escrow State Machine

States: `POSTED → ACCEPTED → IN_PROGRESS → SUBMITTED → RELEASED | DISPUTED | CANCELLED`. At acceptance the poster's EGP bid is escrowed via the payment provider under an idempotency key (no PP involvement). Release requires worker submission + poster confirmation or expiry per versioned rules; dispute freezes release pending resolution. The task commission rate is snapshotted at posting (`TPR-006`) and recognized only on release; cancellations before acceptance refund escrow in full.

## JOB-002 — Business Job Fee Trigger

The per-successful-hire fee is charged exactly once, when the business confirms a hire in the console for an applicant who accepted the offer (idempotency key per `(job_id, applicant_id, hire_event)`). A rescission inside the versioned window reverses the fee by compensating entry; the same applicant re-hired for the same job never double-charges. Applicants are never charged at any point.

## JOB-003 — No Client-Side Fee Routing

Clients cannot mark fees paid, release escrow, or confirm hires on behalf of the counterparty. All job money movements originate from server-verified state transitions and provider webhooks (`TPR-004`).

---

# 15. Events, APIs and Error Contract

This section defines the minimum technical contract downstream phases must satisfy. Exact transport and schema belong to Phase 7, but the semantics below are locked.

## 15.1 Canonical Domain Events

Every event carries: `event_id`, `event_type`, `occurred_at` (server UTC), `actor`, `correlation_id`, `idempotency_key`, `rule_version`/`config_version` where applicable, `payload`, and `schema_version`.

| Event | Emitted when | Required consumers |
|---|---|---|
| `TransactionCompleted` | Order/txn reaches COMPLETED | Cashback engine, Promo Window start evaluation, analytics |
| `PromoWindowStarted` | First qualifying completed transaction for a pair | Dashboard aggregates, audit |
| `PromoWindowVoided` | Fraud-proven void | PP clawback, audit, notifications |
| `CashbackCredited` | PP credit posted with backing | PP Ledger, user notification, statements |
| `BudgetReserved` / `BudgetExhausted` | Aura per-merchant or Guardrail D reservation/pause | Funding resolution, merchant dashboard, Finance |
| `MerchantConfigChanged` | Cashback enabled/MUCM/cover mode/merchant cap version activated | Snapshotting, audit |
| `PpSpendReserved` / `PpSpent` | PP tender reservation/commit | Order flow, PP Ledger |
| `GiftEscrowOpened` / `GiftEscrowReleased` / `GiftEscrowReturned` | Gift lifecycle | PP Ledger, Payout Ledger, notifications |
| `DonationProvisionalCredited` / `DonationDeclined` / `DonationFinalized` | Donation lifecycle | PP Ledger, Payout Ledger, risk |
| `ConversionFinalized` / `ConversionReversed` | Gift/donation conversion state | Payout Balance Ledger, tax/revenue, partner mirror |
| `PayoutLotMatured` | Hold expiry job | Withdrawal eligibility |
| `PayoutWithdrawalRequested` / `PayoutWithdrawalPaid` / `PayoutWithdrawalFailedReturned` | Stage 2 withdrawal | Payout Ledger, partner reconciliation |
| `PurchaseConfirmed` / `PurchaseRefunded` | Purchased PP (Stage 2) | PP Ledger, issuer mirror |
| `ChargebackReceived` | PSP/issuer chargeback | Reversal cascade, risk hold |
| `PromoExpiryNoticeScheduled` / `PromoPpExpired` | Expiry job | Notification, PP Ledger, Finance |
| `AccountDeletionRequested` / `AccountDeletionCancelled` / `AccountDeleted` | Grace workflow | PP forfeiture job, Payout freeze/handling, data retention |
| `AccountTerminated` | Ban/termination | PP forfeiture, Payout freeze |
| `EntitlementConsumed` / `FreeLimitReached` | Allowance consumed / exhausted for a gated action | Access billing, notifications, risk (evasion signals) |
| `PlatformSubscriptionStarted` / `PlatformSubscriptionEnded` | Billing period start/end recorded | Entitlement resolution, §14.1.4 gated-content access |
| `PerUseFeeConsumed` / `PerUseFeeRefunded` | Fee captured on gated-action success / reversed on server-side failure | Platform Ledger, audit |
| `GameCreated` / `GameStarted` / `GameFinished` / `GameCancelled` | Play lifecycle transitions | Discovery, organizer billing, risk/moderation |
| `SponsoredGamePublished` | Sponsored game + prize obligation recorded | Organizer premium billing, discovery badging |
| `GroupEventPublished` / `GroupEventAttended` | Event published / attendance recorded | Discovery, host entitlement |
| `DateSupervisionAccepted` / `DateMeetupConfirmed` / `DateSharingEnded` | Trusted contact accepted; meetup confirmed; sharing window closed | Privacy audit, safety monitoring, initiator fee |
| `C2CListingPublished` / `C2CTransactionCompleted` | Individual listing / purchase completes | POF (0.70×), risk review signals |
| `JobTaskEscrowFunded` / `JobTaskReleased` / `JobHireFeeCharged` | Task escrow funded; task released; business hire fee charged | Payment clearing, commission revenue, audit || `RiskHoldApplied` / `RiskHoldReleased` | Risk state transition | Availability gating |

Events are published after the atomic commit (outbox pattern) and consumers must be idempotent.

## 15.2 Required Server Operations (Logical API Surface)

Logical operations below are defined by semantics, not HTTP paths:

* **Cashback quote/preview** — authoritative formula output for a prospective cart (non-binding until completion).
* **Checkout confirm** — snapshot creation, PP reservation, card authorization, PP+card split.
* **Promo window query (customer)** — disclosed policy/window dates for a pair (no internal funding details beyond disclosure rules).
* **Merchant dashboard read** — window counts, roll-offs in 30 days, Aura budget used/remaining, config + effective timestamps, cost simulator inputs.
* **Merchant configuration write** — cashback enable, MUCM rate, cover mode, monthly cap, time-boxed MUCM campaign; versioned with effective timestamp.
* **Gift preview / send / decline / accept** — server quote, escrow, conversion finalization.
* **Donation create / decline** — provisional conversion and 7-day decline.
* **Payout Balance read** — available, held, provisional, origin-lot status.
* **Withdrawal request** (Stage 2, gated) — eligibility validation, partner submission.
* **Purchased PP quote/purchase/refund** (Stage 2, gated) — store/web reconciliation.
* **Account deletion request/cancel** — grace period workflow.
* **Support/ops adjustments** — only append-only compensating entries with reason, evidence, dual control.

## 15.3 Canonical Error Codes

| Code | Meaning |
|---|---|
| `ERR_STAGE_NOT_LIVE` | Feature is gated OFF at the current stage |
| `ERR_IDEMPOTENCY_REPLAY` | Duplicate idempotency key with different payload, or event already processed |
| `ERR_VERSION_STALE` | Client used stale config/quote version |
| `ERR_QUOTE_MISMATCH` | Submitted amount/rate does not match server quote |
| `ERR_PP_INSUFFICIENT` | Insufficient available PP for requested spend/gift/donation |
| `ERR_PP_NOT_WITHDRAWABLE` | Attempt to withdraw PP directly |
| `ERR_PP_BACKING_MISSING` | Credit/issuance without matching backing |
| `ERR_PP_CLASS_INVALID` | Class-changing or invalid-class ledger entry |
| `ERR_CAP_FORFEITURE_PROHIBITED` | Attempt to debit credited PP due to cap/budget |
| `ERR_WINDOW_ALREADY_EXISTS` | Duplicate Promo Window for verified pair |
| `ERR_WINDOW_IMMUTABLE` | Attempt to change window dates or unauthorized void |
| `ERR_BUDGET_EXHAUSTED` | Aura budget unavailable (transaction follows pause/cover rules) |
| `ERR_CONFIG_INVALID` | Invalid merchant config (e.g., MUCM not in {0,50,75,100}) |
| `ERR_AGE_NOT_VERIFIED` | Age eligibility not satisfied |
| `ERR_KYC_REQUIRED` | KYC tier/verification insufficient |
| `ERR_SELF_GIFT` | Self-gift or self-donation blocked |
| `ERR_GIFT_MINIMUM` | Chat/story gift below applicable minimum |
| `ERR_GIFT_ESCROW_EXPIRED` | Operation after 72h escrow closure |
| `ERR_DONATION_DECLINE_CLOSED` | Decline attempted after 7-day window |
| `ERR_PAYOUT_MIN_THRESHOLD` | Withdrawal below EGP 100 |
| `ERR_PAYOUT_HOLD_ACTIVE` | Matured hold not reached or lot provisional |
| `ERR_DESTINATION_NOT_VERIFIED` | Payout destination not own/verified/cooling period active |
| `ERR_PURCHASE_LIMIT` | Purchased PP spending/balance limit exceeded |
| `ERR_RECEIPT_INVALID` | Store/web receipt validation failed |
| `ERR_FORFEITURE_NOT_PERMITTED` | Forfeiture blocked by law/policy |
| `ERR_RISK_HOLD` | Operation blocked by active risk/freeze/AML hold |
| `ERR_RATE_LIMITED` | Server-side rate limit exceeded |
| `ERR_FREE_LIMIT_REACHED` | Free allowance exhausted; subscribe or pay per-use (`ENTL-001`–`003`) |
| `ERR_ENTITLEMENT_REQUIRED` | No active subscription, allowance, or fee authorization for the gated action |
| `ERR_SPONSOR_CLASS_REQUIRED` | Sponsored-game creation attempted by a non-business/org/platform account, or prize funding attached to a user game (`GAME-001`, `ENTL-004`) |
| `ERR_TRUSTED_CONTACT_REQUIRED` | Date meetup lacks an accepted trusted-contact supervision record (`DATE-002`) |
| `ERR_WAGER_NOT_LIVE` | Stakes/wagering attempted while the wagering gate is OFF (also `ERR_STAGE_NOT_LIVE`) |
| `ERR_ESCROW_STATE` | Task escrow transition invalid for current state (`JOB-001`) |

Error responses must be non-enumerating for sensitive checks (e.g., sanctions, fraud) where disclosure risk exists, while still auditable server-side.

---

# 16. Cross-System Technical Invariants

## INV-001 — One Source of Truth

Each authoritative fact must have one canonical source.

```text
Payment State            → Payment Domain
Transaction State        → Commerce Domain
Cashback Configuration   → Merchant Config Version Store (snapshotted)
Promo Window             → Promo Window State Store (immutable dates)
Aura Budgets             → Budget Ledger (atomic reservations)
PP Balance / Lots        → PP Ledger
Payout Balance / Lots    → Payout Balance Ledger
Conversion Rate          → Monetization Price Registry (versioned)
Merchant Permission      → Authorization System
Campaign Budget          → Campaign Billing System
KYC / Age State          → Compliance Store
Entitlement Counters     → Entitlement Service (server-side, `ENTL-001`)
Game Session Location    → Game Session Store (discarded at game end; `GAME-004`)
Date Supervision/Session → Supervised Meetup Store (event-window only; `DATE-002/003`)
Task Escrow              → Payment Provider Escrow + Job State Store (`JOB-001`)
```

Other systems consume derived data rather than independently rewriting the fact.

---

## INV-002 — No Client Authority

The client must never be authoritative for:

* financial calculation,
* cashback amount or funding source,
* PP class, balance, or spend order,
* conversion commission/net payout,
* payment success,
* merchant permissions,
* risk clearance,
* age/KYC eligibility,
* campaign budget,
* Promo Window dates,
* withdrawal eligibility,
* score calculation.

---

## INV-003 — Historical Snapshot

Commercially relevant transaction values, window state, merchant configuration, price/commission versions, and tender splits are snapshotted at transaction or conversion initiation.

---

## INV-004 — Event Correlation

Every cross-domain event must carry a correlation/reference identifier sufficient to trace its origin across Commerce → Reward → PP Ledger → Payout Ledger → Partner.

---

## INV-005 — Duplicate Protection

The system must prevent duplicate creation or duplication of effects for:

* payments and refunds (PSP webhooks),
* orders and transactions,
* cashback credits and reversals,
* Promo Windows (one per verified pair),
* budget reservations,
* PP lots, spends, escrow releases/returns,
* gifts and donations,
* conversions and commission recognitions,
* Payout Balance lots and withdrawals,
* store purchases/refunds and issuer mirrors,
* campaign charges.

Duplicate external events with the same provider event ID must produce no additional effect.

---

## INV-006 — Atomic Financial Effects

Financial side effects related to one authoritative transaction or conversion must either all succeed or leave a recoverable, explicitly pending state. PP credit + backing + budget reservation commit atomically; gift conversion + commission + Payout credit + partner mirror commit atomically.

---

## INV-007 — Compensation Over Mutation

Corrections to financial or scoring records use compensating events. Ledger rows are never updated or deleted. Reversals restore exact original PP classes/lots where value returns to the sender.

---

## INV-008 — Version Compatibility

Each event, transaction, and conversion carries the rule/model/config/price versions required to interpret its result.

---

## INV-009 — Soft Deletion

Business-critical domain objects must generally use archive/deactivation rather than destructive deletion when historical references exist. Removal of personal data follows retention rules (`PPT-031`).

---

## INV-010 — Auditability

Any operation capable of materially affecting:

* money,
* PP or Payout Balance,
* permissions,
* visibility,
* rewards,
* risk status,
* merchant configuration,
* budgets,
* or KYC/age status

must be auditable.

---

## INV-011 — Backing Invariant

Every positive PP lot or Payout Balance lot must at all times have matching backing:

```text
PROMO_PP / FUNDED_PP  → PP Redemption Reserve deposit
PURCHASED_PP          → licensed issuer / prepaid mirror or store/PSP settlement
Payout Balance        → licensed payout/remittance partner safeguarding mirror
```

No issuance or credit without backing; no spend/conversion/withdrawal that would break the 1:1 relationship. Unreconciled differences block affected flows and open a Finance incident.

---

## INV-012 — Stage-Gate and Legal-Gate Invariant

No Stage 2 feature (withdrawal, Purchased PP, virtual card POS) and no iOS social monetization may be enabled unless every required gate approval (commercial, technical, and legal) is recorded for the specific capability and jurisdiction. MVP Payout Balance accrual is blocked unless the legal-accrual gate is recorded as approved.

---

## INV-013 — Entitlement Authority Invariant

Free allowances, subscription entitlements, per-use fee consumption, and sponsored exemptions are resolved only by server-side counters/checks (`ENTL-001`–`005`). A client-reported counter, flag, or entitlement claim has no effect. Access charges never write POF, cashback, Promo Window, PP-class, or Payout state.

---

## INV-014 — Session-Scoped Location Consent Invariant

Fine-grained live location exists only inside a bounded, consented session — general presence (app-open/visible/consented), a `LIVE` game (mutual or sanctioned-asymmetric per format), or a confirmed Date window (participant + accepted trusted contact). Every such grant expires server-side at session end; expiry cannot be extended by the client, and expired session locations are discarded, never retained as presence.

---

# 17. Technical Product Rule Testing

Every backend-enforced rule must have automated tests covering at least:

### Positive Case

Valid input succeeds.

### Negative Case

Invalid input fails with the canonical error code.

### Boundary Case

Minimum/maximum condition behaves correctly (e.g., MNS = EGP 149.99/150.00; CEM at EGP 100,000 / 1,000,000 / 10,000,000; conversion at exactly 72h/7 days; Promo expiry at 24 months minus/plus one second; month-end window clamp; per-merchant Aura budget at EGP 50,000; Guardrail D at EGP 3,000,000; risk ceiling at EGP 250,000/month and EGP 1,000,000/year; withdrawal at EGP 100; Tier 1 at EGP 10,000/month; gift received caps at EGP 50,000/day and EGP 500,000/month; age 18/19 rule variants).

### Repeat Case

Duplicate request or duplicate external event does not duplicate effects (idempotency key replay; repeated PSP/store/partner webhook).

### Concurrency Case

Concurrent requests do not violate the rule (double spend of same PP lots; two first qualifying transactions racing to start a window; simultaneous Aura budget reservations at the cap; concurrent gift sends at recipient cap; simultaneous withdrawals from the same matured lots; concurrent merchant config change vs transaction snapshot).

### Reversal Case

Refund/reversal/chargeback restores or adjusts the correct economic state: exact class/lot restoration, proportional partial refund, negative balance when lots are spent/converted, conversion reversal + Payout clawback, failed payout return to original lots, risk-ceiling same-month headroom restore, later-month non-restore.

### Permission Case

Unauthorized actor cannot bypass the rule (client bypass attempts; merchant staff without role cannot change cashback config; CX cannot adjust PP/Payout; admin adjustment without dual control rejected).

### Backing Case

PP/Payout credit without matching reserve/issuer/partner backing is rejected atomically; reconciliation mismatch blocks affected flows.

### Stage-Gate Case

Gated feature (withdrawal, Purchased PP, virtual card POS, iOS social) rejects with `ERR_STAGE_NOT_LIVE` before any reservation/ledger write; MVP accrual blocked unless legal-accrual gate is recorded.

### Expiry/Notice Case

Promo expiry posts only after recorded ≥30-day notice, only against Promo lots, is idempotent, never touches Funded/Purchased PP, never posts as revenue, and is blocked where legal hold applies.

### Forfeiture/Legal Case

Deletion grace allows cancellation and matured withdrawal; effective deletion/termination forfeits PP only with legal-permitted flag and audit; Payout Balance is frozen and handled, never auto-forfeited as revenue.

### Anti-Abuse Case

Self-gift, ring, Promo Window reset attempts, fake-follower tier gaming, buy→gift→payout pattern are blocked/flagged with evidence.

---

# 18. Rule Test Categories

| Category | Required Test |
|---|---|
| Identity / Age / KYC | Duplicate identity, unauthorized access, age gate (18+/19+), KYC tier limits, destination name-match |
| Activity | Lifecycle / eligibility / claim limits / classification snapshot |
| Commerce | Price snapshot / payment / PP+card split / refund / chargeback / delivery split |
| Cashback & Promo Window | Formula tiers / CFEM card share / MNS ≥ 150 / window start & clamp & immutability / per-pair independence / transaction snapshot |
| Funding & Budgets | Funding resolution matrix / per-merchant EGP 50K atomicity / Guardrail D / pause & resume / cover mode / MUCM configs / merchant cap / merchant charge + reserve deposit |
| PP Ledger | Issuance + backing / spend order & atomicity / class immutability / negative balances / expiry notice & job / forfeiture / reconciliation |
| Gifting & Conversion | 72h escrow / exact-lot return / 50% commission quote integrity / Payout split by origin / 7-day donation decline / reversal cascade / velocity caps / ring & self-gift blocks |
| Payout Balance | Separation / origin holds T+14/21/30 / KYC tier limits / min EGP 100 / withdrawal state machine / failed return / destination cooling / freeze handling / Stage 2 gating |
| Purchased PP (Stage 2) | Store price formula & tiers / receipt validation & idempotency / web refund / store refund handling / unspent-only / chargeback negative balance / expiry non-applicability |
| Engagement | Idempotency / rate limits / verified follower definition |
| Discovery | Visibility / ranking eligibility / sponsored separation |
| AI | Data isolation / tool authorization / no financial initiation |
| Advertising | Budget / frequency / sponsorship / consent suppression |
| Scoring | Version / invalid-event exclusion / no referral input |
| Risk | abuse detection / window-reset detection / gift rings / holds & freezes / sanctions / overrides / audit |

---

# 19. Technical Failure Handling

When technical failure occurs during a rule-enforced operation:

```text
Unknown State
      ↓
Do Not Guess
      ↓
Keep Operation Pending
      ↓
Reconcile
      ↓
Resolve
```

The system must not "assume success" for a financial or security-sensitive operation because a downstream service becomes unavailable.

Specific behaviors:

* **Payment/PP partial failure:** if PP reservation succeeds but card authorization fails (or vice versa), roll back the reservation/authorization via compensating entry; never leave both live.
* **Backing/reserve write failure:** no PP credit; transaction completion still recorded but cashback goes to `PENDING_REVIEW`/`NOT_GENERATED` per policy, never credited unbacked.
* **Budget ledger unavailable:** Aura-funded Promo base pauses (fail closed to no Aura credit); do not credit optimistically.
* **Gift conversion partner mirror failure:** conversion remains in an explicit pending state; no double conversion; retry idempotently; never credit recipient Payout Balance without safeguarding mirror or approved pending-clearing state.
* **Payout partner timeout:** withdrawal remains `PARTNER_SUBMITTED`/pending; reconcile via status query and webhook; never re-submit with a new idempotency key without reconciliation.
* **Store notification failure:** purchase/refund stays pending; poll/verify with store server API before issuing PP or reversal.

---

# 20. Observability Requirements

Technical enforcement must produce sufficient telemetry to answer:

* Which rule executed?
* Which version executed (rule, config, price, tier, commission)?
* Which object triggered it?
* What was the previous state?
* What became the new state?
* Did the rule succeed?
* Did it fail, and with which error code?
* Was it retried or replayed?
* Was it overridden, by whom, and with what evidence?
* For money movements: correlation chain from payment/store receipt through transaction, PP lot, backing entry, budget reservation, conversion, Payout lot, withdrawal, partner reference.

Alerts are required for: unbacked credit attempts, negative-balance creation, reconciliation breaks, budget overshoot, window date mutation, expiry without notice, conversion quote mismatches, unusual gift/donation velocity, repeated payout failures, and stage-flag changes. Decision #214 adds: entitlement-counter anomalies and allowance-farming signals, per-use fee authorization orphans (captured but unconsumed), sponsored-class mislabeling attempts, unfulfilled sponsored prize obligations, game-session safety reports, Date supervision declines/expiry spikes, and task-escrow releases stuck in `DISPUTED` past their window.

---

# 21. Technical Rule Change Control

Technical rules affecting production behavior must:

1. receive a version,
2. identify dependencies,
3. include automated tests (§17–§18),
4. include migration logic where required (e.g., ledger schema for PP/Payout lots),
5. preserve historical interpretation (no retroactive recalculation of completed transactions or conversions),
6. use controlled deployment with feature flags for gated capabilities,
7. provide rollback or compensating behavior where technically possible,
8. update the rule/version registries and dashboards.

Changes to conversion commission rate, store price mapping, cashback formula/tiers, budgets, holds, or expiry rules are prospective only and require Phase 3 amendment (and Phase 5 alignment) first.

---

# 22. Phase Boundary

Phase 5.1 defines **technical product behavior**.

It does not define the final implementation technology.

For example:

```text
Rule:
Payment webhook is authoritative.
```

belongs here.

The specific:

```text
framework
database
queue
function runtime
hosting
provider SDK
monitoring stack
```

belongs in Phase 7 onward. Phase 7.1–7.3 must implement the six-ledger architecture (User Reward, Merchant, Platform+Clearing, Tax, PP, Payout Balance), Promo Window state, budget ledgers, escrow/decline jobs, hold maturity jobs, expiry/notice jobs, deletion grace jobs, and partner/store integrations consistent with this phase.

---

# 23. Technical Product Readiness Gate

Phase 5.1 is complete when every MVP-critical product behavior has:

```text
A defined rule
+
A canonical source of truth
+
A state model
+
An enforcement point
+
An audit path
+
A failure behavior
+
A test strategy
```

And for the PP/Payout architecture specifically, all of the following are verified before MVP launch:

* PP Ledger and PP Redemption Reserve with atomic credit + backing;
* Promo Window store keyed by verified pair, immutable dates, first-completion trigger, month-end clamp;
* per-merchant EGP 50,000/month Aura budget and Guardrail D ledgers with atomic reservations and pause/cover-mode resolution;
* transaction-time snapshot of window, config, tender split, and rule versions;
* PP lot/class immutability, spending order, negative balances, and no-cap-forfeiture guards;
* gift escrow (72h) and exact-lot return; donation provisional 7-day decline window (where MVP accrual is legally approved);
* conversion quote integrity and 50% all-in commission versioning;
* Payout Balance Ledger separation, origin-lot holds, KYC/age gates, and Stage 2 feature gates OFF by default;
* Promo inactivity expiry job with ≥30-day notice and non-revenue accounting;
* deletion 30-day grace workflow and legally-gated forfeiture handling;
* reconciliation and partner/store integration contracts (Stage 2 readiness).

---

# 24. MVP Technical Rule Priorities

## P0 — Financial / Security Critical

```text
Identity and verified account states
Age / KYC status gates
Payment and store-event idempotency
Order and transaction state machines
Cashback engine (tiers, card-funded share, risk ceiling)
Promo Window state (start trigger, immutability, snapshot)
Merchant funding resolution, per-merchant Aura budget, Guardrail D
PP Ledger: lots, classes, spend order, backing, negative balances, expiry job
Gift escrow, donation provisional window, conversion finalization/reversal
Payout Balance Ledger (separation, origin lots, holds, provisional states)
Deletion grace and legally-gated forfeiture
Permissions
Risk and anti-abuse controls (window reset, gift rings, self-gift)
Ledger integrity and reconciliation
```

These cannot be knowingly left client-enforced.

Stage-gated items that are P0 **for code readiness but disabled at MVP**: Payout withdrawal rail, Purchased PP, virtual card POS. Their gating itself is P0.

---

## P1 — Marketplace Critical

```text
Activity lifecycle
Eligibility evaluation
Discovery visibility
Search and ranking
Redemption
Engagement and verified follower counts
Notifications (incl. expiry/forfeiture notices)
Merchant dashboard (window counts, roll-offs, budgets, config, cost simulator)
Basic analytics and statements
Random bounded discovery (server selection + hard Date exclusion; §14A `DATE-004`)
Group Events (host entitlement counters, atomic capacity)
C2C listings/transactions (individual-seller snapshot, zero-cashback forcing)
Entitlement counters, subscription resolution, per-use fee lifecycle (§14A `ENTL`)
```

---

## P2 — Advanced

```text
AI
Advertising
Scoring
Advanced personalization
Advanced risk models and ring detection
Advanced campaign systems
Play map games incl. session GPS/voice and sponsored prize obligations (§14A `GAME`)
Supervised Date incl. trusted-contact lifecycle and event-window sharing (§14A `DATE`)
Jobs & tasks escrow and per-hire fees (§14A `JOB`)
```

These can be introduced progressively but must follow the same technical rule framework.

---

# 25. Final Technical Product Model

Aura's technical product behavior is based on:

```text
USER / MERCHANT ACTION
        ↓
SERVER VALIDATION (age, KYC tier, stage gates, status)
        ↓
RULE EVALUATION (versioned)
        ↓
STATE CHANGE (atomic with backing/reservation)
        ↓
DOMAIN EVENT (outbox, idempotent)
        ↓
AUDIT / ANALYTICS
        ↓
DERIVED EXPERIENCES
```

For financial / cashback events:

```text
PAYMENT / STORE RECEIPT
   ↓
VERIFIED EVENT (idempotent)
   ↓
ORDER / TRANSACTION SNAPSHOT
   ↓
COMPLETION
   ↓
PROMO WINDOW START (first qualifying pair only)
   ↓
ELIGIBILITY + FORMULA + RISK CEILING
   ↓
FUNDING RESOLUTION (Aura / merchant / cover / disabled)
   ↓
ATOMIC COMMIT: PP CREDIT + RESERVE DEPOSIT + BUDGET RESERVATION
   ↓
PP LEDGER
   ↓
SETTLEMENT / STATEMENTS / REPORTING
```

For PP spending and gifting conversion:

```text
PP SPEND / GIFT / DONATION
   ↓
SPEND ORDER (Promo → Funded → Purchased), ATOMIC LOT RESERVATION
   ↓
GIFT ESCROW (72h) or DONATION PROVISIONAL (7d)
   ↓
ACCEPT / RELEASE / DAY-7 FINALITY  (decline/timeout restores exact lots)
   ↓
CONVERSION FINALIZATION: 50% all-in commission + net Payout Credit
   ↓
PAYOUT BALANCE LEDGER (EGP, origin lots, holds) + PARTNER SAFEGUARDING MIRROR
   ↓
[STAGE 2] WITHDRAWAL ELIGIBILITY (KYC, holds, min EGP 100, destination)
   ↓
PARTNER PAYOUT / FAILED-RETURN RECONCILIATION
```

For discovery:

```text
CONTENT
   ↓
ELIGIBILITY
   ↓
RISK / MODERATION
   ↓
RANKING (organic, versioned)
   ↓
SPONSORED SEPARATION (if paid)
   ↓
DISCOVERY
```

For AI:

```text
USER QUERY
   ↓
SESSION AUTHORIZATION
   ↓
MERCHANT DATA BOUNDARY
   ↓
MODEL
   ↓
TOOL AUTHORIZATION
   ↓
OPTIONAL CONFIRMATION
   ↓
ACTION
   ↓
AUDIT
```

For advertising:

```text
CAMPAIGN
   ↓
APPROVAL
   ↓
BUDGET AUTHORIZATION
   ↓
DELIVERY (consent/suppression checked)
   ↓
BILLABLE EVENT
   ↓
RECONCILIATION
```

For risk:

```text
EVENT
   ↓
RISK SIGNALS (device, payment, payout, identity, graph, velocity)
   ↓
RULE EVALUATION (versioned)
   ↓
CLEAR / MONITOR / REVIEW / HOLD / BLOCK
   ↓
AUDIT
```

---

# 26. Rule Family Cross-Reference (Phase 5 v3 ↔ Phase 5.1 v2)

| Phase 5 v3 family | Phase 5.1 v2 family / section | Notes |
|---|---|---|
| `TPR` (principles) | §2 `TPR-001`–`010` | Added ledger authority/backing, fail-closed, stage gating |
| `IDT` (identity) | §3 `IDT-001`–`016` | `IDT-010` retired; age/KYC, verified business identity, verified follower, destination binding added |
| `ACTT` | §4 `ACTT-001`–`015` | Seller classification/category snapshot added |
| `COMT` | §5 `COMT-001`–`021` | PP tender split, virtual card POS, delivery split added; chargeback cascade updated |
| `RWDT` (rewards) | §6 `RWDT-001`–`022` | 20K cap and referral rules retired; tiers, funding/backing, no-cap-forfeiture, expiry added |
| `CWR` | §7 `CWRT-001`–`019` | Promo Window record/immutability/snapshot, funding matrix, budgets, cover mode, guardrails |
| `PPR` | §8 `PPT-001`–`032` | PP ledger/lots/spend, backing, gift/donation/conversion, Payout Balance/holds/withdrawal, Purchased PP, deletion/forfeiture, anti-abuse, stage/legal gates |
| `ENGT` | §9 `ENGT-001`–`012` | Verified follower tie-in |
| `DSCT` | §10 `DSCT-001`–`015` | Unchanged behavior |
| `AIAT` | §11 `AIAT-001`–`017` | AI cannot initiate PP/gifting/withdrawal |
| `ADVT` | §12 `ADVT-001`–`015` | Consent suppression explicit |
| `SCRT` | §13 `SCRT-001`–`012` | Referral inputs removed |
| `RSKT` | §14 `RSKT-001`–`028` | Referral rules retired; PP/Payout/gift-ring/window-reset/sanctions/freeze rules added |
| Events/API | §15 | Domain events, logical operations, canonical error codes |
| Invariants | §16 `INV-001`–`014` | Duplicate protection expanded; backing and stage-gate invariants added; entitlement authority (`INV-013`) and session-scoped location consent (`INV-014`) added by Decision #214 |
| `ENT` (entitlements, Phase 5 §16A) | §14A `ENTL-001`–`005` | Server counters, subscription resolution, per-use lifecycle, sponsored exemption, limit-evasion linkage |
| `GAM` (Play, Phase 5 §16A) | §14A `GAME-001`–`007` | Two game classes, creation-vs-participation, prize obligations, session GPS/voice, wagering gate |
| `EVT` (Group Events, Phase 5 §16A) | §14A `EVNT-001`–`002` | Distinct event object, hosting entitlement, presence boundaries |
| `DTE` (Date, Phase 5 §16A) | §14A `DATE-001`–`004` | 18+ gate, trusted-contact lifecycle, event-window sharing, Random exclusion |
| `C2C` (marketplace, Phase 5 §16A) | §14A `C2C-001`–`002` | Individual-seller listing eligibility, zero-cashback snapshot |
| `JOB` (jobs/tasks, Phase 5 §16A) | §14A `JOB-001`–`003` | EGP escrow state machine, per-successful-hire fee trigger, applicant-free rule |

---

# 27. Final Phase 5.1 Position

Aura's technical product rules establish one central principle:

> **The client requests; the platform decides; the domain records; the ledger proves; analytics measures.**

And for the Virtual Items Policy architecture:

> **No PP is created without backing; no PP class is silently changed; no gift becomes money for the sender; conversion is disclosed, versioned, and atomic; Payout Balance is separate and Stage-2 gated; no cap or budget can forfeit already-credited PP.**

This separation ensures that:

* users cannot manipulate rewards, PP balances, conversion, or withdrawals,
* merchants cannot manipulate commercial calculations, budgets, or window state,
* duplicated external events cannot duplicate financial effects,
* historical transactions and conversions remain stable and reproducible,
* paid discovery remains distinguishable,
* AI remains inside authorized boundaries,
* risk controls remain enforceable,
* access entitlements, game sessions, and supervised meetups remain server-decided, session-scoped, and fail-closed,
* stage and legal gates fail closed,
* and future technology changes do not require rewriting the product's fundamental rules.

---

**End of Phase 5.1 — Technical Product Rules (Version 2)**
