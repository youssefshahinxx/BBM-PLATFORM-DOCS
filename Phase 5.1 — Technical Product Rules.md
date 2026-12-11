# Aura — Phase 5.1: Technical Product Rules

**Date:** September 23, 2026
**Document Status:** Locked Specification
**Parent Document:** Phase 5 — Commercial & Product Rules
**Related Documents:** Phase 1 — Product Strategy & Technical Definition; Phase 2.1 — Product Definition, Validation & Specification; Phase 3 — Business Model & Economics; Phase 3.1 — Monetization Architecture & Revenue Sources; Phase 4 — Validation Framework & Success Metrics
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

---

# 2. Technical Rule Principles

## TPR-001 — Server Authority

Business-critical rules must be enforced by trusted backend logic.

Client applications may request actions but may not independently determine authoritative financial, reward, permission, risk, or state outcomes.

---

## TPR-002 — Deterministic Results

The same valid input state must produce the same authoritative result.

Rules must not depend on client-local time, client-calculated monetary values, or non-versioned business logic.

---

## TPR-003 — Atomic State Changes

Related state changes must be committed atomically where consistency requires them.

Example:

```text
Payment confirmed
+
Transaction created
+
Reward allocation
+
Ledger entries
+
Analytics reference
```

must not leave the system in an impossible partial state.

---

## TPR-004 — Idempotent External Events

External events may be received more than once.

Processing the same event multiple times must not create duplicate financial or business effects.

---

## TPR-005 — Immutable Financial Facts

Once a transaction, reward, referral reward, or financial event becomes authoritative, its historical record is immutable.

Corrections create new compensating events.

---

## TPR-006 — Rule Versioning

Any behavior that affects a historical calculation must be versioned.

A later rule change must not silently recalculate historical transactions using the new rule.

---

## TPR-007 — Time Source

Server time is authoritative for:

* expiry,
* attribution windows,
* subscriptions,
* rate limits,
* reward periods,
* campaign budgets,
* and scheduled actions.

---

## TPR-008 — Auditability

Every material rule-enforced action must be attributable to:

* actor,
* timestamp,
* object,
* previous state,
* new state,
* and relevant rule/version.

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

Example:

```text
ACTIVE
SUSPENDED
DEACTIVATED
PENDING
```

Business logic must not infer account status from missing records.

---

## IDT-010 — Referrer Qualification

**Statement:** Referrer eligibility is created by a qualifying backend transaction event.

A user becomes referral-eligible only after satisfying the Phase 3 qualification rule.

---

## IDT-011 — Duplicate Account Detection

**Statement:** Risk systems may assign a duplicate-account risk state without automatically merging accounts solely from one signal.

Multiple signals may be combined for enforcement.

---

## IDT-012 — Identity Audit Trail

Changes to:

* merchant ownership,
* merchant type,
* staff roles,
* account status,
* settlement identity,

must create an audit record.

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
* lifecycle information.

---

## ACTT-005 — Activity Versioning

Published activities are versioned.

A new materially different commercial version must not silently modify the historical version attached to an existing transaction.

---

## ACTT-006 — Immutable Transaction Snapshot

When an activity contributes to an order or transaction, its relevant commercial terms are copied into the transaction snapshot.

Historical transactions must not read current activity pricing.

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

---

## COMT-003 — MNS Authority

MNS is calculated server-side.

The client may display a calculated estimate but cannot submit an authoritative MNS.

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
* applicable fees,
* applicable taxes,
* payment method,
* relevant activity version.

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

Each payment provider event must be uniquely identifiable.

A duplicate event must produce no additional transaction or reward.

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
FAILED
REFUNDED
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

Invalid state transitions are rejected.

---

## COMT-010 — Completion Authority

A transaction becomes `COMPLETED` only when the configured fulfillment condition is satisfied.

The exact condition depends on:

* purchase,
* booking,
* reservation,
* claim/redemption flow.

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

A refund request must generate one authoritative refund event.

Repeated refund requests for the same refundable amount must not produce duplicate refunds.

---

## COMT-014 — Partial Refund Allocation

Partial refunds proportionally adjust the affected transaction components according to the Phase 3 calculation model.

---

## COMT-015 — Chargeback Processing

Chargeback events create a separate financial adjustment rather than mutating the original payment record.

---

## COMT-016 — Gateway Cost Reconciliation

Gateway costs are recorded from provider data and reconciled separately from Aura revenue.

---

## COMT-017 — Price Historical Integrity

An existing order always uses the commercial terms captured when the order was created.

---

## COMT-018 — Transaction Testing Isolation

Internal/test transactions must be explicitly marked and must not enter normal GMV, reward, referral, or revenue metrics.

---

# 6. Reward Rules (`RWDT`)

## RWDT-001 — Reward Engine Authority

Reward amounts are calculated only by the backend reward engine.

---

## RWDT-002 — Cashback Eligibility

A transaction is cashback-eligible only when:

```text
MNS ≥ EGP 150
```

---

## RWDT-003 — Cashback Base Cap

The cashback calculation uses:

```text
CEM = min(MNS, EGP 100,000)
```

---

## RWDT-004 — Cashback Formula

```text
UCB =
CEM
×
effective_pof_rate
×
45%
```

---

## RWDT-005 — Monthly Cashback Cap

A user's final credited cashback cannot exceed:

```text
EGP 20,000
```

within one calendar month.

---

## RWDT-006 — Cashback Availability State

Cashback follows:

```text
PENDING
→ AVAILABLE
→ SPENT
```

Alternative:

```text
PENDING
→ REVERSED
```

---

## RWDT-007 — Cashback Timing

Cashback becomes `AVAILABLE` only after the underlying transaction reaches the required eligible completion state and passes applicable risk checks.

---

## RWDT-008 — Reward Transaction Link

Every cashback credit references the transaction that generated it.

---

## RWDT-009 — Cashback Spend Atomicity

Cashback spending must atomically reserve/debit the available balance.

Concurrent checkouts must not spend the same balance twice.

---

## RWDT-010 — Negative Balance

Where a valid clawback exceeds available reward balance, the system may create a negative reward balance subject to Phase 5 commercial rules.

---

## RWDT-011 — Referral Allocation

Referral commission is calculated from the final UCB pool:

```text
RC = UCB_Final × rc_rate
```

---

## RWDT-012 — Purchaser Cashback After Referral

```text
UCBIR = UCB_Final − RC
```

The referral must not create an additional cashback pool.

---

## RWDT-013 — Merchant Match

```text
MRM = RC × merchant_match_rate
```

where the merchant match rate is:

```text
50%
75%
100%
```

---

## RWDT-014 — Platform Subsidy

During the first three active merchant months:

```text
Platform Subsidy =
min(MRM × 25%, EGP 500)
```

From month four:

```text
Platform Subsidy = 0
```

---

## RWDT-015 — Reward Reversal

A reversed transaction must generate compensating reward entries.

Original reward entries remain immutable.

---

## RWDT-016 — Reward Rule Version

Each reward transaction stores the rule version used for its calculation.

---

## RWDT-017 — Reward Cap Enforcement

Client applications may display remaining cashback capacity but may not determine eligibility or remaining allowance authoritatively.

---

# 7. Engagement Rules (`ENGT`)

## ENGT-001 — Save Idempotency

A user may save an activity once.

Repeated save requests do not create duplicate save relationships.

---

## ENGT-002 — Save Toggle

Unsave removes the active relationship without deleting historical engagement events where analytics requires them.

---

## ENGT-003 — Follow Idempotency

A user may follow a merchant once.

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

A share event is not treated as proof of an external successful click.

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

# 8. Discovery Rules (`DSCT`)

## DSCT-001 — Discovery Source Integrity

Only content eligible for discovery may enter discovery indexes.

Archived, suspended, deleted-from-publication, or prohibited content is excluded.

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

# 9. AI Rules (`AIAT`)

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

AI cannot independently finalize a financial transaction merely from conversational intent.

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

The system must block or restrict additional AI usage when the merchant reaches the configured usage limit.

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

# 10. Advertising Rules (`ADVT`)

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

Users who are not eligible for a promotional communication must not be included in the delivery audience.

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

# 11. Scoring Rules (`SCRT`)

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
* referrals,
* social participation,
* repeat activity.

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

# 12. Risk & Abuse Rules (`RSKT`)

## RSKT-001 — Risk Decision Authority

Risk decisions affecting transactions, rewards, accounts, or campaigns are authoritative only when generated by approved backend risk logic or authorized operations.

---

## RSKT-002 — Risk State

Objects may have explicit risk states independent of their commercial state.

Example:

```text
CLEAR
MONITOR
REVIEW
HELD
BLOCKED
```

---

## RSKT-003 — Self-Referral Protection

A referral relationship is rejected where the platform detects a prohibited self-referral condition.

---

## RSKT-004 — Circular Referral Protection

Circular referral structures are blocked.

---

## RSKT-005 — Duplicate Referral Attribution

One transaction cannot generate referral compensation for more than one active referrer.

---

## RSKT-006 — Referral Window Enforcement

The backend must enforce:

```text
First 3 eligible purchases
OR
90 days
```

whichever occurs first.

Client timestamps cannot extend the window.

---

## RSKT-007 — Referral Tier Integrity

Referral tier counts use only valid successful referrals.

Refunded, fraudulent, or reversed referrals cannot increase progression.

---

## RSKT-008 — Cashback Velocity Monitoring

High transaction velocity may trigger risk review.

Risk logic may temporarily delay reward availability.

---

## RSKT-009 — Claim Abuse

Repeated claims from the same user/device/payment context may trigger throttling or investigation.

---

## RSKT-010 — Account Linking Risk

Risk systems may consider:

* device relationships,
* payment relationships,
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
* referral generation,
* claims,
* payment initiation,
* redemption.

---

## RSKT-012 — Bot Resistance

Public endpoints must support automated-abuse detection and throttling.

---

## RSKT-013 — Reward Farming

Patterns indicating artificial generation of:

* cashback,
* referrals,
* streaks,
* claims,
* engagement,

must be eligible for risk review.

---

## RSKT-014 — Campaign Abuse

Advertising campaigns exhibiting abnormal delivery or interaction patterns may be paused automatically.

---

## RSKT-015 — Risk Hold

A risk hold prevents the affected operation from becoming final where the rule requires additional review.

---

## RSKT-016 — Financial Hold Separation

A risk hold must not rewrite the underlying financial event.

It changes the settlement/reward availability state.

---

## RSKT-017 — Reversible Enforcement

Where possible, temporary risk actions should be reversible without destroying the underlying records.

---

## RSKT-018 — Risk Evidence

A risk decision must reference the signals or rule version responsible for the decision.

---

## RSKT-019 — Manual Override

Authorized Operations/Risk staff may override an automated risk decision only through a logged action.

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

# 13. Cross-System Technical Invariants

## INV-001 — One Source of Truth

Each authoritative fact must have one canonical source.

Examples:

```text
Payment State
→ Payment Domain

Transaction State
→ Commerce Domain

Reward Balance
→ Reward Ledger

Merchant Permission
→ Authorization System

Campaign Budget
→ Campaign Billing System
```

Other systems consume derived data rather than independently rewriting the fact.

---

## INV-002 — No Client Authority

The client must never be authoritative for:

* financial calculation,
* reward amount,
* payment success,
* merchant permissions,
* risk clearance,
* campaign budget,
* score calculation.

---

## INV-003 — Historical Snapshot

Commercially relevant transaction values are snapshotted at transaction creation.

---

## INV-004 — Event Correlation

Every cross-domain event must carry a correlation/reference identifier sufficient to trace its origin.

---

## INV-005 — Duplicate Protection

The system must prevent duplicate creation of:

* payments,
* orders,
* transactions,
* rewards,
* referrals,
* redemptions,
* campaign charges.

---

## INV-006 — Atomic Financial Effects

Financial side effects related to one authoritative transaction must either all succeed or leave a recoverable, explicitly pending state.

---

## INV-007 — Compensation Over Mutation

Corrections to financial or scoring records use compensating events where required.

---

## INV-008 — Version Compatibility

Each event carries the rule/model version required to interpret its result.

---

## INV-009 — Soft Deletion

Business-critical domain objects must generally use archive/deactivation rather than destructive deletion when historical references exist.

---

## INV-010 — Auditability

Any operation capable of materially affecting:

* money,
* permissions,
* visibility,
* rewards,
* risk status,
* or merchant configuration

must be auditable.

---

# 14. Technical Product Rule Testing

Every backend-enforced rule must have automated tests covering at least:

### Positive Case

Valid input succeeds.

### Negative Case

Invalid input fails.

### Boundary Case

Minimum/maximum condition behaves correctly.

### Repeat Case

Duplicate request does not duplicate effects.

### Concurrency Case

Concurrent requests do not violate the rule.

### Reversal Case

Refund/reversal restores or adjusts the correct economic state.

### Permission Case

Unauthorized actor cannot bypass the rule.

---

# 15. Rule Test Categories

| Category    | Required Test                                  |
| :---------- | :--------------------------------------------- |
| Identity    | Duplicate identity / unauthorized access       |
| Activity    | Lifecycle / eligibility / claim limits         |
| Commerce    | Price snapshot / payment / refund              |
| Reward      | Cashback caps / referral allocation / clawback |
| Engagement  | Idempotency / rate limits                      |
| Discovery   | Visibility / ranking eligibility               |
| AI          | Data isolation / tool authorization            |
| Advertising | Budget / frequency / sponsorship               |
| Scoring     | Version / invalid-event exclusion              |
| Risk        | abuse detection / holds / overrides            |

---

# 16. Technical Failure Handling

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

---

# 17. Observability Requirements

Technical enforcement must produce sufficient telemetry to answer:

* Which rule executed?
* Which version executed?
* Which object triggered it?
* What was the previous state?
* What became the new state?
* Did the rule succeed?
* Did it fail?
* Was it retried?
* Was it overridden?

---

# 18. Technical Rule Change Control

Technical rules affecting production behavior must:

1. receive a version,
2. identify dependencies,
3. include automated tests,
4. include migration logic where required,
5. preserve historical interpretation,
6. use controlled deployment,
7. provide rollback or compensating behavior where technically possible.

---

# 19. Phase Boundary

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

belongs in Phase 7 onward.

---

# 20. Technical Product Readiness Gate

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

---

# 21. MVP Technical Rule Priorities

## P0 — Financial / Security Critical

```text
Identity
Payment
Order
Transaction
Reward
Referral
Permissions
Risk
Ledger integrity
```

These cannot be knowingly left client-enforced.

---

## P1 — Marketplace Critical

```text
Activity lifecycle
Eligibility
Discovery visibility
Search
Redemption
Engagement
Notifications
Basic analytics
```

---

## P2 — Advanced

```text
AI
Advertising
Scoring
Advanced personalization
Advanced risk models
Advanced campaign systems
```

These can be introduced progressively but must follow the same technical rule framework.

---

# 22. Final Technical Product Model

Aura's technical product behavior is based on:

```text
USER / MERCHANT ACTION
        ↓
SERVER VALIDATION
        ↓
RULE EVALUATION
        ↓
STATE CHANGE
        ↓
DOMAIN EVENT
        ↓
AUDIT / ANALYTICS
        ↓
DERIVED EXPERIENCES
```

For financial events:

```text
PAYMENT
   ↓
VERIFIED EVENT
   ↓
ORDER / TRANSACTION
   ↓
FINANCIAL CALCULATION
   ↓
REWARD / REFERRAL
   ↓
LEDGER
   ↓
SETTLEMENT / REPORTING
```

For discovery:

```text
CONTENT
   ↓
ELIGIBILITY
   ↓
RISK / MODERATION
   ↓
RANKING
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
DELIVERY
   ↓
BILLABLE EVENT
   ↓
RECONCILIATION
```

For risk:

```text
EVENT
   ↓
RISK SIGNALS
   ↓
RULE EVALUATION
   ↓
CLEAR / REVIEW / HOLD / BLOCK
   ↓
AUDIT
```

---

# 23. Final Phase 5.1 Position

Aura's technical product rules establish one central principle:

> **The client requests; the platform decides; the domain records; the ledger proves; analytics measures.**

This separation ensures that:

* users cannot manipulate rewards,
* merchants cannot manipulate commercial calculations,
* duplicated external events cannot duplicate financial effects,
* historical transactions remain stable,
* paid discovery remains distinguishable,
* AI remains inside authorized boundaries,
* risk controls remain enforceable,
* and future technology changes do not require rewriting the product's fundamental rules.

---

**End of Phase 5.1 — Technical Product Rules**
