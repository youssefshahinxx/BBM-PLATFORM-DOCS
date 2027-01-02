# Aura — Phase 5: Commercial & Product Rules — v3 (PP-Integrated, Virtual Items Policy Edition)

**Date:** December 19, 2026
**Document Status:** Locked Specification — Version 3
**Supersedes:** Phase 5 v2 Amendment (September 22, 2026) and Phase 5 v1 where replaced, deprecated, or supplemented below
**Authoritative Economics:** Phase 3 — Business Model, Economics & Monetization (Unified Final), Virtual Items Policy Edition
**Companion Documents:** Phase 5.1 — Technical Product Rules; Phase 5.2 — Business CX Operations FAQ; Phase 6 — User Experience; Phase 6.1 — Business Experience
**Next Phase:** Phase 6 — User Experience (UX) — Detailed Specification

---

# 1. Amendment Policy

This document is the controlled commercial and product rulebook. All Phase 5 v1/v2 rules not explicitly replaced, deprecated, or supplemented below remain in force. Where this document conflicts with Phase 3 — Business Model, Economics & Monetization (Unified Final), **Phase 3 prevails on economics** (rates, formulas, thresholds, funding responsibility, PP/Payout rules, holds, fees, forfeiture).

Precedence hierarchy for rule conflicts:

```text
Regulatory & Legal requirements
    > Phase 3 — Unified Final economic model
        > Phase 5 v3
            > Phase 5.2 Business CX Operations FAQ
                > local scripts and legacy documents
```

Rule families after v3:

```text
21 original Phase 5 v1 families
+ MON — Monetization Rules            (v2)
+ CWR — Cashback, Promo Window & MUCM (v3; new)
+ PPR — Platform Points & Payout Balance (v3; new)
+ ENT — Entitlements & Access Pricing (Decision #214; new)
+ GAM — Play / Map Games              (Decision #214; new)
+ EVT — Group Events & Meetups        (Decision #214; new)
+ DTE — Supervised Date               (Decision #214; new)
+ C2C — Person-to-Person Marketplace  (Decision #214; new)
+ JOB — Jobs & Tasks                  (Decision #214; new)
= 30 rule families
```

The new `CWR` family isolates the per-user–merchant funding lifecycle and merchant cashback configuration. The new `PPR` family isolates the Virtual Items Policy, PP ledger, gifting/donation conversion, Payout Balance, expiry, forfeiture, and Stage-2 gating. The Decision #214 families isolate access entitlements and the real-life expansion surfaces (games, events, supervised Date, C2C, jobs), each with its own money, safety, and staging obligations. Technical counterparts live in Phase 5.1 §14A (`ENTL/GAME/EVNT/DATE/C2C/JOB`).

Retired rule IDs are retained in the historical registry and **must never be reused** (see §18).

---

# 2. Updated Rule Precedence

When rules conflict, the following order applies:

1. Regulatory & Legal
2. Financial Integrity
3. Platform Points & Payout Balance
4. Risk & Abuse
5. Data & Privacy
6. Commerce
7. Monetization & Billing
8. Rewards & Cashback
9. Discovery, Engagement, Social
10. Advertising & Promotion
11. Meta-Rules

No monetization or product feature may override a higher-precedence rule. In particular:

```text
Revenue optimization        never overrides Financial Integrity
Commercial targeting        never overrides Data & Privacy
Paid ranking                never overrides organic ranking integrity
Any feature                 never overrides PP/Payout licensing, age, KYC, or safeguarding
```

---

# 3. Updated Business Rules (`BUS`)

## BUS-005 — POF Assignment by Category — v3

**Statement:** POF is assigned per Phase 3 §3: `effective_pof_rate = category_rate × seller_multiplier`, where category rates are the published ladder (C1/C2 8.5%, C3 8.0%, C4/C5 7.0%, C6/C7 6.0%, C8 5.0%, C9 4.0%, C10 3.0%, C11 2.5%) and seller multiplier is 1.00 for business merchants and 0.70 for verified individually listed items.

**Scope:** All merchants.
**Enforcement:** Backend + Ops.
**Trigger:** Onboarding (category assignment) + per-transaction determination.
**Exceptions:** None.
**Violation:** Invalid rate assignment is rejected.

---

## BUS-006 — [DELETED — superseded by the category ladder]

The new-merchant welcome rate (9.5% for three active months) was retired and replaced by the category ladder (Phase 3 §3.1). See BUS-005.

---

## BUS-007 — Merchant Subscription Pricing & Independence — v3

**Statement:** Merchant subscriptions (Free / Growth EGP 2,500 per month / Scale EGP 7,500 per month / Enterprise EGP 20,000+ per month) provide tools, analytics, and capability-tier access. **They never change POF, cashback, MUCM, PP class, or a pair's Promo Window.** There is no subscription discount axis in the rate model.

**Scope:** Subscribed merchants.
**Enforcement:** Backend + Billing.
**Trigger:** Transaction calculation; subscription change.
**Violation:** Any effective-rate, cashback, or window change driven by subscription state is rejected.

---

## BUS-008 — Merchant Referral Toggle — RETIRED

**Status:** RETIRED. The monetary referral architecture (referral toggle, attribution windows, and referral-tier rights) is permanently removed (Phase 3 §6). Non-financial attribution is governed by `REF-030`.

---

## BUS-009 — Merchant Referral Match — RETIRED

**Status:** RETIRED. Replaced by Merchant User-Cashback Match (MUCM) under `CWR-007`, default 0%, merchant-funded, Funded PP.

---

## BUS-010 — Platform Referral Subsidy — RETIRED

**Status:** RETIRED. No platform match subsidy, referral bonus, or referrer subscription exists (Phase 3 §6). Platform-funded incentives are limited to Aura-funded Promo base cashback under `CWR-004`/`CWR-005` and are bounded by Guardrails B and D.

---

## BUS-011 — Individually Listed (Non-Company) Seller Classification — v3

**Statement:** An item listed by a user with no commercial registration, business tax ID, or VAT registration on file is an individually listed item. It pays POF at 0.70× the category rate. It receives **no cashback, no MUCM, no Promo Window, and no Aura launch funding** in any period or channel. Business-like signals trigger review and prospective reclassification. A monthly discounted-MNS cap applies to individual-seller treatment (10 transactions / EGP 25,000 per Phase 3 §3.3).

**Reclassification:** New transactions move to 1.00× prospectively only. Past transactions are not repriced, and no cashback is granted retrospectively. A buyer's Promo Window is never backdated across individual-seller transactions.

**Scope:** Individually listed sellers and their items.
**Enforcement:** Backend + Ops + Risk.
**Violation:** Discounted rate applied to a business listing, or cashback generated on an individually listed item, is reversed.

---

## BUS-012 — Promo Window Keying & Non-Reset — v3

**Statement:** Every verified `(user_id, merchant_id)` pair has one Promo Window record (Phase 3 §4.2). Re-registration, new branches, display-name changes, new devices, or new accounts do not restart the window for the same verified identities. Fraud-proven reset attempts void Promo benefits and may claw back Promo PP.

**Scope:** All business merchants and users.
**Enforcement:** Backend + Risk.
**Violation:** A window reset on the same verified pair is rejected and audited.

---

## BUS-014 — Merchant Financial Transparency — v3

**Statement:** Merchants receive a transaction-level and statement-level breakdown of MNS, POF, applicable VAT, gateway charges, **merchant-funded cashback (MUCM, post-window base, cover-mode base)**, **PP reserve deposits**, refunds, chargebacks, and settlement. There is no referral match or platform referral subsidy line. Aura-funded Promo base is shown for transparency as an Aura-funded amount and is never a merchant deduction. Guardrail C merchant total cost is disclosed as a percentage of MNS before activation/settlement.

**Scope:** All merchants.
**Enforcement:** UI + Analytics + Backend.
**Trigger:** Transaction or settlement view.
**Violation:** Transaction remains incomplete until required financial fields are available.

---

## BUS-015 — Merchant Configuration Governance — v3

**Statement:** Cashback-enabled status, MUCM rate (0% / 50% / 75% / 100%), optional monthly merchant cashback budget cap, and any time-boxed MUCM campaign are versioned with effective timestamps. Each transaction snapshots the configuration in force at transaction time. Changes apply prospectively only and never alter completed transactions or already-credited PP.

**Scope:** Business merchants.
**Enforcement:** Backend.
**Violation:** Retroactive recalculation rejected.

---

# 4. Updated Identity / Attribution Rules (`IDN`)

## IDN-009 — Referral Tier Measurement — RETIRED

**Status:** RETIRED. No referral tiers exist. Non-financial attribution is covered by `REF-030`.

## IDN-010 — Verified Identity for Promo Windows and PP — v3

**Statement:** Promo Windows are keyed to the verified user identity and the verified merchant/business identity (business/tax registration, payout account, verified owner). PP purchase (Stage 2), gifting/donations, and Payout Balance withdrawal require age verification (18+ or local majority; 19+ South Korea) and, where applicable, KYC/AML as defined in `PPR-006`, `PPR-012`, and `PPR-013`.

**Scope:** All users, creators, and business merchants.
**Enforcement:** Backend + Compliance.
**Violation:** Transaction or window start blocked when verified identity requirements are not met.

---

# 5. Updated Commerce Rules (`COM`)

## COM-004 — Payment Source of Truth — v3

**Statement:** A verified webhook or API event from the contracted payment provider is the source of truth for payment confirmation. This rule remains payment-provider agnostic (not permanently coupled to Paymob).

**Scope:** All payments.
**Enforcement:** Backend.
**Violation:** Transaction remains unpaid.

## COM-007 — Gateway Fee — v3

**Statement:** Gateway fees are computed from the actual contracted provider fee for the payment method; any example rate shown in UI is indicative only. Gateway fees are pass-through at cost, excluded from PTC and guardrails, never Aura revenue, and reconciled against provider settlement data.

**Scope:** All payments.
**Enforcement:** Backend + UI + Finance.
**Violation:** Provider-reconciled amount replaces estimate; unexplained variance escalated.

## COM-008 — VAT — v3

**Statement:** VAT is calculated using the legally applicable VAT treatment for Aura's service and current tax classification; 14% on POF is the current statutory assumption. The VAT is a distinct tax supply on Aura's POF fee, collected and remitted per ETA requirements; VAT is not Aura revenue. Tax classification of other items follows Phase 3 §18.

**Scope:** Taxable Aura charges.
**Enforcement:** Backend + Compliance.
**Violation:** Transaction held for tax correction.

## COM-011 — Cashback Limitation Disclosure — v3

**Statement:** Where a cashback limitation applies, it must be disclosed in the user-facing cashback terms and at the relevant surface (rewards and checkout where applicable). Required disclosures include: the minimum MNS (EGP 150), the tiered eligible-MNS caps (CEM), that cashback is earned on card-funded amounts only, the per-user anti-fraud risk ceiling (EGP 250,000/month; EGP 1,000,000/year) with reset timing, the per-user–merchant three-calendar-month Aura-funded Promo Window, that post-window cashback depends on merchant enablement, the possibility of Aura budget pauses (per-merchant EGP 50,000/month and Guardrail D), and Promo PP inactivity expiry.

**Removed:** The EGP 20,000 user-facing monthly cashback cap and any implication of a user-facing monthly cashback cap. No **cap or program-limit forfeiture** exists; truncation means the excess is not generated.

**Scope:** All cashback-eligible transactions.
**Enforcement:** UI + Backend.
**Violation:** Activity cannot be published without compliant reward terms.

## COM-013 — Redemption Expiration — v3

**Statement:** Paid orders may have an expiry or fulfillment window only where the merchant's published terms clearly state it and the resulting refund/consumer-rights treatment is legally compliant. The previous automatic 90% refund rule remains deprecated.

**Scope:** Orders requiring redemption or fulfillment.
**Enforcement:** Backend + Merchant Policy.
**Violation:** Order remains under the applicable published refund/fulfillment policy.

## COM-014 — Virtual Card POS Payments — v3 (Stage 2)

**Statement:** A virtual card issued through a CBE-licensed issuer partner is POS-only (semi-open prepaid; no cash withdrawal). At an active, Aura-signed **business** merchant at transaction time, POF and cashback fire under the normal rules and the pair's Promo Window/funding snapshot. At a signed merchant for an **individually listed item**, POF applies at 0.70× and cashback is EGP 0. At a non-signed merchant, no POF and no cashback apply; only pass-through issuer-fee recording occurs. Card-issuer fees are pass-through, excluded from PTC and guardrails.

**Scope:** Virtual card POS (Stage 2).
**Enforcement:** Backend + PSP + Registry.
**Violation:** POF applied at a non-signed merchant or cashback generated on an individually listed item is reversed.

## COM-015 — PP as a Payment Tender — v3

**Statement:** PP may be used wholly or partly to pay any listing at any PP-accepting seller, every channel. PP-funded portions earn no cashback; POF is computed on full MNS. PP cannot be used to pay out cash, cannot fund a gift to oneself, and cannot be converted directly to money.

**Scope:** All PP payments.
**Enforcement:** Backend + Ledger.
**Violation:** PP spend rejected where class/lot/balance invalid; unlawful conversion blocked.

---

# 6. Updated Financial Rules (`FIN`)

## FIN-001 — Canonical Transaction Formula — v3

**Statement:** The canonical formula is Phase 3 §§2.1–2.2 / Appendix A. Summary:

```text
MNS              = Gross Sale − Merchant Discount
effective_pof_rate = category_rate × seller_multiplier      (1.00 business · 0.70 individual)
POF              = MNS × effective_pof_rate
VAT_on_POF       = POF × 14% (where applicable)

CEM = IFS(MNS >= 10,000,000, min(MNS, 10,000,000),
          MNS >= 1,000,000,  min(MNS, 1,000,000),
          TRUE,              min(MNS, 100,000))
CFEM = CEM × (card_funded_amount / MNS)
UCB_Gross = CFEM × effective_pof_rate × 45%
MUCM      = UCB_Gross × merchant_match_rate                 (0% / 50% / 75% / 100%)

Risk-ceiling truncation (§FIN-006) → Base_Credited, MUCM_Credited
UCB_Final = Base_Credited + MUCM_Credited
PTC       = POF − Aura_Funded_UCB
PTC_Final = PTC − Other_Platform_Funded_Incentives            (none defined; 5% headroom reserved)
```

**Individually listed items and PP-funded portions:** UCB_Gross = MUCM = UCB_Final = EGP 0.
**Fee revenue:** Delivery Platform Revenue = Delivery Fee × 11%; rider = Delivery Fee × 89% + 100% of tips.
**Conversion commission (default 50% all-in):** `Conversion_Commission = Gift_Amount × conversion_commission_rate`; `Payout_Credit = Gift_Amount − Conversion_Commission`.

**Removed:** Referral commission (`RC`), merchant referral match (`MRM`), platform referral subsidy, bonus stacking, and the 20,000 EGP monthly cap.

**Scope:** All eligible transactions and revenue events.
**Enforcement:** Backend.
**Violation:** Transaction calculation rejected.

---

## FIN-005 — POF Bounds — v3

**Statement:** Effective POF = `category_rate × seller_multiplier`. Category rates range 8.5% (C1/C2) to 2.5% (C11); per-category Guardrail A floors range 4.25% to 1.25% of MNS (floor scales ×0.70 for individually listed items, e.g. C11 floor 0.875%). No effective POF may exceed 8.5% or fall below the scaled C11 individual rate of 1.75%. No volume-tier system, welcome rate, or subscription discount may apply.

---

## FIN-006 — Cashback Allocation, Caps & Risk Ceiling — v3

**Statement:** Base cashback is 45% of POF applied to CFEM (Phase 3 §2.1). Caps and bounds:

```text
Eligibility:       MNS ≥ EGP 150; COMPLETED; not fraud-flagged
Tiered CEM cap:    EGP 100,000 / EGP 1,000,000 / EGP 10,000,000 eligible MNS by MNS milestone
MUCM:              merchant-match 0% / 50% / 75% / 100% of UCB_Gross; merchant-funded
User-facing monthly cashback cap: NONE (the EGP 20,000 cap is RETIRED)
Per-user risk ceiling (anti-fraud): EGP 250,000 / calendar month; EGP 1,000,000 / year of total accrual
Truncation:        if remaining risk-ceiling headroom < UCB_Gross + MUCM:
                   Base_Credited = min(UCB_Gross, remaining);
                   MUCM_Credited = max(0, min(MUCM, remaining − Base_Credited));
                   excess is NOT generated, NOT charged, NOT carried forward, NOT a forfeiture
Headroom restore:  a full reversal within the same calendar month restores that month's headroom;
                   reversals in a later month do not restore a closed month
```

**Scope:** All cashback calculations.
**Enforcement:** Backend.
**Violation:** Transaction calculation rejected; cap forfeiture prohibited.

---

## FIN-007 — Cashback Availability, Expiry & Forfeiture — v3

**Statement:** Credited cashback is held as PP (Promo, Funded, or Purchased) and is finalized only at settlement-eligible completed states. No cap or program-limit forfeiture exists. The only expiry/forfeiture events are:
- Promo PP expiry after 24 consecutive months of account inactivity, with ≥30 days' prior notice;
- clawback for refund, chargeback, or fraud;
- forfeiture on voluntary deletion (after 30-day grace), ban, or termination, except where mandatory law requires otherwise;
- legally required escheatment or court/regulator action.

Funded PP and Purchased PP have no time-based expiry while the account is open and in good standing. Breakage and forfeiture are never revenue and never forecast. Financial records required by law remain retained after deletion.

**Scope:** All PP and Payout balances.
**Enforcement:** Backend + Finance + Compliance.
**Violation:** Unapproved expiry/forfeiture blocked; reversal required.

---

## FIN-009 — Six-Ledger Architecture — v3

**Statement:** The financial model uses six logical ledgers:
1. User Reward Ledger (cashback economic events; PP entries mirror to the PP Ledger)
2. Merchant Ledger
3. Platform Ledger (including the Payment Clearing sub-ledger)
4. Tax Ledger
5. **PP Ledger** — authoritative store of PP balances, classes, lots, reserve, escrow, and issuer mirror
6. **Payout Balance Ledger** — authoritative store of converted EGP entitlements, origin lots, holds, withdrawal states, and partner mirror

All ledgers are append-only, idempotent, double-entry where applicable, and auditable. **The Referral Ledger is removed.** Purchased PP principal and Payout Balance principal are mirrored customer funds, never Aura revenue.

**Scope:** All financial entries.
**Enforcement:** Backend + Finance.
**Violation:** Ledger write rejected if unbalanced, non-idempotent, or class-inconsistent.

---

## FIN-011 — Settlement Timing — v3

**Statement:** Merchant settlement timing follows the contracted payment provider's settlement schedule, with Aura target policies applied only where supported by the provider.

**Target:** T+2.
**Exceptions:** Fraud, dispute, provider, or regulatory holds. Aura does not guarantee a settlement date independently of the payment provider. Minimum merchant payout EGP 500 where the provider supports this configuration. Dispute window 14 days as commercial policy.

---

## FIN-016 — Tax Remittance — v3

**Statement:** Tax filing and remittance follow the applicable Egyptian tax filing calendar and Aura's registered obligations; VAT on POF is collected at the statutory rate and remitted via standard ETA filings, with ETA-compliant document chains. The hard-coded "15th of the following month" rule remains removed.

---

## FIN-018 — Platform-Funded Incentives — v3

**Statement:** Platform-funded incentives consist of Aura-funded Promo base cashback inside each pair's Promo Window and any other explicitly approved platform-funded incentive. They are subject to Guardrails A, B, and D and the per-merchant Aura budget. **Removed:** performance, crew, and crew-leader bonuses and any referral-based platform subsidy.

**Scope:** All platform-funded incentives.
**Enforcement:** Backend + Finance.
**Violation:** Incentive reduced, paused, or withheld when granting it would violate a guardrail or budget.

---

## FIN-019 — Bonus Stacking — RETIRED

**Status:** RETIRED. The referral bonus family (monthly performance 6%, crew 2%, crew leader 1%, combined 9% of RC) is permanently removed with the monetary referral architecture. This ID must never be reused.

---

## FIN-020 — Referral Overage Fee — DEPRECATED

Remains removed; never reused.

---

## FIN-021 — Regulated Payment Perimeter — v3

**Statement:** Aura does not assume regulated payment-system, payment-service, e-money, prepaid-issuance, custody, or remittance activity unless Aura has obtained the required authorization and a legal opinion confirms the perimeter. Licensed partners perform regulated functions:
- collection/acquiring and settlement through a licensed payment provider/acquirer;
- virtual card issuance through a CBE-licensed issuer (POS-only, no cash withdrawal);
- Purchased PP issuance/safeguarding through the licensed issuer/prepaid partner or store/PSP settlement arrangement;
- Payout Balance safeguarding and withdrawal through a licensed remittance/payout partner.

Aura never holds merchant funds, Purchased PP principal, or Payout Balance principal as operating float. Funds are safeguarded and reconciled 1:1. PP is a virtual item with no direct withdrawal.

**Scope:** Payment collection, settlement, PP commerce, gifting/conversion, payouts, virtual card POS.
**Enforcement:** Compliance + Finance.
**Trigger:** New payment functionality or partner arrangement.
**Violation:** Feature blocked until legal/regulatory approval.

---

## FIN-022 — Platform Contribution & Budget Guardrails — v3

**Statement:** The binding guardrails are Phase 3 §§2.2–2.3 / §8:
- **Guardrail A:** `PTC_Final ≥ category_floor_rate × MNS` per category (floor displays the minimum platform transaction contribution; scales ×0.70 for individually listed items).
- **Guardrail B:** `Platform_Funded_Incentives ≤ 50% of POF` per transaction (merchant-funded cashback excluded).
- **Guardrail D:** `Σ Aura_Funded_UCB per calendar month ≤ Launch_Subsidy_Budget` (hard ceiling EGP 3,000,000/month unless amended).
- **Per-merchant Aura budget:** `Σ Aura_Funded_UCB per merchant per calendar month ≤ EGP 50,000` across all customer Promo Windows; subordinate to Guardrail D.
- **Guardrail C:** merchant total cost disclosed as % of MNS before activation/settlement.

When A, B, and D conflict, the stricter applies. On a Guardrail D or per-merchant budget exhaustion, Aura-funded Promo base pauses for affected transactions for the remainder of the month; merchant-funded cashback and previously opted-in MUCM continue; cover mode may be enabled. Windows do not pause or extend.

**Removed:** The hard-coded 4.25% floor and the list of referral/subsidy/streak bonuses.

**Scope:** All transactions and platform-funded incentives.
**Enforcement:** Backend + Finance.
**Violation:** Incentive or promotion blocked or reduced; audited.

---

## FIN-023 — PP Backing, Reserve & Safeguarding — v3

**Statement:** PP is always cash-backed (Invariant 29; Phase 3 §4.5):
- Cashback PP (`PROMO_PP`, `FUNDED_PP`) requires a matching `PP_RESERVE_DEPOSIT` from Aura or the merchant into the PP Redemption Reserve at generation.
- `PURCHASED_PP` (Stage 2) requires a matching `PP_ISSUER_MIRROR_DEPOSIT` from the licensed issuer/prepaid partner or store/PSP settlement.
- Payout Balance requires a matching safeguarded mirror with the licensed remittance/payout partner.
- No reserve or issuer backing → no issuance.
- PP reserve deposits, Purchased PP principal, and Payout Balance principal are never Aura revenue.
- Gift/donation conversion releases/transfers reserve backing into the safeguarded payout partner arrangement and recognizes only the conversion commission as revenue.

**Scope:** All PP and Payout Balance issuance/safeguarding.
**Enforcement:** Backend + Finance + Reconciliation.
**Violation:** PP credit rejected without backing; unreconciled difference escalated and blocked.

---

## FIN-024 — Account Closure, Inactivity & Forfeiture — v3

**Statement:**
- **Voluntary deletion:** 30-day grace period during which the user may cancel; the account remains under normal rules. At effective deletion, all remaining PP (Promo, Funded, Purchased) is forfeited without refund except where mandatory law requires otherwise. Matured Payout Balance may be withdrawn during grace if Stage 2 withdrawal is live and the account is not frozen.
- **Ban or termination:** remaining PP balances are forfeited without refund effective on termination, except where mandatory law requires otherwise. Prior credits may be clawed back; negative balances/debt may be recorded.
- **Payout Balance on closure/ban:** frozen and handled under the licensed partner's rules and applicable law/escheatment; forfeiture only to the extent legally permitted; a ban does not automatically erase a lawful accrued payout obligation, but proven fraud/chargeback losses may be offset.
- **Promo PP inactivity expiry:** 24 consecutive months of account inactivity; ≥30 days' prior notice; eligible activity resets the clock; applied lot-by-lot to all Promo PP.
- **Funded PP / Purchased PP:** no time-based expiry while the account is open and in good standing.
- **No other forfeiture.**

**Scope:** All accounts and PP/Payout balances.
**Enforcement:** Backend + Compliance + Legal.
**Violation:** Forfeiture outside policy blocked; legal review required.

---

## FIN-025 — Merchant Financial Health Dashboard — v3

**Statement:** Merchants must be able to see: outstanding settlements, pending refunds, chargebacks, disputes, net position, plus current-month merchant-funded cashback (base + MUCM), PP reserve deposits, and Aura-funded Promo base shown separately (not a deduction).

**Scope:** All merchants.
**Enforcement:** UI + Backend.
**Violation:** Dashboard incomplete until fields are authoritative.

---

## FIN-026 — Breakage and Forfeiture Are Never Revenue — v3

**Statement:** Promo PP expiry is a liability reduction. Deletion/ban/termination forfeiture extinguishes PP liability only when legally final. Payout Balance escheatment follows partner/law. None of these are planned revenue, none are forecast, and none may be recorded as revenue before legal finality.

**Scope:** Finance and accounting.
**Enforcement:** Finance + Ledger.
**Violation:** Misclassification reversed and reported to Finance.

---

# 7. Updated Reward & Social Payment Rules (`RWD`)

## RWD-007 — Referral Tier Review — RETIRED

No referral tiers exist.

## RWD-008 — Champion Promotions — RETIRED

No referral compensation or promotion exists.

## RWD-009 — Referrer Plan Base Rate — DEPRECATED

No referrer subscription plans exist.

## RWD-010 — Ticket Ceiling / Overage — DEPRECATED

## RWD-014 — Crew Bonus — RETIRED

The crew bonus (2% of RC) is permanently removed with the referral architecture.

## RWD-015 — Crew Leader Bonus — RETIRED

The crew leader bonus (1% of RC) is permanently removed.

## RWD-016 — MUCM Presentation Rule — v3

**Statement:** MUCM is defined internally as a percentage of base UCB. In every merchant-facing surface it must also be presented as (a) total customer cashback as a percentage of MNS and (b) a worked EGP example. Reference total customer cashback at 100% MUCM: C1/C2 7.65% of eligible MNS; C3 7.20%; C11 2.25%. Presentation never changes calculation.

## RWD-017 — Verified Follower Minimum Chat Gift — v3

**Statement:** Chat gift minimums are set by the recipient's verified follower count (KYC Tier 1+ verified, account age ≥ 90 days, not fraud-flagged):

| Verified followers | Minimum chat gift |
|---|---|
| < 1,000 | Free (PP 0) |
| 1,000 – 1,999 | PP 5 |
| 2,000 – 3,999 | PP 10 |
| 4,000 – 7,999 | PP 15 |
| ≥ 8,000 | PP 20 |

Tiers are minimums; sender may send more. One gift per chat start (or first reply after conversation expiry). Tier changes only when the verified count crosses a threshold. Mechanically detected fake/purchased followers do not count.

## RWD-018 — Gift & Donation Sender Eligibility — v3

**Statement:** Senders must be 18+ (or local age of majority; 19+ South Korea) and pass age/identity verification where required. Gifts/donations may be funded from any PP class without restriction (Promo, Funded, Purchased) in the standard spending order. Self-gifting, self-donation, gift rings, and collusive conversion are prohibited.

## RWD-019 — Donation Minimum — v3

**Statement:** Streaming donations have a minimum of EGP 5. No separate minimum conversion threshold applies; small gifts accumulate in Payout Balance until withdrawal (minimum EGP 100).

## RWD-020 — Gift/Destination Display — v3

**Statement:** Before send, the UI discloses the conversion commission rate in force (default 50% all-in, "typically around 50%"), the net Payout Balance the recipient will receive, the absence of a separate social platform fee or Aura withdrawal fee, and that the recipient receives Payout Balance (EGP), not PP. The recipient sees the Payout Balance credit and any applicable hold/decline-window status.

## RWD-021 — Donation Publication & Decline Controls — v3

**Statement:** Eligible users may start/schedule live streams; donations are provisional for 7 days and may be declined by the recipient within that window. The recipient can see pending and available Payout Balance states. A declined donation restores the sender's exact original PP lots; the recipient's provisional credit and the commission are reversed.

## RWD-022 — Conversion Commission Versioning — v3

**Statement:** The conversion commission rate is versioned and disclosed before send. A rate change applies prospectively only to conversions initiated after the effective time, with any required notice. It never changes PP already spent or Payout Balance already credited.

---

# 8. Updated Referral Rules (`REF`) — Monetary Referral Removed

## REF-002 — Referral Reward Window — RETIRED
## REF-003 — First Valid Referrer — RETIRED
## REF-004 — Referral Tier Structure — RETIRED
## REF-006 — Tier Demotion — RETIRED
## REF-010 — Merchant Referral Match — RETIRED (superseded by CWR-007 MUCM)
## REF-011 — Platform Referral Subsidy — RETIRED
## REF-012 — Merchant PRM Cap — DEPRECATED
## REF-015 — Referrer Plan Base RC — DEPRECATED
## REF-016 — Ticket Ceiling — DEPRECATED
## REF-017 — Overage Fee — DEPRECATED
## REF-020 — Crew Formation — RETIRED
## REF-021 — Referral Link Validity — RETIRED
## REF-022 — Attribution Event — RETIRED
## REF-023 — Attribution Persistence — RETIRED
## REF-024 — Default Merchant Match Rate — RETIRED (superseded by CWR-007)
## REF-025 — Match Rate Change Timing — RETIRED (superseded by BUS-015/CWR-008)

## REF-030 — Non-Financial Attribution Only — v3

**Statement:** A referral/invite code may be retained purely as **non-financial acquisition attribution** for marketing analytics (first-touch source measurement). It creates no transaction-level liability, credit, reward, or cash value, and lives in the analytics domain, not the financial ledger architecture.

## REF-031 — Prohibition on Monetary Referral Reintroduction — v3

**Statement:** No referral commission (any rate/tier/deduction), merchant referral match, platform match subsidy, referrer subscription, performance/crew/crew-leader bonus, or referral reward window may exist. Reintroduction requires a written Phase 3 amendment. Any future non-monetary recognition (badges, discovery visibility) requires a separate phase decision and must not be convertible to monetary value.

---

# 9. Streak Rules (`STK`)

## STK-004 / STK-007 / STK-011 — Streak Reward / Funding / Cap — DEFERRED (Not Active)

**Status:** Not active for MVP and not part of the Phase 3 Unified Final model. Streak mechanics (0.5% of aggregate eligible MNS over a seven-day streak, capped at EGP 150/streak, platform-funded) are deferred. Activation requires: validated core marketplace loop, consistent Guardrail A/B/D compliance, a dedicated validation experiment showing incremental contribution exceeds incremental reward cost, and an explicit Phase 3/Phase 5 amendment.

---

# 10. Updated Notification Rules (`NTF`)

## NTF-002 — Promotional Push — v3

**Statement:** Promotional push is a paid merchant marketing service and may be delivered only where applicable consent, opt-out, licensing, and compliance requirements are satisfied.

## NTF-003 — Promotional Push Pricing — v3

**Statement:** Promotional push pricing is retrieved from the active Monetization Price Registry; transaction logic must not hard-code historical prices.

## NTF-006 — Marketing Opt-Out — v3

**Statement:** Users may opt out of promotional communications at any time through a clear and accessible mechanism. Transactional notifications remain operational.

## NTF-013 — Marketing Consent Ledger — v3

**Statement:** Promotional communication consent and withdrawal events are stored as auditable records.

## NTF-014 — Mandatory PP, Promo Window & Payout Disclosures — v3

**Statement:** The product must deliver the following disclosures at the right surfaces and times:
- **TRA-011 Virtual Items Policy** (PP has no external cash value; non-transferable; no direct withdrawal; limited revocable license) — at PP acquisition/gifting surfaces and help center.
- **TRA-012 Expiry & Forfeiture Disclosure** (Promo PP 24 consecutive months inactivity with ≥30 days' notice; Funded/Purchased no time-based expiry; deletion/ban/termination forfeiture; Payout Balance handling) — at signup, reward terms, expiry notice, and closure.
- **TRA-013 Gift/Donation Conversion Preview** (50% default all-in commission; net Payout Credit; recipient receives Payout Balance EGP, not PP; decline window; origin holds) — before send and on receipt.
- **TRA-014 Age Eligibility** (18+ or local majority; 19+ South Korea to buy PP or send gifts/donations; age verification) — at purchase/gift initiation and in terms.
- **TRA-015 Payout Fee & Destination Disclosure** (no Aura withdrawal fee; pass-through processor/FX fees disclosed before confirmation; own verified PayPal/bank only; minimum EGP 100; Stage 2 availability) — at withdrawal (Stage 2) and in help center.
- **Store pricing disclosure** (in-app price gross-up for store commission up to 30%; web price lower; taxes/FX) — at point of purchase.
- **Promo Window disclosure** (three-calendar-month Aura cashback window per user–merchant pair; post-window merchant-enablement dependency) — customer-facing surfaces.

**Enforcement:** UI + Backend + Compliance.
**Violation:** Surface cannot be published without required disclosures.

---

# 11. Updated AI Assistant Rules (`AIA`)

## AIA-004 — Paid Add-On Capabilities — v3
Advanced AI capabilities require an active entitlement through a merchant subscription, AI add-on, or Enterprise contract (order placement, booking, support workflows, human escalation, customer qualification, automated follow-up).

## AIA-015 — AI Commercial Entitlement — v3
AI sessions are permitted only while the merchant has an active AI entitlement.

## AIA-016 — AI Usage Metering — v3
Billable AI usage is metered per defined pricing unit and attributed to the merchant account.

## AIA-017 — AI Spend Guardrail — v3
Merchants may set an AI monthly spend or usage limit. Aura must not allow uncontrolled AI usage to create an unapproved bill. AI usage is never unlimited on a fixed-price plan (Phase 3 §11).

## AIA-018 — AI Billing Disclosure — v3
The merchant sees the active AI plan, included usage, consumed usage, and any billable additional usage. No hidden AI charges are permitted.

## AIA-019 — AI Data Isolation — v3
AI processing remains restricted to the merchant's authorized data and approved processing scope. No merchant's AI may access another merchant's data.

---

# 12. Updated Advertising Rules (`ADV`)

## ADV-001 — Advertising Product Types — v3
1. Promotional Push
2. Banner / Time-Limit Ads
3. Sponsored Discovery Placement

Indicative MVP CPM rates: Push EGP 75, Banner EGP 100, Sponsored Discovery EGP 150, per the active price registry.

## ADV-006 — Advertising Targeting — v3
Advertising targeting uses approved audience segments and contextual signals. Raw personal identifiers are not exposed to merchants. Direct electronic marketing requires the applicable lawful basis, consent, opt-out, and regulatory authorization.

## ADV-007 — Advertising Price Disclosure — v3
The merchant sees the current price schedule, projected spend, budget limit, and delivery assumptions before campaign launch.

## ADV-016 — Sponsored Discovery — v3
Paid sponsored placements may appear in Map, Explore, or search-adjacent commercial surfaces only when clearly marked as sponsored.

## ADV-017 — Organic Ranking Separation — v3
Sponsored placement must not silently alter organic ranking signals. Organic ranking continues to use its approved product ranking model.

---

# 13. Updated Data & Privacy Rules (`DAT`)

## DAT-008 — Breach Notification — v3
Personal-data breaches are handled according to applicable PDPL and Executive Regulations notification requirements, including notification to the PDPC and affected data subjects within applicable statutory periods. Operational SLAs follow current PDPC requirements, not a permanently hard-coded product rule.

## DAT-009 — Cross-Border Data Transfer — v3
Cross-border personal-data transfer requires the applicable PDPC license/permit or a legally recognized exception. User consent alone is not an automatic substitute for required regulatory authorization.

## DAT-013 — Processing Role Classification — v3
Each material personal-data flow is classified as controller, processor, or other applicable role before production use.

## DAT-014 — Marketing Consent Record — v3
Marketing consent, withdrawal, channel preference, and suppression events are retained in an auditable consent ledger.

## DAT-015 — Data Monetization Prohibition — v3
Aura does not sell identifiable user personal data to merchants or third parties. Approved commercial analytics may use aggregated or appropriately de-identified information only after legal and privacy review.

## DAT-016 — KYC/Age Verification Data Handling — v3
Identity, age-verification, KYC, sanctions/PEP screening, and source-of-funds data are collected and processed only under the PDPL and AML/CFT requirements, restricted to authorized compliance and operations roles, retained for at least five years (or longer if required), and never exposed to merchants beyond permitted status fields.

---

# 14. Monetization Rules (`MON`)

## MON-001 — Approved Revenue Sources — v3

Aura generates revenue only through approved commercial mechanisms:
1. Platform One Fee (transaction)
2. Delivery Platform Fee (11% of delivery fee; at delivery launch)
3. Merchant subscriptions (Growth / Scale / Enterprise)
4. Promotional Push campaigns
5. Banner / Time-Limit Ads
6. Sponsored Discovery placements
7. AI add-ons (AI Business Assistant / AI Sales & Booking / Enterprise AI)
8. Enterprise contracts and services
9. **Gift/donation conversion commission** (default 50% all-in; Android/web; iOS decision-gated)
10. Approved future campaign/mission monetization and integration/API services (deferred/validation-gated)

**Not revenue:** VAT, gateway fees, card-issuer fees, app-store commissions, pass-through payout/processor/FX fees, rider tips, PP reserve deposits, Purchased PP principal, Payout Balance principal, and PP/Payout breakage or forfeiture.

**Removed:** Referrer subscriptions and separate Chat Gift / Story Gift / Streaming Donation platform fees and separate withdrawal fees.

## MON-002 — Revenue Source Registry — v3
Every revenue source must exist in the active Monetization Price Registry before production billing, including the conversion commission rate version and status by platform (Android/web live; iOS decision-gated; Stage 2 commerce/payout separately gated).

## MON-003 — No Hidden Fees — v3
Every merchant-facing or user-facing charge must be disclosed before the party becomes liable for it. Only the published schedule plus documented pass-through costs (gateway, card issuer, app-store commission, licensed payout partner/processor/FX fees) may be charged. There is no separate 5% social platform fee and no separate Aura withdrawal fee.

## MON-004 — EGP Billing — v3
MVP commercial prices are denominated in EGP. PP is displayed at 1 PP = EGP 1 for internal pricing/accounting only; foreign display is indicative and never a guaranteed conversion.

## MON-005 — Subscription Billing — v3
Subscription billing follows the active plan's billing cycle. Upgrades may be prorated; downgrades take effect at the next billing cycle.

## MON-006 — Plan Entitlement — v3
Paid functionality is enforced through entitlements rather than informal feature flags: `Plan → Entitlements → Feature Access → Usage Meter → Billing`.

## MON-007 — Prepaid Advertising — v3
Campaign spend is prepaid or authorized against a merchant spending balance before delivery begins.

## MON-008 — Campaign Budget Enforcement — v3
Campaigns stop automatically when the merchant's approved campaign budget is exhausted.

## MON-009 — Price Versioning — v3
Price schedules are versioned. Existing prepaid campaigns continue under their purchased price schedule. Conversion commission rate versions and store price tiers are versioned and applied prospectively.

## MON-010 — Commercial Rule Guardrail — v3
A monetization feature may not create financial behavior that conflicts with Phase 3 guardrails (A, B, C, D) or the no-cap-forfeiture rule.

## MON-011 — AI Usage Guardrail — v3
AI usage limits are enforced technically before cost can exceed the merchant's commercial entitlement.

## MON-012 — Subscription Cancellation — v3
Cancellation stops renewal; access remains active through the paid period unless the contract states otherwise.

## MON-013 — No Automatic Paid Conversion — v3
Free trials or promotional periods may not convert into paid subscriptions without required disclosure and user/merchant authorization.

## MON-014 — Commercial Refund Rules — v3
Refunds for subscriptions, campaigns, or paid services follow the applicable published product-specific refund policy. Purchased PP refunds (Stage 2) follow `PPR-013`: store purchases via Apple/Google; web purchases via Aura support; unspent balance only to original payment method.

## MON-015 — Sponsored Placement Disclosure — v3
Paid placement is always identifiable as sponsored.

## MON-016 — No Personal Data Sale — v3
Personal-data monetization is not an Aura revenue mechanism.

## MON-017 — Enterprise Commercial Controls — v3
Enterprise contracts may include custom pricing, minimum commitments (target EGP 20,000/month), integrations, SLA, support, and implementation fees. Enterprise pricing never alters the §3.1 POF schedule or §8 guardrails for ordinary transactions; any negotiated variation requires a written amendment referencing Phase 3.

## MON-018 — Revenue Reconciliation — v3
Every billed amount must reconcile to a ledger entry, entitlement event, campaign delivery record, subscription period, transaction, conversion finalization, or contract reference.

## MON-019 — Conversion Commission Rate Changes — v3
Aura may change the gift/donation conversion commission prospectively with notice where required. The rate applied to a gift/donation is the rate disclosed and snapshotted at initiation; declined/timed-out conversions reverse with no commission. Changes never retroactively alter completed conversions or credited Payout Balance.

## MON-020 — Store Pricing Display — v3 (Stage 2)
Purchased PP in-app pricing reflects the applicable app-store commission: `In_App_Price_pre_tax = P0 ÷ (1 − store_commission_rate)`, rounded to the store's available price tier, with applicable taxes added per store rules. The UI discloses that the in-app price is higher because of store commissions (up to 30%); the web price avoids them. Store commissions are never Aura revenue.

## MON-021 — Delivery Revenue & Tip Pass-Through — v3
Delivery Platform Revenue = 11% of the delivery fee, recognized only on completed deliveries. Rider earnings = 89% of the delivery fee + 100% of tips. Tips are never Aura revenue and are ledger-backed as pass-through settlement entries. Delivery fees never enter MNS and POF never applies to delivery fees. On a delivery-fee refund, the 11% revenue is reversed; on a tip refund, the rider tip entry is reversed.

## MON-022 — Forbidden Revenue — v3
Explicitly prohibited as revenue: gateway/store/issuer markups; VAT collected; cashback breakage; PP/Payout breakage (including Promo PP expiry and deletion/ban/termination forfeiture — liability reduction or legally final extinguishment only, never forecast); PP purchase principal; Payout Balance principal; pass-through payout/processor/FX fees; sale of personal/identifiable data; unlimited AI usage on fixed-price plans; pay-to-win organic ranking; any hidden fee.

---

# 15. New Rule Family — Cashback, Promo Window & MUCM (`CWR`)

## CWR-001 — Promo Window Definition and Start Trigger — v3

**Statement:** Each verified `(user_id, merchant_id)` pair has a **Promo Window**: a three-calendar-month Aura-funded cashback window at a verified **business** merchant. It starts at the timestamp of the pair's first qualifying completed transaction:

```text
MNS ≥ EGP 150
AND transaction reaches COMPLETED
AND merchant is an active verified business merchant at transaction time
AND transaction is not fraud-flagged
```

A transaction refunded before completion never starts a window. A later refund/chargeback of the first transaction does not reset or extend the window; cashback on that transaction is clawed back. A fraud-proven transaction does not start a valid window; later-confirmed fraud may void the window for affected benefit.

**Scope:** All business merchants and users.
**Enforcement:** Backend.
**Violation:** Window started on ineligible transaction or seller type is rejected/reversed.

## CWR-002 — Promo Window Duration and Immutability — v3

**Statement:**

```text
promo_start_at   = timestamp of first qualifying completed transaction
promo_end_at     = promo_start_at + 3 calendar months   (end-of-month clamp where applicable)
promo_month_index = 1, 2, or 3 while timestamp < promo_end_at; 4+ at/after promo_end_at
```

The window is calendar-time, not "three active months." It does not pause, stretch, restart, or extend. The window record is immutable except for `VOIDED_FRAUD` status and audit append. Every transaction snapshots `promo_start_at`, `promo_end_at`, `promo_month_index`, `merchant_cashback_enabled`, and `aura_budget_status` at transaction time.

**Enforcement:** Backend.
**Violation:** Any mutation of `promo_start_at`/`promo_end_at` outside fraud void is rejected.

## CWR-003 — Per-Pair Independence and Identity Keying — v3

**Statement:** Every pair has its own clock; a user may be inside one merchant's window and after another's simultaneously. The window is keyed to verified user and merchant/business identities (business/tax registration, payout account, verified owner). Re-registration, branches, display-name changes, new devices, or new accounts do not restart the window for the same identities. Suspension/reactivation does not reset a window (unless fraud action applies).

**Enforcement:** Backend + Risk.
**Violation:** Duplicate or reset window attempts blocked and flagged.

## CWR-004 — Funding Responsibility Inside and After the Window — v3

**Statement:**

```text
Inside the pair's window, Aura budget available:
    Aura_Funded_UCB     = Base_Credited          → PROMO_PP
    Merchant_Funded_UCB = MUCM_Credited          → FUNDED_PP (if any)
Inside the pair's window, Aura budget paused:
    cover mode ON:   Aura_Funded_UCB = 0; Merchant_Funded_UCB = Base_Credited + MUCM_Credited → FUNDED_PP
    cover mode OFF:  Aura_Funded_UCB = 0; Merchant_Funded_UCB = MUCM_Credited → FUNDED_PP (already opted-in MUCM continues)
After the pair's window:
    cashback enabled:  Aura_Funded_UCB = 0; Merchant_Funded_UCB = Base_Credited + MUCM_Credited → FUNDED_PP
    cashback disabled: UCB_Final = 0
Individually listed items / PP-funded portions: UCB_Gross = MUCM = UCB_Final = 0
```

**Enforcement:** Backend + Ledger.
**Violation:** Misclassified funding source or class rejected/corrected.

## CWR-005 — Aura Budgets: Per-Merchant Cap and Guardrail D — v3

**Statement:** Aura-funded Promo base is bounded by:
- **Per-merchant Aura budget:** EGP 50,000 per calendar month per merchant across all customer Promo Windows (sub-bound of Guardrail D).
- **Guardrail D:** EGP 3,000,000 per calendar month aggregate hard ceiling unless amended.

When either is exhausted, Aura Promo base pauses for affected transactions for the remainder of that calendar month. Windows do not pause or extend; Aura funding resumes next month if the pair is still inside its window. Merchant-funded cashback and previously opted-in MUCM are excluded from both limits and continue. Cover mode may be enabled. The stricter of Guardrails A, B, D applies.

**Enforcement:** Backend + Finance.
**Violation:** Aura-funded credit exceeding budget rejected; audited.

## CWR-006 — Cover Mode — v3

**Statement:** Cover mode is an optional merchant setting that, **only during an Aura budget pause inside a pair's Promo Window**, causes the merchant to fund Base_Credited + MUCM_Credited as Funded PP while Aura-funded base is EGP 0. If cover mode is off during a pause, base cashback is not generated, while previously opted-in MUCM continues as merchant-funded. Cover mode does not extend the window; when Aura funding resumes next month inside the window, Aura again funds base and the merchant funds MUCM per setting.

**Enforcement:** Backend + Merchant UI.
**Violation:** Cover-mode charges outside a pause or beyond the pair's window rejected.

## CWR-007 — MUCM Options and Default — v3

**Statement:** Merchant User-Cashback Match (MUCM) is optional, merchant-funded, and always Funded PP. Permitted `merchant_match_rate` values are **0% (default/disabled)**, 50%, 75%, and 100% of `UCB_Gross`. MUCM is available to business merchants inside and after a pair's window (including cover mode). MUCM is EGP 0 for individually listed items and PP-funded portions. `MUCM = UCB_Gross × merchant_match_rate`.

**Enforcement:** Backend + UI.
**Violation:** Invalid rate rejected.

## CWR-008 — Cashback Configuration Versioning and Snapshot — v3

**Statement:** Cashback-enabled flag, MUCM rate, optional monthly merchant budget cap, and any time-boxed MUCM campaign are versioned with effective timestamps. Each transaction snapshots the configuration in force at transaction time; changes apply prospectively only.

**Enforcement:** Backend.
**Violation:** Retroactive application rejected.

## CWR-009 — Merchant Monthly Cashback Budget Cap — v3

**Statement:** A merchant may set an optional **monthly cashback budget cap** (advertising-budget control). When the cap is reached in a calendar month, further cashback generation for that merchant pauses (customer-facing surfaces show no cashback offer for that merchant) until the next month or until the merchant raises the cap. The cap never reduces cashback on transactions already completed.

**Enforcement:** Backend + UI.
**Violation:** Excess generation beyond the cap rejected; completed credits untouched.

## CWR-010 — Transition Visibility and Pre-Enable Prompt — v3

**Statement:** The merchant dashboard displays: number of customers currently inside Promo Windows, number rolling off in the next 30 days, Aura budget used/remaining against EGP 50,000/month, current cashback/MUCM configuration, and projected merchant cost at the merchant's category mix and MUCM setting. The system prompts the merchant to pre-enable merchant-funded cashback no later than 30 days before the earliest customer window ends, with the projected cost. Customer-facing surfaces disclose the per-user–merchant three-calendar-month Aura cashback window and post-window dependency on merchant enablement.

**Enforcement:** UI + Backend.
**Violation:** Prompt and disclosures required before relevant surfaces go live.

## CWR-011 — Merchant Charge Timing and Reserve Deposit — v3

**Statement:** The merchant is charged at generation for every PP it funds: MUCM in any period; base UCB + MUCM after the pair's window when enabled; base UCB + MUCM in cover mode during an Aura pause. The merchant is not charged for Aura-funded Promo base, for PP-funded sale portions, or for gift/donation conversion. Each merchant-funded credit is recorded as a merchant-funded cashback liability and a PP reserve deposit into the PP Redemption Reserve. Refund/chargeback clawbacks follow Phase 3 §21.

**Enforcement:** Backend + Ledger.
**Violation:** Misattributed charge reversed; merchant statement corrected.

## CWR-012 — No User-Facing Monthly Cashback Cap; Risk Ceiling — v3

**Statement:** No user-facing monthly cashback cap exists (the EGP 20,000 cap is retired). The only aggregate per-user limit is the anti-fraud risk ceiling: EGP 250,000 per calendar month and EGP 1,000,000 per year of total cashback accrual, applied via truncation under FIN-006. Truncation is not forfeiture and never affects already-credited PP.

**Enforcement:** Backend.
**Violation:** Cap-based forfeiture or a hard-coded 20K cap rejected.

## CWR-013 — PP-Funded Sales Exclusion — v3

**Statement:** No cashback is earned on PP-funded purchase portions (any class, any channel, any seller). `CFEM = CEM × (card_funded_amount / MNS)` determines eligible MNS; fully PP-funded purchases have CFEM = 0.

**Enforcement:** Backend.
**Violation:** Cashback generated on a PP-funded portion is reversed.

## CWR-014 — Individual Seller Exclusion and Reclassification — v3

**Statement:** Individually listed items have no Promo Window and no cashback/MUCM. Reclassification to business applies prospectively only; past individual transactions are not repriced and never earn cashback; a buyer's window is never backdated across individual-seller transactions.

**Enforcement:** Backend + Ops.
**Violation:** Cashback/window on an individual listing rejected.

## CWR-015 — Suspension, Reactivation and Fraud Void — v3

**Statement:** The window does not reset if the merchant changes subscription plan, enables/disables cashback or MUCM, or is suspended and later reactivated (unless fraud). Fraud-proven attempts to reset a window (new accounts, devices, or merchant identities) void Promo benefits for affected transactions and may claw back Promo PP; accounts may be frozen or banned.

**Enforcement:** Backend + Risk.
**Violation:** Reset/fraud benefits reversed; account action per Risk.

---

# 16. New Rule Family — Platform Points & Payout Balance (`PPR`)

## PPR-001 — PP Nature and Accounting Unit — v3

**Statement:** PP is a virtual item — a limited, revocable license to use a digital item inside Aura; not currency, e-money, security, property, or a claim on an external cash balance. 1 PP = EGP 1 for internal pricing, display, and accounting only; stored in integer piasters (`BIGINT`); decimal arithmetic only; no fixed non-EGP peg. PP has no monetary value outside the app and is never directly withdrawable.

**Enforcement:** Backend + Terms.
**Violation:** Any feature representing PP as cash/withdrawable rejected.

## PPR-002 — PP Classes and Class Immutability — v3

**Statement:** Internal classes: `PROMO_PP` (Aura-funded), `FUNDED_PP` (merchant-funded), `PURCHASED_PP` (user-bought; Stage 2, licensing-gated). Users see one spendable PP balance. A PP lot's class never changes to another PP class through spend, gift, donation, correction, or reversal; reversals restore the exact original class and lot. Gift/donation conversion extinguishes PP into a Payout Balance; it never credits PP to the recipient.

**Enforcement:** PP Ledger (rejects cross-class entries).
**Violation:** Class-converting entry rejected.

## PPR-003 — PP Spending Order — v3

**Statement:** PP payments consume **Promo PP first, then Funded PP, then Purchased PP**. The UI does not surface the order. Concurrent spends must atomically debit available lots; partial PP + card payments are allowed and cashback is computed on the card-funded share only.

**Enforcement:** Backend + PP Ledger.
**Violation:** Spend rejected on insufficient balance or invalid order; double-spend blocked.

## PPR-004 — PP Issuance and Backing — v3

**Statement:** PP is issued only by (a) finalized eligible cashback credit (Promo or Funded, with matching reserve deposit) or (b) completed Purchased PP purchase (Stage 2, with matching issuer mirror). No reserve/issuer backing, no issuance (FIN-023). Payout Balance is created only by finalized gift/donation conversion.

**Enforcement:** Backend + Ledger + Reconciliation.
**Violation:** Unbacked credit rejected.

## PPR-005 — No Cashback on PP-Funded Purchases — v3

**Statement:** Purchases paid wholly or partly in PP earn cashback only on the card-funded share (CWR-013; Invariant 26). Fully PP-funded purchases have CFEM = 0.

## PPR-006 — Age Eligibility — v3

**Statement:** Users must be 18+ (or local age of majority; 19+ South Korea) to buy PP (Stage 2), send gifts, send donations, or receive/withdraw a Payout Balance. Age and, where required, identity verification apply as a hard gate. Third-party resale/trading of PP is prohibited.

**Enforcement:** Backend + Compliance + Partner.
**Violation:** Transaction blocked; account action per Risk.

## PPR-007 — Gift Escrow and Conversion — v3

**Statement:** Gifts (story gifts, chat gifts) are debited from sender PP (any class, spending order) into PP Escrow with original lots for **72 hours**. On recipient acceptance/release (chat: recipient's first reply or 72-hour release): `Conversion_Commission = Gift_Amount × conversion_commission_rate` (default 50% all-in) is recognized as revenue; `Payout_Credit = Gift_Amount − Conversion_Commission` is credited to the recipient's Payout Balance (EGP), never PP. On decline or timeout within 72 hours: the exact original PP lots are returned to the sender with no commission. No separate 5% social platform fee applies.

**Enforcement:** Backend + Ledger.
**Violation:** PP credited to recipient or wrong-lot return rejected.

## PPR-008 — Donation Provisional Conversion and Decline Window — v3

**Statement:** Streaming donations (minimum EGP 5) debit/extinguish sender PP (any class) at donation and create a **provisional** Payout Balance credit (`PENDING_DECLINE`, non-withdrawable) at the same commission rate for **7 days**. If the recipient declines within 7 days: provisional credit and commission are reversed; exact original PP lots are restored to the sender. If not declined: conversion is final on day 7, commission is recognized, and the origin hold clock starts. Donations have no 72-hour escrow. A recipient cannot decline after day 7 except via refund/chargeback/fraud clawback.

**Enforcement:** Backend + Ledger.
**Violation:** Early finalization, premature withdrawal, or wrong-lot return rejected.

## PPR-009 — Conversion Commission — v3

**Statement:** Default conversion commission is **50% all-in** ("typically around 50%"), disclosed before send, versioned, and prospective. It replaces the old 5% social platform fee. No separate Aura withdrawal fee exists. Licensed payout partner/processor/FX fees are pass-through costs disclosed before confirmation and are not Aura revenue.

**Enforcement:** Backend + UI.
**Violation:** Undisclosed or duplicate fee rejected.

## PPR-010 — Payout Balance Nature — v3

**Statement:** Payout Balance is a separate EGP ledger balance representing converted, finalized gift/donation proceeds owed to the recipient, safeguarded with the licensed remittance/payout partner. It is not PP, cannot be spent at merchants, funded as a gift, transferred to another user, purchased, or converted back to PP. Created only by finalized gift/donation conversion. Withdrawal is Stage 2 only (OFF at MVP).

**Enforcement:** Backend + Ledger + Partner.
**Violation:** Spend/transfer/gift/conversion-back requests rejected.

## PPR-011 — Origin-Lot Holds — v3

**Statement:** Payout Credits are tracked by origin lot; the hold clock starts at conversion finality:

| Origin of converted PP | Hold after finality |
|---|---|
| Purchased PP | T+30 days |
| Funded PP (merchant-funded) | T+21 days |
| Promo PP (Aura-funded) | T+14 days |
| Mixed-source gift/donation | Proportional split by original lot; each lot matures separately |
| Donation (any origin) | 7-day decline window first, then origin hold |

Only matured, KYC-cleared lots are withdrawable. Donations during the decline window are provisional and non-withdrawable.

**Enforcement:** Backend + Payout Ledger.
**Violation:** Immature lot withdrawal blocked.

## PPR-012 — Payout Withdrawal, KYC/AML and Partner Rail (Stage 2) — v3

**Statement:** Withdrawal is **OFF at MVP** and Stage 2 only, executed through a CBE-licensed remittance/payment services partner to the recipient's own verified PayPal or Egyptian bank account. Requirements: minimum EGP 100; recipient 18+ (19+ South Korea); KYC/AML passed; origin holds matured; destination name-matched to verified identity; cooling period for destination changes; account not frozen; partner/processor/FX fees disclosed before confirmation. KYC tiers: None = EGP 0; Tier 1 (national ID, liveness/selfie, sanctions/PEP/adverse-media) ≤ EGP 10,000/month; Tier 2 (proof of address, source of funds/wealth, enhanced review) higher per partner/legal. No cash, crypto, third-party, or unlicensed channel. Failed/rejected payouts return to Payout Balance.

AML/CFT: Aura owns program-level obligations where confirmed (CDD/KYC, screening, monitoring, SAR/STR, ≥5-year records, MLRO, training, audit); the licensed partner owns its licensed obligations and safeguards funds. A legal opinion confirming obliged-entity allocation, remittance perimeter, MVP Payout Balance accrual permissibility, and forfeiture enforceability is a Stage 2 gate.

**Enforcement:** Backend + Compliance + Partner.
**Violation:** Withdrawal blocked until all gates pass.

## PPR-013 — Purchased PP (Stage 2, Licensing-Gated) — v3

**Statement:** Purchased PP purchases are OFF at MVP and Stage 2 only, requiring the licensed issuer/prepaid structure, app-store and web integration, legal/tax confirmation, and AML/age controls. Available via iOS App Store, Google Play, and Aura web checkout. Price: `Web_Price_pre_tax = P0`; `In_App_Price_pre_tax = P0 ÷ (1 − store_commission_rate)`, rounded up to store price tier, plus applicable tax per store rules. Users receive the same PP amount in every channel; store commissions are never Aura revenue. Age 18+ (19+ South Korea), verification, spending limits by region/payment method/account history/KYC tier. Refunds: purchases generally final; App Store/Google Play refunds are requested from and decided by the store; web refunds via Aura support; unspent balance only to original payment method; spent/gifted/converted generally non-refundable except where mandatory law requires otherwise; FX differences/non-refundable fees may reduce the refund. Chargebacks may freeze balances, create negative `PURCHASED_PP` and/or Payout Balance, trigger recovery, and ban the account. No time-based expiry while open and in good standing; deletion/ban/termination forfeits remaining PP.

**Enforcement:** Backend + Partner + Store + Compliance.
**Violation:** Purchase/refund outside the gated flow rejected.

## PPR-014 — Promo PP Inactivity Expiry — v3

**Statement:** Promo PP expires after **24 consecutive months of account inactivity**, with at least **30 days' prior notice** (in-app and email/SMS where available) stating amount and expiry date, applied lot-by-lot to all Promo PP held at expiry. Inactivity = no successful sign-in and no successful account activity (PP spend, gift/donation send, or completed transaction) for 24 months. Signing in or completing eligible account activity before the deadline resets the inactivity clock. Expiry is a liability reduction (`PP_PROMO_EXPIRY`), never revenue, never a refund or cash payout. Funded PP and Purchased PP do not time-expire while open and in good standing.

**Enforcement:** Backend + Scheduled job + Notification.
**Violation:** Expiry without notice rejected; non-Promo expiry prohibited.

## PPR-015 — Closure, Ban, Termination and Forfeiture — v3

**Statement:** Voluntary deletion has a **30-day grace period** (cancellable; normal rules apply; matured Payout Balance may be withdrawn during grace if Stage 2 is live and account not frozen). At effective deletion, all remaining PP (all classes) is forfeited without refund (`PP_FORFEITURE`) except where mandatory law requires otherwise. Ban or termination forfeits remaining PP without refund except where mandatory law requires otherwise; fraud/chargeback findings may claw back prior credits and create negative balances/debt. Payout Balance is frozen and handled under partner rules and applicable law/escheatment; forfeiture only to the extent legally permitted. No other forfeiture exists.

**Enforcement:** Backend + Compliance + Legal.
**Violation:** Forfeiture outside policy or without legal basis blocked.

## PPR-016 — Refund, Chargeback, Clawback and Negative Balances — v3

**Statement:**
- Cashback clawback reverses the exact original PP class and lot; if insufficient (spent or converted), a **negative PP balance** is created against future eligible credits/accrual, with lawful debt recovery per partner/issuer rules.
- Conversion clawback: if the PP was already converted, the recipient's Payout Balance is debited by the payout credit and the related conversion commission is reversed; if already withdrawn, a negative Payout Balance (or lawful receivable) is recorded; further payouts blocked; future conversions/payouts offset; partner recovery applies; freeze possible pending KYC/AML/fraud review.
- Chargeback on Purchased PP after spend/gift/conversion: negative `PURCHASED_PP` balance and/or negative Payout Balance, freeze, recovery, ban possible.
- Partial refund reverses proportionally.
- Full reversal within the same calendar month restores that month's risk-ceiling headroom; reversals in a later month do not.

**Enforcement:** Backend + Ledger + Risk.
**Violation:** Reversal entry outside original lot/class or duplicate clawback rejected.

## PPR-017 — Anti-Abuse and Prohibited Transfers — v3

**Statement:** Prohibited: free-form P2P transfer, third-party resale/trading, off-platform PP sales, self-gifting, self-donation, gift rings, collusive conversion, third-party payout, buy→gift→payout laundering, fake-follower tier gaming, account takeover, and synthetic identities. Controls include account-graph/device/payment-instrument/payout-account/bank-account/IP/KYC-identity link analysis; velocity caps (gross received gifts/donations ≤ EGP 50,000/day and ≤ EGP 500,000/month per recipient across all senders); per-send/per-sender limits; KYC-tier payout limits; verified-follower definition; step-up auth; change-of-destination cooling period; refund-to-original-method; source-of-funds review; sanctions/PEP/adverse-media screening. Consequences may include balance revocation, freeze, negative balance, forfeiture where legally permitted, recovery, and permanent ban.

**Enforcement:** Backend + Risk + MLRO.
**Violation:** Suspected abuse triggers restriction and review; confirmed abuse enforced.

## PPR-018 — Conversion and Withdrawal Fees Disclosure — v3

**Statement:** No separate Aura withdrawal fee. The conversion commission (default 50% all-in) is the only Aura charge on a gift/donation. Partner/processor/bank/FX fees are pass-through, disclosed before confirmation, and never Aura revenue. Aura does not set or retain FX spreads.

## PPR-019 — Stage Gating and Legal Gates — v3

**Statement:** The following are OFF at MVP and require the stated gates:
- **Payout Balance withdrawal / licensed remittance rail:** Stage 2; licensed partner agreements, legal opinion on remittance/payout perimeter, obliged-entity allocation, KYC/AML tooling, tested hold/negative-balance controls, independent AML audit.
- **MVP Payout Balance accrual:** conditional — finalized gifts/donations may accrue a non-withdrawable Payout Balance at MVP only if legal confirms accrual is permissible; otherwise social gifting/conversion defers to Stage 2.
- **Purchased PP:** Stage 2; licensing-gated, legal/tax confirmation, store/web integration, App Store anti-steering confirmation.
- **Virtual card POS:** Stage 2; CBE-licensed issuer.
- **iOS social monetization:** deferred pending App Store Guideline 3.1.1 decision; social ships Android/web at launch.
- **Legal opinion gates:** obliged-entity allocation, remittance perimeter, MVP accrual permissibility, forfeiture enforceability, age-control enforceability, store pricing/anti-steering.

**Enforcement:** Feature flags + Compliance.
**Violation:** Gated feature cannot be enabled without recorded gate approval.

## PPR-020 — Payout Balance Freeze and Lawful Handling — v3

**Statement:** Payout Balance may be frozen for KYC/AML, sanctions, fraud, chargeback, account takeover, or legal/regulatory review. A freeze does not erase the underlying records; materials are handled under partner rules and applicable law. Forfeiture of Payout Balance occurs only to the extent legally permitted; unclaimed/dormant balances follow partner rules and Egyptian unclaimed-property/escheatment law and are not Aura revenue.

**Enforcement:** Backend + Compliance.
**Violation:** Unfreeze/forfeit outside authority rejected.

---

# 16A. New Rule Families — Real-Life Expansion (`ENT`, `GAM`, `EVT`, `DTE`, `C2C`, `JOB`) — Decision #214

Commercial rules for the January 2, 2027 expansion (Phase 3 §16.7 owns all amounts; Phase 5.1 §14A owns technical enforcement). These families are additive and do not amend `CWR`/`PPR`, commerce (`COM`), or social-payment (`RWD`) rules except where explicitly stated.

## ENT-001 — Core Monetization Principle

Every core consumer feature includes a free usage limit. At the limit the consumer's only paid options are (a) the Platform Subscription for expanded/unlimited access across all features, or (b) a one-time per-use fee for that feature. Businesses receive the symmetric treatment on premium features (trial → tier upgrade or per-use). No silent conversion, no hidden fees (`MON-003` applies in full).

## ENT-002 — Free Limits Count Creations, Hosting, and Initiation — Never Participation

Locked allowances: game **creations** 2/day; group-event **hosting** 2/month; Date **initiated** meetups 2/month (18+ only). Counters are server-side per canonical user on the `Africa/Cairo` calendar. Joining a regular game or group event is always free and never consumes an allowance. Sponsored-game entry is always free and outside all allowances.

## ENT-003 — Subscription Is Usage Access Only

The consumer Platform Subscription (Phase 3 §14.1.4) never changes POF, cashback, MUCM, PP class, Promo Window, conversion commission, or ranking, and creates no Profile Unlock, follow, verified-follower count, or Payout Credit. Merchant subscription independence (`BUS-007`/`MON-006`) is mirrored for consumers.

## ENT-004 — Per-Use Fees Are Consumed Only by a Successful Gated Action

A per-use fee is charged only when its gated action succeeds (game created, event published, supervised meetup confirmed); server-side failure refunds automatically. Fees are EGP amounts from the Phase 3 registry, disclosed pre-commitment, idempotent per action, and earn no cashback.

## ENT-005 — Sponsored Exemption Must Be Server-Verifiable

A game qualifies as sponsored only when its creator is a verified business/organization/platform **and** its prize funding is recorded sponsor money/prizes. Anything else is a regular game. Sponsored status is badged and labeled everywhere it appears (`MON-015` pattern).

## GAM-001 — Two Classes of Play; Creator Eligibility

Play has exactly two classes: **regular** (user-created) and **sponsored** (business/org/platform-created). Normal users may create regular games only. A sponsor may never fund, prize, or badge a user-created game.

## GAM-002 — Regular Game Economics

Creation beyond the free daily allowance requires subscription entitlement or the per-game creation fee. Participation is free and unlimited. Regular games carry **no entry stakes and no player-funded prizes**; rewards are social (followers, badges, unlocks).

## GAM-003 — Sponsored Games and Prizes

Sponsored creation is a business premium feature (trial → tier or per-use organizer fee). Prize obligations (coupons, medals, physical or money prizes) are recorded before the game opens and fulfilled by the sponsor; money prizes are never issued as PP. Certified organizers/venues are required for physical/contact formats.

## GAM-004 — No Normal-User Money Challenges; Wagering Gated

Normal users cannot create money challenges. User-vs-user money/PP wagering is Stage 2, fail-closed OFF, pending written legal opinion — no stakes escrow may open while gated.

## GAM-005 — Game-Session GPS and Voice Safety

Live GPS and voice exist only inside an active game session under mutual in-session consent (race: mutual visibility; Hide-and-Seek: sanctioned asymmetry). Instant exit, mute, block, and report are always available; game location is discarded at game end and never feeds general presence.

## EVT-001 — Group Events Are Person Happenings, Not Business Activities

A group event is a person-hosted real-life gathering at a place/time. It is a distinct object from a business `ACTT` Activity and from a people story, and must not reuse either lifecycle.

## EVT-002 — Hosting Allowance, Free Joining

Hosting is capped at 2/month free, then subscription or per-event fee. Joining/attending is free. Host presence follows the standing app-open/visible/consent rules; events introduce no background tracking.

## DTE-001 — Date Is 18+ Only, Server-Verified

Date is unavailable to anyone not verified 18+ (local majority; 19+ South Korea) in the compliance store (`IDN-010` pattern). Supervision never substitutes for the age gate.

## DTE-002 — Trusted-Contact Supervision Is Mandatory and Event-Scoped

Every Date meetup requires a trusted contact (an app user chosen by the participant) who accepts supervision for that meetup. The trusted contact sees live location only during the event window; the participant may stop sharing instantly. No accepted supervision, no meetup.

## DTE-003 — Date Pricing and Exclusions

2 initiated meetups/month free, then subscription or the per-meetup fee (initiator-paid). Date is never served by Random, never inferred from presence/stories, and launches only after legal/safety sign-off.

## C2C-001 — Individual Sellers May List General Owned Goods

The individual-seller classification (`BUS-011`) extends to general owned items (phones, laptops, etc.). The services carve-out stands: professional services imply a business. Business-like volume triggers review and prospective reclassification (`BUS-011` anti-abuse).

## C2C-002 — C2C Economics Are the Individual-Seller Economics

Transactions through Aura bear POF ×0.70 with cashback always EGP 0 and no Promo Window (`CWR-014`). Listing is free. Merchant buying is unchanged business commerce.

## JOB-001 — Person Tasks: EGP Bids in Escrow

A consumer may post any task with an EGP bid. The bid is escrowed at acceptance; on confirmed completion the worker receives the bid minus the versioned task commission (Phase 3 parameter), and Aura recognizes only the commission. Disputes and cancellation refunds follow Phase 5.1 escrow rules.

## JOB-002 — Business Jobs: Fee Per Successful Hire

A business may post jobs in the console and pays the fixed per-successful-hire fee (Phase 3 parameter) when a hire is confirmed. Posting and applying are free.

## JOB-003 — Applicants Never Pay

No applicant-side fee, deposit, or pay-to-apply mechanic may be introduced around either hiring model.

---

# 17. Updated Rule Conflict Log

| # | Conflict | Resolution |
|---|---|---|
| 4 | Phase 5 v1 POF vs Phase 3 | Phase 3 category ladder & multiplier |
| 5 | Phase 5 v1 UCB 55% vs Phase 3 45% | Phase 3 45% of POF on CFEM |
| 6 | Phase 5 v2 20K monthly cap vs Phase 3 | **20K cap retired**; tiered CEM + risk ceiling |
| 7 | Phase 5 v2 referral tiers/match/subsidy vs Phase 3 | **Referral permanently removed**; MUCM (default 0%) replaces merchant match |
| 8 | Merchant-wide Active Merchant Month vs Phase 3 | **Per-user–merchant Promo Window** (three calendar months) |
| 9 | Funded PP withdrawable / class-preserving gifts vs Virtual Items Policy | **PP never directly withdrawable**; gifts/donations convert to Payout Balance (EGP) |
| 10 | 5% social fee + 2% withdrawal fee vs conversion commission | **Retired**; 50% all-in conversion commission, no separate withdrawal fee |
| 11 | Top-up principal as revenue vs safeguarding | **Purchased PP principal not revenue**; safeguarded with licensed partner |
| 12 | Marketing push vs PDPC consent/licensing | Regulatory requirements prevail |
| 13 | Paid discovery vs organic ranking | Sponsored placement separated |
| 14 | AI usage vs uncontrolled platform cost | AI entitlement and spend guardrail |
| 15 | Phase 5.1 20K cap / referral allocation vs Phase 3 | Phase 3 prevails; see Phase 5.1 v2 |
| 16 | Consumer Platform Subscription (access) vs merchant subscription independence (`BUS-007`) | Both are usage-entitlement products only; neither changes POF/cashback/MUCM/PP/Promo Window (`ENT-003`) |
| 17 | Creator-pays (game creation fee) vs free participation | Intentional: limits/fees count **creations/hosting/initiation only**; joining is always free (`ENT-002`, `GAM-002`) |
| 18 | Sponsored games free to enter vs business premium creation | By design: sponsor pays (prizes + organizer premium); participants never pay and never consume allowances (`GAM-003`, `ENT-005`) |
| 19 | Phase 3 §14.1.6 (subscription holder 18+) vs general feature access | §14.1.6 governs **holding** the Platform Subscription and stays in force. It does not by itself set the general account minimum age (open item, Phase 3 §27); per-feature age gates (Date, wagering) are 18+ regardless (`DTE-001`) |

---

# 18. Updated Rule Deprecation / Retirement Log

| Rule / concept | Status | Reason / replacement |
|---|---|---|
| FIN-020 Referral overage fee | DEPRECATED | Referral removed |
| FIN-019 Bonus stacking | RETIRED | Referral bonus family removed |
| RWD-007 / RWD-008 / RWD-009 / RWD-010 / RWD-014 / RWD-015 | RETIRED / DEPRECATED | Referral tiers, promotions, plan rates, ticket ceiling, crew bonuses removed |
| REF-002 / 003 / 004 / 006 / 010 / 011 / 020 / 021 / 022 / 023 / 024 / 025 | RETIRED | Monetary referral removed; non-financial attribution only (`REF-030`/`031`) |
| REF-012 / 015 / 016 / 017 | DEPRECATED | Referral subscription/ticket economics removed |
| BUS-006 welcome rate | DELETED | Category ladder |
| BUS-008 referral toggle / BUS-009 referral match / BUS-010 platform referral subsidy | RETIRED | Replaced by CWR-004/007 and REF-030 |
| IDN-009 referral tier measurement | RETIRED | No referral tiers |
| COM-011 20K cap disclosure | SUPERSEDED | No user-facing monthly cap; risk ceiling & tiered CEM disclosures (COM-011 v3) |
| RWDT/Phase 5.1 20K cap, referral allocation, merchant match of RC, platform subsidy | SUPERSEDED | Phase 5.1 v2 RWDT/CWRT/PPT rules |
| STK-004 / 007 / 011 streaks | DEFERRED | Not active in MVP; requires Phase 3/5 amendment and validation |
| "Active Merchant Month" clock | RETIRED | Per-user–merchant Promo Window |
| Funded PP withdrawal / class-preserving gifts / 5% social fee / 2% withdrawal fee | RETIRED | Virtual Items Policy; 50% all-in conversion commission; Payout Balance |
| PP top-up-only model | SUPERSEDED | Purchased PP (Stage 2) + Payout Balance architecture |

---

# 19. Governance Change

```text
21 original Phase 5 v1 families
+ MON  Monetization                         (v2)
+ CWR  Cashback, Promo Window & MUCM        (v3)
+ PPR  Platform Points & Payout Balance     (v3)
+ ENT  Entitlements & Access Pricing        (Decision #214)
+ GAM  Play / Map Games                     (Decision #214)
+ EVT  Group Events & Meetups               (Decision #214)
+ DTE  Supervised Date                      (Decision #214)
+ C2C  Person-to-Person Marketplace         (Decision #214)
+ JOB  Jobs & Tasks                         (Decision #214)
= 30 rule families
```

The `CWR` and `PPR` families are separated because the funding lifecycle and the Virtual Items/Payout rules carry distinct financial, legal, and AML obligations that must be enforceable independently of ordinary commerce. Retired rule IDs remain in the historical registry, are never reused, and must not be cited in new documentation.

---

# 20. Regulatory Alignment Amendment

The Phase 5 regulatory layer is a living compliance dependency. Relevant Egyptian frameworks include:

- **CBE** licensing and oversight for payment system operators/providers and remittance/payout partners; virtual card issuance through a CBE-licensed issuer (NymCard semi-open prepaid, POS-only).
- **PDPL Law No. 151 of 2020** and **Executive Regulations No. 816 of 2025** administered by the PDPC, including direct electronic marketing, consent, opt-out, recordkeeping, and cross-border transfer requirements.
- **ETA** VAT (14% statutory standard) and eInvoicing/eReceipt requirements; final tax classifications remain open per Phase 3 §18.4.
- **AML/CFT** obligations where confirmed: CDD/KYC, sanctions/PEP/adverse-media screening, monitoring, SAR/STR to EMLCU, ≥5-year records, MLRO, training, audit; licensed partner obligations allocated by contract.
- **App Store / Google Play** rules: store commissions (up to 30%), Purchased PP pricing, refunds via stores, and App Store anti-steering/Guideline 3.1.1 decision for iOS social.

The rulebook must avoid hard-coding temporary operational interpretations as permanent legal facts. Legal opinion confirmations are Stage 2 gates (`PPR-019`).

---

# 21. Phase 5 Commercial Principle

> **Aura may monetize access, transactions, promotion, software capabilities, gift/donation conversion, and enterprise services, but no commercial feature may silently convert a product benefit into an uncontrolled platform liability, and no feature may override the Virtual Items Policy, PP/Payout safeguarding, age, KYC/AML, or the disclosed no-cap-forfeiture rule.** Under Decision #214, access monetization (free limits → subscription or per-use) follows the same discipline: usage-only entitlements, server-enforced counters, sponsor-funded prizes with no normal-user wagering, and safety gates (18+, trusted-contact supervision) that pricing can never buy past.

---

**End of Phase 5 v3 — Commercial & Product Rules**
