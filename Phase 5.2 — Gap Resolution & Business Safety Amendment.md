# Aura — Phase 5.2: Gap Resolution & Business Safety Amendment

**Date:** September 23, 2026
**Document Status:** Locked Specification — Version 1
**Supersedes:** Undefined terms, ambiguous defaults, and business-safety gaps in Phase 1–5.1
**Companion Documents:** Phase 3 — Business Model & Economics; Phase 3.1 — Monetization Architecture & Revenue Sources; Phase 4 — Validation Framework & Success Metrics; Phase 4.1 — Go-to-Market Strategy; Phase 5 v2 — Commercial & Product Rules; Phase 5.1 — Technical Product Rules
**Next Phase:** Phase 6 — User Experience (UX) — Detailed Specification

---

# 1. Amendment Policy

This document is a controlled amendment to the Aura specification set.

It resolves **undefined terms**, **ambiguous defaults**, and **business-safety gaps** that must be locked before Phase 6 (User Experience) and Phase 6.1 (Business Experience) can be written without contradiction.

Where this amendment conflicts with any earlier phase:

```text
Phase 5.2
    >
Phase 1, Phase 2, Phase 2.1, Phase 3, Phase 3.1, Phase 4, Phase 4.1
    >
Phase 5 v2
    >
Phase 5 v1
```

Phase 5.2 does not change the core financial model, the POF tiers, the cashback pool percentage, the referral tier percentages, the platform contribution guardrail, or the five-ledger architecture.

It clarifies, bounds, and protects them.

---

# 2. Gap Resolution Summary

| # | Gap | Resolution |
|:---|:---|:---|
| G1 | "Active Merchant Month" undefined | Defined in Section 3 |
| G2 | Referral link validity and attribution timing undefined | Defined in Section 4 |
| G3 | Cashback monthly cap enforcement timing undefined | Defined in Section 5 |
| G4 | Streak rules contradictory (deferred vs defined) | Resolved in Section 6 |
| G5 | Account closure cashback terms undefined | Defined in Section 7 |
| G6 | Default merchant match rate is 100% (high-risk default) | Changed to 50% in Section 8 |
| G7 | Merchant match change timing undefined | Defined in Section 9 |
| G8 | Business-side cost visibility missing | Added in Section 10 |
| G9 | Validation "meaningful action" conflates engagement and commerce | Resolved in Section 11 |
| G10 | North Star "value-creating" undefined | Defined in Section 12 |
| G11 | Merchant incremental value gate not hard | Hardened in Section 13 |
| G12 | Merchant risk state visibility missing | Added in Section 10 |
| G13 | Financial health visibility for merchants missing | Added in Section 10 |

---

# 3. G1 — Active Merchant Month

## 3.1 Definition

**Active Merchant Month** means a calendar month during which the merchant completes at least one qualifying transaction satisfying:

```text
MNS ≥ EGP 150
AND
Transaction reaches COMPLETED state
AND
Transaction is not refunded
AND
Transaction is not charged back
AND
Transaction is not flagged as fraudulent
```

## 3.2 Clock Rules

The **Active Merchant Month Clock** governs:

- the platform referral match subsidy,
- the merchant's first-3-months commercial protections,
- business-safety transition notices (per-category assignment, Phase 3 v2).

### Rules

```text
1. The clock starts on the merchant's first Active Merchant Month.

2. The clock counts only Active Merchant Months.

3. Calendar months in which the merchant is not active
   do not advance the clock.

4. The clock runs for exactly 3 Active Merchant Months.

5. After the 3rd Active Merchant Month, the merchant
   transitions to its assigned POF tier.

6. The clock does not reset if the merchant disables
   and re-enables referrals.

7. The clock does not reset if the merchant changes
   subscription plans.

8. The clock does not reset if the merchant is suspended
   and later reactivated, provided the suspension was
   not due to fraud.
```

## 3.3 Rationale

The Active Merchant Month Clock exists so that time-limited benefits are granted only to merchants with a track record of activity: the platform referral match subsidy and other temporary first-month protections (now retired in Phase 3 v2 — see BUS-005/FIN-005). The category ladder assigns POF by item category with no time-based discounts; the clock governs the remaining temporary protections and transition notices.

## 3.4 Merchant-Facing Disclosure

The merchant dashboard must display:

```text
Active Merchant Month: 2 of 3
Temporary Protections: Active (see Phase 5 v2 BUS entries)
Transitions: [next active month]
```

This makes the clock visible and prevents surprise.

---

# 4. G2 — Referral Link Validity & Attribution Timing

## 4.1 Referral Link Validity

**Rule REF-021 — Referral Link Validity**

A referral link is valid for:

```text
30 days from first valid click
```

After 30 days, the link expires and no longer creates attribution.

### Re-engagement

If the referred user has not completed a qualifying purchase within the 30-day window, the referrer may generate a new link. The new link creates a new 30-day window.

### Anti-abuse

A referrer may not generate more than:

```text
10 active referral links per 24 hours
```

Additional requests are rate-limited.

## 4.2 Attribution Event

**Rule REF-022 — Attribution Event**

Attribution occurs at the referred user's **first qualifying purchase** satisfying:

```text
MNS ≥ EGP 400
AND
Transaction COMPLETED
AND
Not refunded
AND
Not charged back
AND
Not flagged as fraudulent
```

A click or signup alone does not create attribution.

This protects Aura and the merchant from paying referral compensation for users who never transact.

## 4.3 Attribution Persistence

**Rule REF-023 — Attribution Persistence**

Once attribution is established:

```text
1. The referred user remains attributed to the referrer
   for the monetary window.

2. The monetary window is:
   First 3 eligible purchases
   OR
   90 days from first qualifying purchase
   whichever occurs first.

3. After the monetary window, the referred user
   remains attributed for analytics.

4. After the monetary window, the referred user
   cannot be re-attributed to a new referrer
   for the same merchant.

5. After the monetary window, no additional RC
   or MRM is generated for that user at that merchant.
```

## 4.4 Cross-Merchant Attribution

A referred user may be attributed to different referrers at different merchants. Attribution is merchant-specific.

## 4.5 Rationale

Without a link expiry, a referral link could be reused years later, creating unexpected RC and MRM liability. Without attribution persistence rules, the system could double-pay or allow referral farming across merchants.

The 30-day link window and 3-purchase / 90-day monetary window bound Aura's and the merchant's acquisition cost per referred user.

---

# 5. G3 — Cashback Monthly Cap Enforcement Timing

## 5.1 Rule

**Rule FIN-023 — Cashback Cap Basis**

The EGP 20,000 monthly cashback cap is based on:

```text
Transaction Date
```

not the cashback credit date, not the cashback availability date, and not the cashback spend date.

## 5.2 Pending Cashback Counts

Pending cashback counts toward the cap as soon as it is calculated, not when it becomes AVAILABLE.

## 5.3 Cap Overflow

Cashback that would exceed the cap is:

```text
Forfeited, not deferred.
```

The user receives the maximum cashback permitted by the cap for that calendar month. Excess is not carried forward.

## 5.4 Rationale

If the cap were based on credit date, a user could delay claiming to spread cashback across months, increasing Aura's effective liability. If the cap were based on availability date, a user with many January transactions that settle in February could hit the cap unexpectedly.

Using transaction date makes the cap predictable, bounded, and non-gameable.

## 5.5 User-Facing Disclosure

The user must see:

```text
Monthly cashback used: EGP X of EGP 20,000
Remaining this month: EGP Y
Resets on: [first day of next calendar month]
```

This must be visible in the reward section and at checkout when cashback applies.

---

# 6. G4 — Streak Rules Status

## 6.1 Resolution

The streak rules defined in Phase 5 v2 (STK-004, STK-007, STK-011) are:

```text
DEFINED but NOT ACTIVE for MVP.
```

They are a locked future specification.

## 6.2 MVP Scope

Streaks are **not** an MVP feature.

Phase 6 (User Experience) must **not** include streak UI in the MVP.

Phase 6.1 (Business Experience) must **not** include streak configuration in the MVP.

Phase 7 implementation must **not** include streak logic in the MVP.

## 6.3 Activation Gate

Streaks may only be activated when:

```text
1. The core marketplace loop is validated (Phase 4 gates).
2. Platform transaction contribution guardrail is
   consistently met.
3. A dedicated streak validation experiment demonstrates
   incremental contribution > incremental reward cost.
4. A Phase 5.2 amendment explicitly activates streak rules.
```

## 6.4 Rationale

Streaks add platform-funded cost (0.5% of MNS, capped at EGP 150 per streak) before the core loop is proven. Activating them in MVP would violate the principle that MVP proves the core loop before secondary features.

---

# 7. G5 — Account Closure Cashback Terms

## 7.1 Rule

**Rule FIN-024 — Account Closure & Cashback**

On voluntary account closure:

```text
1. The user's cashback balance enters a 30-day grace period.

2. During the grace period, the user may reactivate
   the account and use the balance.

3. After the grace period, any remaining cashback
   balance is forfeited.

4. Cashback cannot be withdrawn as cash in MVP.

5. Cashback is not transferable to another user.

6. Cashback is not transferable to another account.
```

## 7.2 Involuntary Closure

If the account is closed involuntarily due to fraud, abuse, or violation of terms:

```text
1. The cashback balance is immediately frozen.
2. The balance may be clawed back or forfeited
   according to the applicable risk decision.
3. The user may appeal through the standard dispute process.
```

## 7.3 Legal Retention

Financial records required by law remain retained even after account deletion, consistent with Phase 5 v2 FIN-007.

## 7.4 Disclosure

The account closure terms must be disclosed:

- at signup,
- in the reward terms,
- at the point of closure.

## 7.5 Rationale

Without defined closure terms, users may feel cheated if cashback is forfeited, or Aura may face unbounded liability if cashback is paid out. The 30-day grace period balances user fairness with bounded liability.

---

# 8. G6 — Default Merchant Match Rate

## 8.1 Rule Change

**Rule REF-024 — Default Merchant Match Rate**

The default merchant match rate is changed from:

```text
100% of RC
```

to:

```text
50% of RC
```

## 8.2 Merchant Options

Merchants may select:

```text
50%  (default)
75%
100%
```

## 8.3 Rationale

100% is the most expensive option for the merchant. A merchant who does not understand the setting will pay 100% match by default, increasing their cost and reducing their margin.

This creates a business-safety risk: high default cost → merchant dissatisfaction → churn.

A 50% default:

- keeps merchant cost lower by default,
- makes higher match an opt-in upgrade,
- allows merchants to scale match as they see referral value,
- reduces the risk of merchant churn due to unexpected referral costs.

## 8.4 Migration

Existing merchants with 100% match retain 100% until they explicitly change it.

New merchants default to 50%.

## 8.5 Disclosure

The merchant must see at configuration:

```text
Merchant Match: 50% (default)
Estimated cost per referral transaction: EGP X
Estimated monthly referral cost at current volume: EGP Y
```

---

# 9. G7 — Merchant Match Change Timing

## 9.1 Rule

**Rule REF-025 — Match Rate Change Timing**

A merchant match rate change applies to:

```text
Future qualifying transactions only.
```

Historical transactions retain the match rate in effect at the time of the transaction.

## 9.2 Scope

Changes apply to all users, including already-attributed ones, for future transactions.

## 9.3 Rule Version Snapshot

Each transaction stores the merchant match rate version in effect at the time of the transaction.

## 9.4 Rationale

Retroactive changes would break financial integrity and violate the price historical integrity rule (COMT-017). The transaction snapshot must always reflect the terms in effect when the transaction was created.

---

# 10. G8 & G12 & G13 — Business-Side Cost & Risk Visibility

## 10.1 Merchant Profitability Dashboard

**New requirement for Phase 6.1.**

Every merchant dashboard must include a **Profitability** section showing:

```text
Gross Sales through Aura
− POF
− VAT
− Gateway Fee
− Merchant Referral Match
− Subscription
− Advertising
− AI Add-on
= Net Revenue through Aura

Aura-attributed New Customers
Repeat Customers
Estimated Incremental Gross Profit
Aura ROI
```

## 10.2 Referral Cost Calculator

Before a merchant enables referrals, the system must show:

```text
Estimated RC per transaction (based on current tier mix)
Estimated MRM per transaction
Total referral cost per transaction
Impact on margin
```

## 10.3 Cashback Impact Simulator

Before publishing an activity, the system must show the merchant:

```text
Estimated cashback per transaction
Estimated total cashback cost at expected volume
Impact on margin
```

Even though cashback is funded from POF, the merchant should understand the total cost of the transaction.

## 10.4 POF Tier Progression Visibility

The merchant dashboard must show:

```text
Current POF tier
Current monthly GMV
GMV required for next tier
Months at current GMV level
Estimated annual savings from tier progression
```

## 10.5 Subscription ROI Visibility

For merchants on Growth, Scale, or Enterprise plans:

```text
Subscription cost
POF discount savings
Feature value (analytics, AI, etc.)
Net benefit
```

## 10.6 AI Usage Dashboard

For merchants with AI plans:

```text
Sessions included
Sessions used
Overage (if any)
Session outcomes
Escalation rate
Conversion from AI interactions
```

## 10.7 Ad Campaign Performance Dashboard

For merchants running campaigns:

```text
Spend
Impressions
Clicks
Conversions
Attributed revenue
ROI
Budget remaining
```

## 10.8 Risk State Visibility

**Rule RSKT-021 — Merchant Risk State Visibility**

Merchants must be able to see their current risk state:

```text
CLEAR
MONITOR
REVIEW
HELD
BLOCKED
```

And any required actions.

This prevents surprises and reduces support burden.

## 10.9 Financial Health Dashboard

**Rule FIN-025 — Merchant Financial Health Dashboard**

Merchants must see:

```text
Outstanding settlements
Pending refunds
Chargebacks
Disputes
Net position
```

This is required for financial trust.

## 10.10 Rationale

A merchant who cannot see ROI will churn. A merchant who cannot see costs will feel cheated. A merchant who cannot see risk state will be surprised. A merchant who cannot see financial position will not trust the platform.

These visibility requirements are not optional features. They are business-safety requirements.

---

# 11. G9 — Validation: Engagement vs Commercial Action

## 11.1 Resolution

Phase 4's "meaningful action" is split into two categories.

### Engagement Actions

```text
Save
Share
Business View
Like
Comment
Follow
```

### Commercial Actions

```text
Claim
Book
Reserve
Purchase
```

## 11.2 Funnel Impact

Only **commercial actions** count toward the discovery-to-transaction funnel.

Engagement actions are tracked separately and may inform discovery ranking and retention analysis, but they do not substitute for commercial validation.

## 11.3 Rationale

If engagement actions count toward the commercial funnel, a marketplace with high engagement but low commerce could appear validated when it is not.

Separating them ensures the validation framework measures what actually matters: commerce.

---

# 12. G10 — North Star "Value-Creating" Definition

## 12.1 Rule

**Rule VAL-011 — Value-Creating Transaction Definition**

A transaction is **value-creating** for the North Star Metric only when:

```text
MNS ≥ EGP 150
AND
PTC_Final ≥ category_floor_rate × MNS (per-category floor table, Phase 3 §2.3)
AND
Transaction is COMPLETED
AND
Transaction is not refunded
AND
Transaction is not charged back
AND
Transaction is not flagged as fraudulent
```

## 12.2 Rationale

Without this definition, the North Star could count transactions that are economically invalid, artificially incentivized, or fraudulent. This would make the metric misleading.

---

# 13. G11 — Merchant Incremental Value Gate

## 13.1 Rule

**Rule VAL-012 — Merchant Incremental Value Gate**

At Phase 4 Stage 4 (Economic Validation), the following must hold for the majority of sufficiently active pilot merchants:

```text
Merchant Incremental Gross Profit
    >
Merchant Aura Economic Cost
```

Where:

```text
Merchant Aura Economic Cost =
    POF
  + Merchant Referral Match
  + Gateway Cost (where relevant)
  + Promotion Spend
  + Subscription
  + Other directly attributable Aura costs
```

## 13.2 Gate Status

This is a **hard gate**.

If it fails for the majority of merchants, the marketplace is not commercially validated — regardless of platform contribution.

## 13.3 Rationale

A marketplace can be platform-profitable while being merchant-unprofitable. That is not sustainable. The merchant must see positive incremental value, or the marketplace will churn.

---

# 14. Updated Rule Families

## 14.1 New Rules Added

| Rule | Family | Statement |
|:---|:---|:---|
| REF-021 | Referral | Referral link valid 30 days from first click |
| REF-022 | Referral | Attribution occurs at first qualifying purchase |
| REF-023 | Referral | Attribution persistence and re-attribution rules |
| REF-024 | Referral | Default merchant match changed to 50% |
| REF-025 | Referral | Match rate change timing |
| FIN-023 | Financial | Cashback monthly cap based on transaction date |
| FIN-024 | Financial | Account closure cashback terms |
| FIN-025 | Financial | Merchant financial health dashboard |
| RSKT-021 | Risk | Merchant risk state visibility |
| VAL-011 | Validation | Value-creating transaction definition |
| VAL-012 | Validation | Merchant incremental value gate |

## 14.2 Updated Rules

| Rule | Change |
|:---|:---|
| BUS-009 | Default merchant match changed from 100% to 50% |
| BUS-010 | Platform subsidy clock tied to Active Merchant Month |
| BUS-006 | Welcome rate clock tied to Active Merchant Month |
| REF-002 | Attribution window clarified with link validity |
| REF-010 | Merchant match default changed |

## 14.3 Deferred Rules

| Rule | Status |
|:---|:---|
| STK-004 | Defined but not active for MVP |
| STK-007 | Defined but not active for MVP |
| STK-011 | Defined but not active for MVP |

---

# 15. Updated Deprecation Log

| Rule | Status | Reason |
|:---|:---|:---|
| Default merchant match 100% | DEPRECATED | Replaced by 50% default |
| Calendar-month-based active merchant clock | RETAINED — governs referral subsidy & first-3-month protections (Phase 3 v2 removed the welcome rate axis) |
| Welcome-rate-driven clock axis | DEPRECATED — welcome rate retired in Phase 3 v2 (category ladder) |
| "Active posts → map presence" (early draft) | REPLACED — 24h-active sole mechanism; follow-persistence added; live location streams only while app open (Phase 8, Phase 3 §33) |
| Attribution at click or signup | DEPRECATED | Replaced by attribution at first qualifying purchase |
| Streak as MVP feature | DEPRECATED | Deferred to post-validation |
| Undefined cashback cap basis | DEPRECATED | Replaced by transaction-date basis |
| Undefined account closure terms | DEPRECATED | Replaced by 30-day grace period |

---

# 16. Commercial Guardrail Confirmation

Phase 5.2 does **not** change:

```text
POF schedule: category ladder C1 (8.5%) → C11 (2.5%); business multiplier 1.00 / individual 0.70 (Phase 3 §3)
No welcome rate; no volume-tier system
Cashback pool: 45% of POF
Cashback eligibility: MNS ≥ EGP 150
Cashback per-transaction cap: EGP 100,000 eligible MNS (tiered CEM, Phase 3 §2.4)
Cashback monthly cap: EGP 20,000 per user
Referral tiers: 5% / 10% / 15% of UCB
Referral window: first 3 purchases OR 90 days
Merchant match options: 50% / 75% / 100%
Platform subsidy: min(MRM × 25%, EGP 500) for first 3 Active Merchant Months
Performance bonus: max 6% of RC
Crew bonus: max 2% of RC
Crew leader bonus: max 1% of RC
Combined bonus ceiling: 9% of RC
Platform contribution floor: per-category floor table (Phase 3 §2.3)
```

All financial invariants remain intact.

---

# 17. Impact on Phase 6

Phase 6 (User Experience) must now reflect:

```text
1. Cashback monthly cap visible at checkout and in rewards.
2. Referral link validity visible to referrers.
3. Referral attribution explained to referred users.
4. Account closure cashback terms disclosed.
5. No streak UI in MVP.
6. Commercial actions separated from engagement
   in analytics.
```

# 18. Impact on Phase 6.1

Phase 6.1 (Business Experience) must now reflect:

```text
1. Active Merchant Month clock visible.
2. Welcome rate and subsidy status visible.
3. Default merchant match is 50%, with upgrade path.
4. Referral cost calculator before enablement.
5. Cashback impact simulator before activity publish.
6. POF tier progression visibility.
7. Subscription ROI visibility.
8. AI usage dashboard.
9. Ad campaign performance dashboard.
10. Risk state visibility.
11. Financial health dashboard.
12. Profitability dashboard.
```

---

# 19. Phase 5.2 Governance

The authoritative rule family structure is now:

```text
21 original Phase 5 v1 families
+ MON (Phase 5 v2)
= 22 families

Phase 5.2 does not add a new family.

It adds rules within existing families:
REF, FIN, RSKT, VAL, BUS
```

The precedence order remains:

1. Regulatory & Legal
2. Financial Integrity
3. Risk & Abuse
4. Data & Privacy
5. Commerce
6. Monetization & Billing
7. Reward & Referral
8. Discovery, Engagement, Social
9. Advertising & Promotion
10. Meta-Rules

---

# 20. Final Phase 5.2 Position

Phase 5.2 resolves the undefined terms and ambiguous defaults that would have created implementation ambiguity, financial risk, or merchant churn.

The core principle is:

> **Lock the rules that affect money, liability, and merchant trust before designing the experience that exposes them.**

With Phase 5.2 complete, the Aura specification is ready for:

```text
Phase 6 — User Experience (UX) — Detailed Specification
Phase 6.1 — Business Experience (UX) — Detailed Specification
```

---

**End of Phase 5.2 — Gap Resolution & Business Safety Amendment**
