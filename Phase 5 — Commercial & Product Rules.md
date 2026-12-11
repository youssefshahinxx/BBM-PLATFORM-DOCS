# Aura — Phase 5: Commercial & Product Rules — v2 Amendment

**Date:** September 22, 2026
**Document Status:** Locked Specification — Version 2
**Supersedes:** Conflicting financial, referral, advertising, AI-commercial, and regulatory rules in Phase 5 v1
**Companion Documents:** Phase 1 — Product Strategy; Phase 2.1 — Problem Validation; Phase 3 — Business Model & Economics; Phase 3.1 — Monetization Architecture & Revenue Sources; Phase 4 — Validation Framework

---

# 1. Amendment Policy

This document is a controlled amendment to the original Phase 5 rulebook.

All Phase 5 v1 rules not explicitly replaced, deprecated, or supplemented below remain unchanged.

Where this amendment conflicts with Phase 5 v1:

```text
Phase 5 v2
    >
Phase 5 v1
```

This amendment also aligns Phase 5 with the revised Phase 3 economics.

The rulebook now contains **22 rule families**, adding:

```text
MON — Monetization Rules
```

The new family separates commercial entitlement, billing, pricing, and monetization behavior from ordinary business rules.

---

# 2. Updated Rule Precedence

When rules conflict, the following precedence applies:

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

No monetization mechanism may override a higher-precedence rule.

In particular:

```text
Revenue optimization
    never overrides
Financial Integrity

Commercial targeting
    never overrides
Data & Privacy

Paid ranking
    never overrides
Organic ranking integrity
```

---

# 3. Updated Business Rules

## BUS-005 — POF Assignment by Category — v2

**Statement:** The POF is assigned according to Phase 3: the transaction's rate = `category_rate × seller_multiplier` (category ladder C1–C11, per listed item, Phase 3 §3; multiplier 1.00 for businesses, 0.70 for verified individually listed items, Phase 3 §3.3).

**Scope:** All merchants.

**Enforcement:** Backend + Ops.

**Trigger:** Onboarding (category assignment) + per-transaction determination.

**Exceptions:** None.

**Violation:** Invalid rate assignment is rejected.

**Trace:** Phase 3 v2 (category ladder).

---

## BUS-006 — [DELETED — superseded by Phase 3 v2 category ladder]

The new-merchant welcome rate (9.5% for 3 active months) was retired in Phase 3 v2 and replaced by the category ladder (Phase 3 §3.1). See BUS-005.

---

## BUS-007 — Merchant Subscription Pricing — v2

**Statement:** Merchant subscriptions provide tools, analytics, and capability tier access (Phase 3.1 §5); **they do not change POF in any way** — there is no subscription discount axis in the rate model (Phase 3 v2, Phase 3 §4).

**Scope:** Subscribed merchants.

**Enforcement:** Backend + Billing.

**Trigger:** Transaction calculation.

**Violation:** Effective rate recalculation is rejected; subscriptions never alter the category rate.

---

## BUS-008 — Merchant Referral Toggle — v2

**Statement:** Disabling referral prevents new referral attribution while already-attributed users retain only the remaining monetary referral window.

**Scope:** All merchants.

**Enforcement:** Backend + UI.

**Trigger:** Merchant setting change.

**Exceptions:** Existing qualifying transactions already inside the attribution window remain eligible.

**Violation:** New attribution is blocked.

---

## BUS-009 — Merchant Referral Match — v2

**Statement:** Merchants choose a referral-match rate of 50%, 75%, or 100% of RC.

**Default:** 100%.

**Scope:** Referral-enabled merchants.

**Enforcement:** Backend + UI.

**Trigger:** Merchant configuration.

**Exceptions:** None.

**Violation:** Invalid rate is rejected.

**Trace:** Phase 3 revised referral architecture.

---

## BUS-010 — Platform Referral Subsidy — v2

**Statement:** During the first three active merchant months, Aura subsidizes 25% of MRM up to EGP 500 per qualifying transaction; from month four onward, the merchant funds the full MRM.

**Scope:** Referral-enabled merchants.

**Enforcement:** Backend.

**Trigger:** Qualifying referral transaction.

**Exceptions:** None.

**Violation:** Subsidy recalculated.

---

## BUS-014 — Merchant Financial Transparency — v2

**Statement:** Merchants receive a transaction-level breakdown of MNS, POF, applicable VAT, gateway charges, merchant referral match, platform subsidy where applicable, refunds, and settlement.

**Scope:** All merchants.

**Enforcement:** UI + Analytics.

**Trigger:** Transaction or settlement view.

**Violation:** Transaction remains incomplete until required financial fields are available.

---

# 4. Updated Identity / Referral Progression

## IDN-009 — Referral Tier Measurement — v2

**Statement:** Referral tier progression is calculated from successful referrals within the trailing 12-month period for each merchant.

**Scope:** All referrers.

**Enforcement:** Backend.

**Trigger:** Referral completion and monthly tier recalculation.

**Exceptions:** None.

**Violation:** Tier recalculated.

---

# 5. Updated Commerce Rules

## COM-004 — Payment Source of Truth — v2

**Statement:** A verified webhook or API event from the contracted payment provider is the source of truth for payment confirmation.

**Scope:** All payments.

**Enforcement:** Backend.

**Trigger:** Provider payment event.

**Exceptions:** None.

**Violation:** Transaction remains unpaid.

**Trace:** Payment infrastructure abstraction.

This rule is intentionally payment-provider agnostic; it is not permanently coupled to Paymob.

---

## COM-007 — Gateway Fee — v2

**Statement:** Gateway fees are calculated using the actual contracted provider fee for the payment method; any example rate shown in UI is indicative only.

**Scope:** All payments.

**Enforcement:** Backend + UI.

**Trigger:** Payment creation and settlement reconciliation.

**Violation:** Provider-reconciled amount replaces estimate.

---

## COM-008 — VAT — v2

**Statement:** VAT is calculated using the legally applicable VAT treatment for Aura's service and current tax classification; 14% is the current standard-model assumption.

**Scope:** Taxable Aura charges.

**Enforcement:** Backend + Compliance.

**Trigger:** Charge calculation.

**Exceptions:** Tax treatment may differ where a specific legal exemption, rate, or classification applies.

**Violation:** Transaction held for tax correction.

---

## COM-011 — Cashback Cap Disclosure — v2

**Statement:** Where a cashback cap applies, the applicable limitation must be disclosed in the user-facing cashback terms.

**Scope:** All cashback-eligible transactions.

**Enforcement:** UI + Backend.

**Trigger:** Activity publication and checkout.

**Violation:** Activity cannot be published without compliant reward terms.

---

## COM-013 — Redemption Expiration — v2

**Statement:** Paid orders may have an expiry or fulfillment window only where the merchant's published terms clearly state it and the resulting refund/consumer-rights treatment is legally compliant.

**Scope:** Orders requiring redemption or fulfillment.

**Enforcement:** Backend + Merchant Policy.

**Trigger:** Order creation and expiry.

**Exceptions:** Service-specific policies may define different valid windows.

**Violation:** Order remains under the applicable published refund/fulfillment policy.

**Removed:** The previous automatic 90% refund rule is deprecated.

---

# 6. Updated Financial Rules

## FIN-001 — Canonical Transaction Formula — v2

**Statement:**

```text
MNS = Gross Sale − Merchant Discount

effective_pof_rate = category_rate × seller_multiplier   (seller_multiplier: 1.00 business, 0.70 individual)

POF = MNS × effective_pof_rate

CEM = min(MNS, EGP 100,000)

UCB =
    CEM × effective_pof_rate × 45%

UCB_Final =
    min(UCB, user's remaining monthly cashback allowance)

RC =
    UCB_Final × rc_rate

UCBIR =
    UCB_Final − RC

MRM =
    RC × merchant_match_rate

Platform Referral Subsidy =
    min(MRM × 25%, EGP 500)
    during first 3 active merchant months

Platform Referral Subsidy =
    0
    from month 4 onward
```

**Scope:** All eligible transactions.

**Enforcement:** Backend.

**Violation:** Transaction calculation rejected.

---

## FIN-005 — POF Bounds — v2

**Statement:** Effective POF = `category_rate × seller_multiplier` (Phase 3 v2, Phase 3 §3). Category rates range from 8.5% (C1 / C2) to 2.5% (C11); per-category Guardrail A floors (4.25% → 1.25% of MNS) per Phase 3 §2.3. No volume-tier system, welcome rate, or subscription discount may apply.

---

## FIN-006 — Cashback Allocation — v2

**Statement:** Cashback allocation equals 45% of POF applied to cashback-eligible MNS, subject to transaction and monthly caps.

```text
Cashback eligible MNS:
≤ EGP 100,000 / transaction

User cashback:
≤ EGP 20,000 / calendar month
```

**Trace:** Phase 3 revised cashback architecture.

---

## FIN-007 — Cashback Forfeiture — v2

**Statement:** Cashback remains available while the account remains active and is forfeited only in accordance with the final account-closure terms.

**Exceptions:** Financial records required by law remain retained even after account deletion.

---

## FIN-009 — Five-Ledger Architecture — v2

The financial model now uses five logical ledgers:

1. User Reward Ledger
2. Merchant Ledger
3. Platform Ledger
4. Referral Ledger
5. Tax Ledger

All ledgers are append-only.

---

## FIN-011 — Settlement Timing — v2

**Statement:** Merchant settlement timing follows the contracted payment provider's settlement schedule, with Aura target policies applied only where supported by the provider.

**Target:** T+2.

**Exceptions:** Fraud, dispute, provider, or regulatory holds.

**Violation:** Settlement remains pending.

Aura does not guarantee a settlement date independently of the payment provider.

---

## FIN-016 — Tax Remittance — v2

**Statement:** Tax filing and remittance follow the applicable Egyptian tax filing calendar and Aura's registered tax obligations.

**Removed:** The hard-coded "15th of the following month" rule.

---

## FIN-018 — Platform-Funded Bonuses — v2

**Statement:** Performance and crew bonuses are platform-funded but remain subject to the platform economic guardrail.

**Scope:** All platform-funded bonuses.

**Violation:** Bonus is reduced or withheld when granting it would violate the guardrail.

---

## FIN-019 — Bonus Stacking — v2

**Statement:** Platform-funded bonuses stack additively and may not exceed 9% of eligible RC.

| Bonus               | Maximum |
| :------------------ | :-----: |
| Monthly Performance |    6%   |
| Crew                |    2%   |
| Crew Leader         |    1%   |
| Maximum Combined    |    9%   |

---

## FIN-020 — Referral Overage Fee — DEPRECATED

**Status:** DEPRECATED.

**Reason:** Referrer subscription plans no longer increase or sell higher transaction commission rates and therefore no longer require ticket-ceiling overage economics.

The rule remains in the historical registry and must never be reused.

---

## FIN-021 — Regulated Payment Perimeter

**Statement:** Aura does not assume payment-system or payment-service activity that requires licensing unless Aura has obtained the required authorization.

**Scope:** Payment collection, settlement, payment accounts, transfers, and related regulated services.

**Enforcement:** Compliance + Finance.

**Trigger:** New payment functionality.

**Violation:** Feature blocked until legal/regulatory approval.

---

## FIN-022 — Platform Contribution Guardrail

**Statement:** Platform-funded transaction incentives may not reduce the targeted platform transaction contribution below 4.25% of MNS under the standard economic model.

**Scope:** Cashback, platform referral subsidy, performance bonuses, crew bonuses, streak bonuses, and other platform-funded transaction incentives.

**Enforcement:** Backend + Finance.

**Trigger:** Every applicable transaction or reward batch.

**Violation:** Incentive reduced, deferred, or disabled.

---

# 7. Updated Reward Rules

## RWD-007 — Referral Tier Review — v2

**Statement:** Referral tiers are merchant-specific and evaluated on a trailing 12-month basis.

**Tier structure:**

| Tier     | RC of UCB |
| :------- | :-------: |
| Starter  |     5%    |
| Active   |    10%    |
| Champion |    15%    |

Tier status may change after each monthly evaluation.

---

## RWD-008 — Champion Promotions — v2

**Statement:** Merchant promotions may raise Champion referral compensation up to a maximum effective rate of 20% of UCB.

**Scope:** Champions.

**Funding:** 100% merchant-funded.

**Limit:** 30% is prohibited.

---

## RWD-009 — Referrer Plan Base Rate — DEPRECATED

**Reason:** Referrer subscription plans no longer override merchant-specific RC rates.

---

## RWD-010 — Ticket Ceiling / Overage — DEPRECATED

**Reason:** Ticket ceilings and overage deductions have been removed from the revised referrer subscription model.

---

## RWD-014 — Crew Bonus — v2

**Statement:** Crew bonus equals 2% of eligible aggregate RC, distributed proportionally among qualifying members.

---

## RWD-015 — Crew Leader Bonus — v2

**Statement:** Crew leader receives an additional 1% of qualifying RC when the crew meets the active-member requirements.

---

# 8. Updated Referral Rules

## REF-002 — Referral Reward Window — v2

**Statement:** Monetary referral attribution lasts for the first three eligible purchases or 90 days from first qualifying purchase, whichever occurs first.

**Scope:** Referral rewards.

**Exception:** Analytics attribution may persist after the monetary window expires.

---

## REF-003 — First Valid Referrer — v2

**Statement:** The first valid referrer establishes attribution for the referred user at the merchant, subject to the monetary reward window.

---

## REF-004 — Referral Tier Structure — v2

| Tier     |  RC | Qualification                                |
| :------- | :-: | :------------------------------------------- |
| Starter  |  5% | Default                                      |
| Active   | 10% | 10 successful referrals / trailing 12 months |
| Champion | 15% | 25 successful referrals / trailing 12 months |

---

## REF-006 — Tier Demotion — v2

**Statement:** Referral tiers are not permanently locked; monthly review may move a user to the appropriate current tier based on trailing 12-month performance.

**Reason:** Prevents permanent variable-cost obligations.

---

## REF-010 — Merchant Referral Match — v2

**Statement:**

```text
MRM = RC × merchant_match_rate
```

where:

```text
merchant_match_rate ∈ {50%, 75%, 100%}
```

The merchant's selected match rate is separate from Aura's UCB allocation.

---

## REF-011 — Platform Referral Subsidy — v2

**Statement:**

```text
Platform Subsidy =
min(MRM × 25%, EGP 500)
```

for the first three active merchant months only.

From month four onward:

```text
Platform Subsidy = 0
```

---

## REF-012 — Merchant PRM Cap — DEPRECATED

**Reason:** The old arbitrary monetary PRM cap is replaced by merchant-selectable 50%, 75%, or 100% match rates.

---

## REF-015 — Referrer Plan Base RC — DEPRECATED

**Reason:** Subscription does not increase RC rates.

---

## REF-016 — Ticket Ceiling — DEPRECATED

**Reason:** Removed with the old referral subscription economics.

---

## REF-017 — Overage Fee — DEPRECATED

**Reason:** Removed with ticket-ceiling economics.

---

## REF-020 — Crew Formation — v2

**Statement:** Crews contain 3–10 qualifying members. A user belongs to one crew at a time.

---

# 9. Updated Streak Rules

## STK-004 — Streak Reward — v2

**Statement:** On completion of a seven-day eligible-transaction streak, the user receives an additional bonus equal to 0.5% of aggregate eligible MNS across the seven transactions, capped at EGP 150.

This is a separate promotional incentive and does not increase UCB.

---

## STK-007 — Streak Funding — v2

**Statement:** Streak rewards are platform-funded and remain subordinate to the platform contribution guardrail.

Aura may reduce, pause, or modify streak rewards if aggregate reward economics breach approved financial limits.

---

## STK-011 — Streak Bonus Cap — v2

**Statement:** Maximum streak bonus per completed streak is EGP 150.

---

# 10. Updated Notification Rules

## NTF-002 — Promotional Push — v2

**Statement:** Promotional push is a paid merchant marketing service. It may only be delivered where the applicable consent, opt-out, licensing, and compliance requirements are satisfied.

---

## NTF-003 — Promotional Push Pricing — v2

**Statement:** Promotional push pricing is retrieved from the active Monetization Price Registry.

The system must not hard-code a historical price into transaction logic.

---

## NTF-006 — Marketing Opt-Out — v2

**Statement:** Users may opt out of promotional communications at any time through a clear and accessible mechanism.

Transactional notifications remain operational.

---

## NTF-013 — Marketing Consent Ledger

**Statement:** Promotional communication consent and withdrawal events are stored as auditable records.

**Scope:** All marketing communications.

**Enforcement:** Backend + Compliance.

---

# 11. Updated AI Assistant Rules

## AIA-004 — Paid Add-On Capabilities — v2

**Statement:** Advanced AI capabilities require an active entitlement through a merchant subscription, AI add-on, or Enterprise contract.

Advanced capabilities may include:

* Order placement
* Booking
* Support workflows
* Human escalation
* Customer qualification
* Automated follow-up

---

## AIA-015 — AI Commercial Entitlement

**Statement:** AI sessions are permitted only while the merchant has an active AI entitlement.

---

## AIA-016 — AI Usage Metering

**Statement:** Billable AI usage is metered per defined pricing unit and attributed to the merchant account.

---

## AIA-017 — AI Spend Guardrail

**Statement:** Merchants may set an AI monthly spend or usage limit. Aura must not allow uncontrolled AI usage to create an unapproved bill.

---

## AIA-018 — AI Billing Disclosure

**Statement:** The merchant sees the active AI plan, included usage, consumed usage, and any billable additional usage.

No hidden AI charges are permitted.

---

## AIA-019 — AI Data Isolation

**Statement:** AI processing remains restricted to the merchant's authorized data and approved processing scope.

No merchant's AI may access another merchant's data.

---

# 12. Updated Advertising Rules

## ADV-001 — Advertising Product Types — v2

Aura supports:

1. Promotional Push
2. Banner / Time-Limit Ads
3. Sponsored Discovery Placement

---

## ADV-006 — Advertising Targeting — v2

**Statement:** Advertising targeting uses approved audience segments and contextual signals. Raw personal identifiers are not exposed to merchants.

Direct electronic marketing requires the applicable lawful basis, consent, opt-out, and regulatory authorization.

---

## ADV-007 — Advertising Price Disclosure — v2

**Statement:** The merchant sees the current price schedule, projected spend, budget limit, and delivery assumptions before campaign launch.

---

## ADV-016 — Sponsored Discovery

**Statement:** Paid sponsored placements may appear in Map, Explore, or search-adjacent commercial surfaces only when clearly marked as sponsored.

---

## ADV-017 — Organic Ranking Separation

**Statement:** Sponsored placement must not silently alter organic ranking signals.

Organic ranking continues to use its approved product ranking model.

---

# 13. Updated Data & Privacy Rules

## DAT-008 — Breach Notification — v2

**Statement:** Personal-data breaches are handled according to the applicable PDPL and Executive Regulations notification requirements.

The current regulatory framework includes:

* Notification to the PDPC within the applicable statutory period.
* Notification to affected data subjects within the applicable statutory period.

The precise operational SLA must follow the current PDPC requirements rather than a permanently hard-coded product rule.

---

## DAT-009 — Cross-Border Data Transfer — v2

**Statement:** Cross-border personal-data transfer requires the applicable PDPC license/permit or a legally recognized exception.

User consent alone is not treated as an automatic substitute for the required regulatory authorization.

---

## DAT-013 — Processing Role Classification

**Statement:** Each material personal-data flow is classified as controller, processor, or other applicable role before production use.

---

## DAT-014 — Marketing Consent Record

**Statement:** Marketing consent, withdrawal, channel preference, and suppression events are retained in an auditable consent ledger.

---

## DAT-015 — Data Monetization Prohibition

**Statement:** Aura does not sell identifiable user personal data to merchants or third parties.

Approved commercial analytics may use aggregated or appropriately de-identified information only after legal and privacy review.

---

# 14. New Rule Family — Monetization Rules (`MON`)

## MON-001 — Approved Revenue Sources

Aura may generate revenue only through approved commercial mechanisms.

The initial revenue registry is:

1. Transaction Platform One Fee
2. Merchant subscriptions
3. Referrer subscriptions
4. Promotional Push campaigns
5. Banner / Time-Limit Ads
6. Sponsored Discovery placements
7. AI Assistant subscriptions/add-ons
8. Enterprise contracts and services
9. Approved future campaign/mission monetization
10. Approved future integration/API services

---

## MON-002 — Revenue Source Registry

**Statement:** Every revenue source must exist in the Monetization Price Registry before production billing.

---

## MON-003 — No Hidden Fees

**Statement:** Every merchant-facing charge must be disclosed before the merchant becomes liable for it.

---

## MON-004 — EGP Billing

**Statement:** MVP commercial prices are denominated in EGP.

---

## MON-005 — Subscription Billing

**Statement:** Subscription billing occurs according to the active plan's billing cycle.

Upgrades may be prorated.

Downgrades take effect at the next billing cycle.

---

## MON-006 — Plan Entitlement

**Statement:** Paid functionality is enforced through entitlements rather than informal feature flags.

Example:

```text
Plan
 ↓
Entitlements
 ↓
Feature Access
 ↓
Usage Meter
 ↓
Billing
```

---

## MON-007 — Prepaid Advertising

**Statement:** Campaign spend is prepaid or authorized against a merchant spending balance before delivery begins.

---

## MON-008 — Campaign Budget Enforcement

**Statement:** Campaigns stop automatically when the merchant's approved campaign budget is exhausted.

---

## MON-009 — Price Versioning

**Statement:** Price schedules are versioned. Existing prepaid campaigns continue under their purchased price schedule.

---

## MON-010 — Commercial Rule Guardrail

**Statement:** A monetization feature may not create financial behavior that conflicts with the Phase 3 economic guardrails.

---

## MON-011 — AI Usage Guardrail

**Statement:** AI usage limits are enforced technically before cost can exceed the merchant's commercial entitlement.

---

## MON-012 — Subscription Cancellation

**Statement:** Cancellation stops renewal; access remains active through the paid period unless the contract states otherwise.

---

## MON-013 — No Automatic Paid Conversion

**Statement:** Free trials or promotional periods may not convert into paid subscriptions without the required disclosure and user/merchant authorization.

---

## MON-014 — Commercial Refund Rules

**Statement:** Refunds for subscriptions, campaigns, or paid services follow the applicable published product-specific refund policy.

---

## MON-015 — Sponsored Placement Disclosure

**Statement:** Paid placement is always identifiable as sponsored.

---

## MON-016 — No Personal Data Sale

**Statement:** Personal-data monetization is not an Aura revenue mechanism.

---

## MON-017 — Enterprise Commercial Controls

**Statement:** Enterprise contracts may include custom pricing, minimum commitments, integrations, SLA, support, and implementation fees, subject to the approved commercial framework.

---

## MON-018 — Revenue Reconciliation

**Statement:** Every billed amount must reconcile to a ledger entry, entitlement event, campaign delivery record, subscription period, transaction, or contract reference.

---

# 15. Updated Rule Conflict Log

Add:

| #  | Conflict                                               | Resolution                         |
| :- | :----------------------------------------------------- | :--------------------------------- |
| 4  | Phase 5 v1 POF vs Phase 3 v2 POF                       | Phase 3 v2                         |
| 5  | Phase 5 v1 UCB 55% vs Phase 3 v2 UCB 45%               | Phase 3 v2                         |
| 6  | Permanent referral attribution vs finite reward window | Finite reward window               |
| 7  | 50/50 PRM vs merchant-match architecture               | Merchant-match architecture        |
| 8  | Paid referral overage vs fixed RC rates                | Overage deprecated                 |
| 9  | Marketing push vs PDPC consent/licensing               | Regulatory requirements prevail    |
| 10 | Paid discovery vs organic ranking                      | Sponsored placement separated      |
| 11 | AI usage vs uncontrolled platform cost                 | AI entitlement and spend guardrail |

---

# 16. Updated Rule Deprecation Log

| Rule                                      | Status     | Reason                                          |
| :---------------------------------------- | :--------- | :---------------------------------------------- |
| FIN-020                                   | DEPRECATED | Referral overage removed                        |
| RWD-009                                   | DEPRECATED | Subscription no longer changes RC               |
| RWD-010                                   | DEPRECATED | Ticket ceiling removed                          |
| REF-012                                   | DEPRECATED | Arbitrary PRM cap removed                       |
| REF-015                                   | DEPRECATED | Plan base RC removed                            |
| REF-016                                   | DEPRECATED | Ticket ceiling removed                          |
| REF-017                                   | DEPRECATED | Overage removed                                 |
| COM-013 previous 90% auto-refund behavior | DEPRECATED | Replaced by published refund/fulfillment policy |
| Permanent referral attribution rule       | DEPRECATED | Replaced by 3-purchase / 90-day reward window   |

---

# 17. Phase 5 Governance Change

The original Phase 5 defined 21 rule families.

The authoritative structure is now:

```text
21 original rule families
+
MON — Monetization
=
22 rule families
```

The Monetization family is intentionally separated because Aura's future commercial surface is now sufficiently broad that subscription access, AI usage, advertising, sponsored placement, and campaign billing should not be scattered across unrelated rule families.

---

# 18. Regulatory Alignment Amendment

The Phase 5 regulatory layer must be treated as a living compliance dependency rather than an unchanging static rulebook.

The current Egyptian framework relevant to Aura includes:

* CBE licensing and oversight rules for payment system operators and payment service providers.
* Egyptian PDPL Law No. 151 of 2020 and Executive Regulations No. 816 of 2025 administered by the PDPC.
* Specific PDPC requirements around electronic direct marketing, consent, opt-out mechanisms, record keeping, and licensing/permits.
* Standard VAT model assumption of 14%, subject to Aura's final tax classification.

The rulebook must therefore avoid hard-coding temporary operational interpretations as permanent legal facts.

---

# 19. Phase 5 Commercial Principle

The definitive commercial rule is:

> **Aura may monetize access, transactions, promotion, software capabilities, and enterprise services, but no commercial feature may silently convert a product benefit into an uncontrolled platform liability.**

---

**End of Phase 5 v2 Amendment**
