# **Aura Phase 3 — Economic Model Review & Revision**

I've reviewed the existing Phase 3 model against your new commercial direction.

**The new model is economically coherent, but it requires more than replacing MRM with MUCM.** Several sections of the original document depend on referral commissions, referral matching, and platform subsidies. Those dependencies must be removed to prevent contradictory financial rules.

My understanding of your final intended model is as follows.

## **1. Confirmed commercial model**

**Period 1 — Merchant's first three active months**

Platform-funded cashback

- Aura automatically funds the base user cashback from its POF allocation.
- Base cashback is 45% of POF, calculated using CEM.
- Merchant participation is optional.
- Merchant may opt into an additional cashback match: 0%, 50%, 75%, or 100%.
- Aura's base cashback does not depend on merchant participation.
- No referral commission exists.
- No PMS exists.

**Period 2 — From the fourth active month onward**

Merchant-funded cashback

- Aura stops funding cashback.
- Cashback is disabled by default unless the merchant enables it.
- The merchant funds the base cashback, calculated using the same 45% formula.
- The merchant can optionally add MUCM at 0%, 50%, 75%, or 100%.
- Both the base cashback and additional match are merchant-funded.
- Cashback becomes part of the merchant's advertising and customer-retention expenditure.

### **The definitive formulas**

**Base User Cashback**

```
UCB_Gross = CEM × effective_pof_rate × 45%
```

**Merchant User-Cashback Match**

```
MUCM = UCB_Gross × merchant_match_rate
```

Merchant match options:

```
merchant_match_rate ∈ {0%, 50%, 75%, 100%}
```

**Total User Cashback**

```
UCB_Total = UCB_Gross + MUCM
```

**Cashback funding responsibility**

| Period                | Base UCB             | MUCM                  |
| --------------------- | -------------------- | --------------------- |
| First 3 active months | Aura                 | Merchant, if opted in |
| Month 4 onward        | Merchant, if enabled | Merchant, if opted in |

The merchant's match is an additional contribution, not a deduction from the original cashback.

## **2. Important corrections before confirming the specification**

There are five important points.

**1. CEM must not stop after three months.**

CEM means Cashback Eligible MNS. It is the calculation base and transaction cap, not a funding subsidy.

Your new model still uses:

```
UCB_Gross = CEM × effective_pof_rate × 45%
```

Therefore, CEM must remain active permanently. What stops after month three is Aura's cashback funding responsibility.

**2. Remove PMS entirely.**

There is no platform match subsidy, no 25% subsidy, and no EGP 500 subsidy cap. MUCM replaces MRM as an optional merchant-funded cashback mechanism, not as a referral mechanism.

**3. Remove the entire monetary referral commission architecture.**

This means removing:

- RC and UCBIR.
- MRM.
- Referral commission tiers.
- Referral reward windows and monetary eligibility rules.
- Referrer reward subscriptions.
- Performance bonuses calculated from referral commission.
- Crew and crew leader commission bonuses.
- Referral financial ledger entries.
- Referral-specific clawback calculations.

Referral codes can still exist as non-financial acquisition attribution if you want to measure customer acquisition, but they must not generate financial rewards under this model.

**4. Separate platform-funded and merchant-funded incentives.**

This is essential for the economic guardrails.

During the first three months:

```
Aura_Funded_UCB = UCB_GrossMerchant_Funded_UCB = MUCMPTC = POF - Aura_Funded_UCB
```

From month four:

```
Aura_Funded_UCB = 0Merchant_Funded_UCB = UCB_Gross + MUCMPTC = POF
```

The above PTC formulas are before any other platform-funded bonuses or transaction-specific expenses.

**5. Merchant participation must be optional in both periods.**

The first three months do not require a merchant match.

After month three, the merchant must explicitly enable cashback for it to become active. The default must be disabled.

## **3. Revised authoritative economic specification**

Below is the replacement wording for the affected economic sections. The existing category ladder, subscription prices, CEM tiers, payment architecture, accounting precision, and unrelated discovery/privacy specifications remain unchanged unless explicitly identified below.

### **2. Canonical Formula Model — Replacement**

#### **2.1 Base Definitions**

The following definitions remain unchanged:

```
MNS = Gross Sale Price - Merchant-funded DiscountPOF = MNS × effective_pof_rateeffective_pof_rate = category_rate × seller_multiplier
```

CEM remains the existing tiered Cashback Eligible MNS calculation:

```
CEM = IFS(    MNS >= 10_000_000, min(MNS, 10_000_000),    MNS >= 1_000_000,  min(MNS, 1_000_000),    TRUE,              min(MNS, 100_000))
```

#### **Cashback Calculation**

```
UCB_Gross = CEM × effective_pof_rate × 45%
```

#### **Merchant User-Cashback Match (MUCM)**

MUCM is an optional merchant-funded contribution that increases the cashback received by customers.

```
MUCM = UCB_Gross × merchant_match_rate
```

Allowed merchant match rates:

| Merchant preference | Match rate |
| ------------------- | ---------- |
| Default / Disabled  | 0%         |
| Optional            | 50%        |
| Optional            | 75%        |
| Optional            | 100%       |

The merchant independently chooses whether to participate. Participation is never mandatory.

#### **Total Cashback**

```
UCB_Total = UCB_Gross + MUCM
```

The final credited cashback is subject to the user's remaining monthly cashback allowance:

```
UCB_Final = min(    UCB_Total,    user's remaining monthly cashback allowance)
```

For allocation purposes, the base UCB takes priority over MUCM. If the monthly allowance is insufficient to cover both, the additional merchant match is reduced first.

#### **Cashback Funding — First Three Active Months**

During the merchant's first three active months:

```
Aura_Funded_UCB = UCB_GrossMerchant_Funded_UCB = MUCM
```

Aura funds the base cashback as a temporary platform launch and merchant acquisition incentive.

The merchant may optionally contribute additional cashback through MUCM.

#### **Cashback Funding — From Month Four Onward**

From the fourth active month:

```
Aura_Funded_UCB = EGP 0Merchant_Funded_UCB = UCB_Gross + MUCM
```

The merchant must explicitly enable cashback to activate this arrangement.

If cashback is disabled:

```
UCB_Gross = EGP 0MUCM = EGP 0UCB_Final = EGP 0
```

The merchant-funded cashback calculation uses the same CEM, effective POF rate, and 45% base calculation.

#### **Platform Transaction Contribution**

Before other platform-funded bonuses:

```
PTC = POF - Aura_Funded_UCB
```

After platform-funded bonuses:

```
PTC_Final = (    POF    - Aura_Funded_UCB    - Performance Bonus    - Other Platform-Funded Incentives)
```

Merchant-funded cashback is excluded from Aura's platform-funded incentive expenses.

### **2.2 Economic Guardrails — Replacement**

Aura maintains two binding economic guardrails.

**Guardrail A — Minimum Platform Transaction Contribution**

```
PTC_Final >= category_floor_rate × MNS
```

The existing per-category floor table remains unchanged.

**Guardrail B — Maximum Platform-Funded Incentives**

```
Platform_Funded_Incentives <= 50% of POF
```

Platform-funded incentives include:

- Aura-funded base UCB during the first three active merchant months.
- Any other explicitly approved platform-funded bonuses.

Merchant-funded MUCM and merchant-funded base cashback are excluded.

**Guardrail Priority Rule**

Both guardrails must be satisfied. If their application conflicts, the stricter constraint applies.

No merchant cashback configuration, promotional campaign, or platform-funded incentive may violate either guardrail.

### **2.3 Verification of Guardrail Compatibility — Replacement**

The maximum standard Aura-funded cashback allocation is 45% of POF.

| Component                                          | First 3 months | Month 4 onward |
| -------------------------------------------------- | -------------- | -------------- |
| Aura-funded UCB                                    | 45.0000%       | 0%             |
| Platform match subsidy                             | 0%             | 0%             |
| Referral commission                                | 0%             | 0%             |
| **Total platform-funded cashback**                 | **45.0000%**   | **0%**         |
| Remaining POF contribution before other incentives | 55.0000%       | 100.0000%      |

Both guardrails pass

The lowest category's Guardrail A floor is 50% of its POF.

During the first three months:

```
PTC = POF × 55%
```

Therefore:

```
55% >= 50%
```

From month four onward, the platform does not fund cashback:

```
PTC = POF
```

Therefore:

```
100% >= 50%
```

The platform-funded incentive ceiling is also respected:

- First three months: 45% of POF.
- Month four onward: 0% of POF for cashback.

**Important:** These checks assume no additional platform-funded bonuses. Any future platform-funded incentive must be checked against both guardrails independently.

### **2.4 Eligibility Rules — Replacement**

| Rule                                          | Threshold                                               |
| --------------------------------------------- | ------------------------------------------------------- |
| Minimum transaction for cashback              | MNS ≥ EGP 150                                           |
| Maximum cashback-eligible MNS per transaction | Tiered: EGP 100,000 / EGP 1,000,000 / EGP 10,000,000    |
| Maximum cashback credit per user per month    | EGP 20,000                                              |
| Cashback funding, months 1–3                  | Aura-funded base UCB                                    |
| Merchant cashback match                       | Optional: 0% / 50% / 75% / 100%                         |
| Cashback funding, month 4 onward              | Merchant-funded, subject to opt-in                      |
| Merchant cashback default                     | Disabled after initial three active months              |
| Referral commission                           | Removed                                                 |
| Platform Match Subsidy                        | Removed                                                 |
| Virtual card POS eligibility                  | Merchant must be active Aura-signed at transaction time |

## **4. Section 5 — Cashback Engine (Replacement)**

### **5.1 Cashback Pool**

The cashback engine uses a fixed base cashback calculation equal to 45% of the POF applied to CEM.

| Attribute                                 | Value                                           |
| ----------------------------------------- | ----------------------------------------------- |
| Base cashback share                       | 45% of POF                                      |
| Additional merchant match                 | Optional                                        |
| Merchant match rates                      | 0% / 50% / 75% / 100%                           |
| First three active months                 | Aura funds base cashback                        |
| First three active months, merchant match | Merchant-funded if enabled                      |
| From month four                           | Merchant funds base cashback and optional match |
| Default merchant match                    | 0%                                              |
| Default cashback after month three        | Disabled                                        |
| Monthly user cashback credit limit        | EGP 20,000                                      |
| Expiry                                    | No expiry during active use                     |
| Inactivity expiry                         | After 24 consecutive months, with prior notice  |
| Payout form                               | In-app promotional credit                       |
| Cash withdrawal                           | Not available in MVP                            |
| Transfer between users                    | Not available in MVP                            |

### **5.2 Cashback Funding Lifecycle**

**First three active months**

Aura automatically activates the launch cashback program for eligible transactions.

```
UCB_Gross = CEM × effective_pof_rate × 45%MUCM = UCB_Gross × merchant_match_rateUCB_Total = UCB_Gross + MUCMAura_Funded_UCB = UCB_GrossMerchant_Funded_UCB = MUCM
```

The merchant's match rate defaults to 0%.

A merchant choosing 50%, 75%, or 100% increases the total cashback offered to customers without changing Aura's base funding obligation.

**From the fourth active month**

The temporary Aura-funded cashback program ends.

Cashback must be explicitly enabled by the merchant.

```
IF merchant_cashback_enabled:    UCB_Gross = CEM × effective_pof_rate × 45%    MUCM = UCB_Gross × merchant_match_rate    UCB_Total = UCB_Gross + MUCM    Aura_Funded_UCB = 0    Merchant_Funded_UCB = UCB_TotalELSE:    UCB_Gross = 0    MUCM = 0    UCB_Total = 0
```

The merchant is responsible for the entire cashback amount.

### **5.3 Cashback Liability Controls**

The following three controls remain:

1. Tiered per-transaction CEM cap.
2. EGP 20,000 monthly cashback allowance per user.
3. Cashback finalization only after the underlying transaction reaches the required settlement state.

The monthly allowance applies to the total cashback credited to the user, regardless of whether Aura or the merchant funds it.

### **5.4 Merchant Cashback as an Advertising Mechanism**

After the initial three active months, merchant-funded cashback becomes an optional commercial and advertising instrument.

The merchant can use cashback to:

- Attract new customers.
- Encourage repeat purchases.
- Differentiate its business from competitors.
- Increase the perceived value of its products and services.
- Improve customer retention.

The merchant's chosen match rate determines the additional cashback offered to customers.

The merchant is responsible for the associated expenditure.

## **5. Section 6 — Referral Engine**

**Remove the entire monetary referral engine from Phase 3.**

No referral commission is calculated, allocated, credited, or settled.

No user receives monetary rewards for referring customers.

No referral tier generates financial compensation.

If referral attribution is retained for marketing analytics, it must be non-financial and must not create any transaction-level liability.

## **6. Section 7 — Merchant Referral Match**

**Remove the entire section.**

Replace it with:

### **7. Merchant User-Cashback Match (MUCM)**

#### **7.1 Merchant Match Configuration**

MUCM is an optional merchant-funded cashback contribution.

| Merchant Match | Meaning                                     |
| -------------- | ------------------------------------------- |
| 0% — Default   | Merchant contributes no additional cashback |
| 50%            | Merchant adds 50% of the base UCB           |
| 75%            | Merchant adds 75% of the base UCB           |
| 100%           | Merchant adds 100% of the base UCB          |

```
MUCM = UCB_Gross × merchant_match_rate
```

The merchant may select one of the available rates through its commercial agreement or merchant configuration.

#### **7.2 First Three Active Months**

During the launch period:

- Aura funds 100% of the base UCB.
- The merchant may optionally fund MUCM.
- Merchant participation is not mandatory.
- No referral commission or platform subsidy applies.

#### **7.3 From Month Four Onward**

After the initial period:

- Aura stops funding the base UCB.
- The merchant must enable cashback.
- The merchant funds 100% of the base UCB.
- The merchant may optionally enable MUCM.
- The selected MUCM rate increases the total customer cashback.

The merchant's base cashback and MUCM are both merchant-funded advertising expenditures.

## **7. Sections to remove entirely**

The following sections are no longer part of the Phase 3 economic model.

| Original section                     | Required action   |
| ------------------------------------ | ----------------- |
| §6 Referral Engine                   | Remove            |
| §7 Merchant Referral Match           | Replace with MUCM |
| §8 Referrer Subscription Plans       | Remove            |
| §9 Monthly Performance Bonus         | Remove            |
| §7.3 Merchant Referral Promotions    | Remove            |
| Appendix B — Referral Tier Reference | Remove            |
| Appendix C — Bonus Reference         | Remove            |

This also removes the associated referral commission tiers, referral reward calculations, and commission-based crew incentives.

Merchant subscriptions (§4), POF (§3), and advertising pricing (§23) remain.

## **8. Section 10 — Virtual Card POS Payments**

The virtual card architecture remains, but its cashback decision logic must change.

### **10.4 Conditional Cashback and POF Logic — Replacement**

```
Step 1: Virtual card payment is initiated at POS terminal.Step 2: Transaction data is received from the PSP/acquirer.Step 3: System verifies merchant signing and active status.IF merchant is Aura-signed AND active:    MNS = POS transaction amount          excluding VAT, gateway fees,          and separately identified charges    POF = MNS × effective_pof_rate    CEM = tiered_cashback_eligible_mns(MNS)    UCB_Gross = CEM × effective_pof_rate × 45%    IF merchant_active_month <= 3:        Aura_Funded_UCB = UCB_Gross        MUCM = UCB_Gross × merchant_match_rate        Merchant_Funded_UCB = MUCM    ELSE:        IF merchant_cashback_enabled:            Aura_Funded_UCB = 0            UCB_Gross = CEM × effective_pof_rate × 45%            MUCM = UCB_Gross × merchant_match_rate
```

### **10.5 Economic Treatment — Replacement**

| Component           | Treatment                                          |
| ------------------- | -------------------------------------------------- |
| MNS                 | Existing definition                                |
| POF                 | Existing category-based rates                      |
| CEM                 | Existing tiered calculation                        |
| Base UCB            | Aura-funded months 1–3; merchant-funded thereafter |
| MUCM                | Optional merchant-funded additional cashback       |
| Referral Commission | Removed                                            |
| MRM                 | Removed                                            |
| PMS                 | Removed                                            |
| Card issuer fee     | Pass-through cost                                  |
| Guardrails          | Apply to platform-funded incentives                |

## **9. Section 11 — Merchant Economics Guardrails**

Replace the existing merchant financial breakdown with:

```
Gross Sale
− Merchant Discount
= MNS

POF
VAT on POF
Gateway Fee

Merchant Cashback (if applicable):
    Base UCB (from month four)
    MUCM (if enabled)

= Total Merchant Cost
```

The first three active months have a different funding arrangement:

```
Gross Sale
− Merchant Discount
= MNS

POF
VAT on POF
Gateway Fee

Optional Merchant Cashback:
    MUCM only

= Total Merchant Cost
```

Aura pays the base cashback during the initial period.

From month four, Aura no longer funds cashback.

### **11.1 Platform Protection — Replacement**

| Control                                | Maximum / Minimum               |
| -------------------------------------- | ------------------------------- |
| POF rate                               | Existing category ladder        |
| Guardrail A                            | PTC ≥ category floor × MNS      |
| Base cashback                          | 45% of POF                      |
| CEM                                    | Existing tiered caps            |
| User cashback/month                    | EGP 20,000                      |
| MUCM                                   | Optional: 0% / 50% / 75% / 100% |
| Aura-funded cashback period            | First 3 active months           |
| Aura-funded cashback after month 3     | EGP 0                           |
| Merchant-funded cashback after month 3 | Base UCB + MUCM, if enabled     |
| Platform-funded incentive cap          | 50% of POF                      |

## **10. Section 16 — Ledger Architecture**

The ledger structure must reflect the removal of monetary referrals and the introduction of two cashback funding sources.

### **16.1 User Reward Ledger**

Retain:

- Cashback credits.
- Cashback spending.
- Cashback reversals.
- Inactivity expirations.
- Fraud clawbacks.

Add funding-source metadata:

```
{
  "cashback_type": "BASE_UCB | MUCM",
  "funding_source": "AURA | MERCHANT",
  "merchant_id": "UUID",
  "merchant_active_month": 1,
  "merchant_match_rate": 0.50,
  "reference_txn_id": "UUID"
}
```

### **16.2 Merchant Ledger**

Tracks:

- MNS.
- POF.
- VAT.
- Gateway fees.
- Base cashback liability from month four.
- MUCM liability.
- Refunds.
- Chargebacks.
- Settlement references.

Replace `MRM` with separate entries for:

```
MERCHANT_BASE_UCB
MUCM
```

### **16.3 Platform Ledger**

Tracks:

- POF revenue.
- Aura-funded UCB allocation.
- Subscription revenue.
- Advertising revenue.
- Refund reserves.
- Other approved platform-funded incentives.

Remove:

```
PLATFORM_MATCH_SUBSIDY
REFERRAL_COMMISSION_EXPENSE
CREW_BONUS_EXPENSE
CREW_LEADER_BONUS_EXPENSE
```

### **16.4 Referral Ledger**

Remove the financial Referral Ledger entirely.

If non-financial referral attribution is retained, it belongs in the acquisition/marketing analytics domain, not the financial ledger architecture.

### **16.5 Tax Ledger**

Remains unchanged, subject to the final tax classification of merchant-funded cashback and promotional credits.

## **11. Section 18 — Money Flow**

### **18.1 Transaction — Replacement**

```
1. Customer initiates payment.
2. Licensed PSP processes payment.
3. Transaction becomes PAID.
4. Merchant signing status is verified (POS).
5. MNS is calculated.
6. POF is calculated.
7. CEM is selected.
8. Merchant active month is determined.
9. Cashback funding responsibility is determined.

10. IF merchant is in first three active months:
       Aura funds base UCB.
       Merchant optionally funds MUCM.

11. ELSE:
       IF merchant cashback is enabled:
           Merchant funds base UCB.
           Merchant optionally funds MUCM.
       ELSE:
           No cashback is generated.

12. Monthly cashback allowance is applied.
13. Economic guardrails are enforced.
14. Financial ledger entries are created.
15. Transaction enters settlement eligibility.
```

### **18.2 Settlement — Replacement**

```
Merchant Receivable
Platform Fee
VAT
Gateway Fee

Merchant Base UCB (from month four, if enabled)
MUCM (if enabled)

Refund / Adjustment
Settlement Reference
```

During the initial three months, Aura's cashback allocation is recorded as a platform expense rather than a merchant settlement deduction.

## **12. Section 21 — Refunds, Reversals & Chargebacks**

Replace the existing referral-dependent table.

| Scenario                    | POF                 | VAT          | Aura UCB     | Merchant Base UCB | MUCM         |
| --------------------------- | ------------------- | ------------ | ------------ | ----------------- | ------------ |
| Full pre-settlement refund  | Reversed            | Reversed     | Reversed     | Reversed          | Reversed     |
| Full post-settlement refund | Debit / adjustment  | Adjustment   | Clawed back  | Clawed back       | Clawed back  |
| Partial refund              | Proportional        | Proportional | Proportional | Proportional      | Proportional |
| Chargeback                  | Reversed / adjusted | Adjusted     | Clawed back  | Clawed back       | Clawed back  |

### **21.1 Clawback Rules**

Cashback credits, whether funded by Aura or the merchant, are reversible.

- Aura-funded cashback is reversed against the platform-funded allocation.
- Merchant-funded base cashback is reversed against the merchant's cashback liability.
- MUCM is reversed against the merchant's additional cashback liability.
- If an applicable balance is insufficient, a negative balance is created to offset future eligible transactions or earnings, subject to the applicable contractual and settlement rules.

All reversals must reference the original financial event.

## **13. Section 22 — Anti-Fraud Economics**

Retain the existing anti-fraud protections and remove referral-specific controls.

Add:

| Threat                                       | Mitigation                                                     |
| -------------------------------------------- | -------------------------------------------------------------- |
| Cashback funding manipulation                | Verify merchant active-month status against activation records |
| Merchant cashback configuration manipulation | Versioned merchant configuration and effective timestamps      |
| MUCM abuse                                   | Validate the match rate against permitted values               |
| Cashback budget exhaustion                   | Enforce monthly allowance and merchant funding limits          |
| Cashback duplication                         | Idempotent transaction-based credit generation                 |
| Merchant cashback reversal abuse             | Original-entry references and auditable reversal events        |

## **14. Section 28 — Phase 3 Economic Invariants**

Replace the old invariants with:

```
1.  POF = MNS × effective_pof_rate.

2.  Base UCB = CEM × effective_pof_rate × 45%.

3.  MUCM = UCB_Gross × merchant_match_rate.

4.  Merchant match rate must be one of:
    0%, 50%, 75%, or 100%.

5.  MUCM is optional and merchant-funded.

6.  During the first three active months:
    Aura funds 100% of base UCB.

7.  During the first three active months:
    Merchant optionally funds MUCM.

8.  From the fourth active month:
    Aura-funded cashback = EGP 0.

9.  From the fourth active month:
    Merchant must explicitly enable cashback.

10. From the fourth active month:
    Merchant funds base UCB and optional MUCM.

11. CEM remains active permanently.
    The end of Aura's launch subsidy does not remove
    the CEM calculation or its transaction caps.

12. Total credited cashback cannot exceed
    the user's remaining monthly cashback allowance.

13. Base UCB takes priority over MUCM
    when applying the monthly allowance.

14. Aura-funded incentives cannot exceed 50% of POF.

15. PTC_Final must remain at or above
    category_floor_rate × MNS.

16. Merchant-funded cashback is excluded
    from platform-funded incentive calculations.

17. No referral commission, MRM, or PMS exists.

18. All financial events are append-only and auditable.

19. Gateway costs are not Aura revenue.

20. VAT is not Aura revenue.

21. Virtual card POS transactions only trigger
    POF and cashback when the merchant is
    active and Aura-signed.

22. Virtual card issuer fees are pass-through costs.
```

## **15. Section 29 — Phase 1 Principles → Phase 3 Resolutions**

Replace the old referral-related resolutions.

| Phase 1 Principle                          | Revised Phase 3 Resolution                                                          |
| ------------------------------------------ | ----------------------------------------------------------------------------------- |
| Aura earns primarily from POF              | Confirmed                                                                           |
| Cashback is a marketplace mechanism        | Base UCB = 45% of POF                                                               |
| Cashback is governed centrally             | Aura controls the formula and eligibility; merchant controls optional participation |
| Users see cashback in EGP                  | Confirmed                                                                           |
| Cashback is in-app credit                  | Confirmed                                                                           |
| Cashback does not expire during active use | Confirmed                                                                           |
| Referral is controlled acquisition         | No monetary referral commissions; optional non-financial attribution                |
| Merchant match is optional                 | Confirmed; MUCM at 0% / 50% / 75% / 100%                                            |
| Temporary platform-funded cashback         | Aura funds base UCB for first three active months                                   |
| Permanent platform-funded cashback         | Removed                                                                             |
| Merchant-funded cashback                   | Required funding source after the initial three months, subject to merchant opt-in  |
| Platform-funded incentives ≤ 50% POF       | Confirmed                                                                           |
| Transaction contribution floor             | Confirmed                                                                           |
| Financial events are append-only           | Confirmed                                                                           |
| Integer piaster storage                    | Confirmed                                                                           |

## **16. Appendix A — Formula Reference**

Replace the original Appendix A with:

```
# TRANSACTION ECONOMICSMNS = Gross Sale - Merchant Discounteffective_pof_rate = category_rate × seller_multiplierPOF = MNS × effective_pof_rate# CASHBACK ELIGIBLE MNSCEM = IFS(    MNS >= 10_000_000, min(MNS, 10_000_000),    MNS >= 1_000_000,  min(MNS, 1_000_000),    TRUE,              min(MNS, 100_000))# BASE CASHBACKUCB_Gross = CEM × effective_pof_rate × 45%# MERCHANT USER-CASHBACK MATCHMUCM = UCB_Gross × merchant_match_ratemerchant_match_rate ∈ {0%, 50%, 75%, 100%}# TOTAL CASHBACKUCB_Total = UCB_Gross + MUCMUCB_Final = min(    UCB_Total,
```

## **17. Appendix D — Ledger Schema Changes**

The existing ledger schemas must be updated.

| Ledger             | Required changes                                     |
| ------------------ | ---------------------------------------------------- |
| User Reward Ledger | Add cashback funding source and cashback type        |
| Merchant Ledger    | Replace MRM with MERCHANT_BASE_UCB and MUCM          |
| Platform Ledger    | Remove platform subsidy and referral expense entries |
| Payment Clearing   | Retain existing structure                            |
| Referral Ledger    | Remove financial ledger entirely                     |
| Tax Ledger         | Retain, subject to final cashback tax classification |

Recommended revised entry types:

**User Reward Ledger**

```
CASHBACK_CREDIT
CASHBACK_SPEND
CASHBACK_CLAWBACK
CASHBACK_EXPIRY
```

**Merchant Ledger**

```
SALE
POF
VAT
GATEWAY_FEE
MERCHANT_BASE_UCB
MUCM
REFUND
CHARGEBACK
SETTLEMENT
```

**Platform Ledger**

```
POF_REVENUE
AURA_UCB_EXPENSE
PLAN_FEE_REVENUE
AD_REVENUE
REFUND_RESERVE
```

## **18. Appendix E — Revised Worked Examples**

These examples demonstrate the new funding structure.

### **Example 1 — First Three Active Months, No Merchant Match**

**Transaction:** EGP 400, C3 Retail, 8% POF.

| Component                | Amount        |
| ------------------------ | ------------- |
| MNS                      | EGP 400.00    |
| POF                      | EGP 32.00     |
| VAT (14%)                | EGP 4.48      |
| Base UCB                 | EGP 14.40     |
| MUCM (0%)                | EGP 0.00      |
| **Customer cashback**    | **EGP 14.40** |
| Aura-funded cashback     | EGP 14.40     |
| Merchant-funded cashback | EGP 0.00      |
| **PTC**                  | **EGP 17.60** |

### **Example 2 — First Three Active Months, 100% Merchant Match**

| Component                | Amount        |
| ------------------------ | ------------- |
| MNS                      | EGP 400.00    |
| POF                      | EGP 32.00     |
| Base UCB                 | EGP 14.40     |
| MUCM (100%)              | EGP 14.40     |
| **Customer cashback**    | **EGP 28.80** |
| Aura-funded cashback     | EGP 14.40     |
| Merchant-funded cashback | EGP 14.40     |
| **PTC**                  | **EGP 17.60** |

### **Example 3 — From Month Four, Cashback Disabled**

| Component                | Amount        |
| ------------------------ | ------------- |
| MNS                      | EGP 400.00    |
| POF                      | EGP 32.00     |
| Aura-funded cashback     | EGP 0.00      |
| Merchant-funded cashback | EGP 0.00      |
| **Customer cashback**    | **EGP 0.00**  |
| **PTC**                  | **EGP 32.00** |

### **Example 4 — From Month Four, Merchant Cashback Enabled, No Match**

| Component                | Amount        |
| ------------------------ | ------------- |
| MNS                      | EGP 400.00    |
| POF                      | EGP 32.00     |
| Base UCB (45%)           | EGP 14.40     |
| MUCM (0%)                | EGP 0.00      |
| **Customer cashback**    | **EGP 14.40** |
| Aura-funded cashback     | EGP 0.00      |
| Merchant-funded cashback | EGP 14.40     |
| **PTC**                  | **EGP 32.00** |

### **Example 5 — From Month Four, Merchant Cashback Enabled, 100% Match**

| Component                | Amount        |
| ------------------------ | ------------- |
| MNS                      | EGP 400.00    |
| POF                      | EGP 32.00     |
| Base UCB                 | EGP 14.40     |
| MUCM (100%)              | EGP 14.40     |
| **Customer cashback**    | **EGP 28.80** |
| Aura-funded cashback     | EGP 0.00      |
| Merchant-funded cashback | EGP 28.80     |
| **PTC**                  | **EGP 32.00** |

The merchant pays EGP 28.80 in cashback, which is equivalent to 90% of POF. This is merchant-funded and does not reduce Aura's PTC.

## **19. Appendix F — Commercial Model Summary**

Replace the existing commercial model summary.

```
PRIMARY PLATFORM REVENUE

1. Platform One Fee (POF)
2. Merchant Subscriptions
3. Advertising / Promotional Campaigns
4. Enterprise Services


PRIMARY VARIABLE PLATFORM COSTS

1. Aura-funded Base Cashback (first 3 active months)
2. Refund / Chargeback losses
3. Fraud losses
4. Other approved platform-funded incentives


MERCHANT-FUNDED COSTS

1. POF
2. VAT
3. Gateway Fee
4. Base UCB (from month four, if enabled)
5. MUCM (if enabled)
6. Virtual Card Issuer Fee (pass-through)


CORE ECONOMIC FORMULA

Platform Contribution
=
POF
- Aura-funded Base UCB
- Other Platform-funded Incentives


CASHBACK FUNDING RULES

1. Aura funds base UCB during the first three active months.

2. Merchant may optionally contribute MUCM
   during the first three active months.

3. From month four, Aura-funded cashback = 0.

4. Merchant must explicitly enable cashback.

5. Merchant funds the base UCB and optional MUCM.

6. CEM and its tiered transaction caps remain active.


ECONOMIC SAFETY RULES

1. PTC must remain above the category floor.

2. Platform-funded incentives cannot exceed 50% of POF.

3. Merchant-funded cashback is excluded from
   platform-funded incentive calculations.

4. MUCM cannot exceed 100% of base UCB.

5. Monthly user cashback cannot exceed EGP 20,000.

6. Referral commissions and platform match subsidies
   do not exist in this model.
```

## **20. Final Phase 3 Position — Replacement**

Aura's commercial model is based on a category-scheduled Platform One Fee (POF), with a controlled cashback mechanism designed to support customer acquisition, merchant collaboration, and customer retention.

Aura introduces a temporary platform-funded cashback program during each merchant's first three active months.

During this initial period, Aura automatically funds the customer's base cashback allocation, calculated as 45% of the transaction's POF applied to Cashback Eligible MNS (CEM).

Merchants may independently choose to contribute additional cashback through the Merchant User-Cashback Match (MUCM). Merchant participation is optional, with available match rates of 0%, 50%, 75%, and 100%.

This initial arrangement allows Aura to finance customer incentives as part of its platform launch strategy, reducing the initial financial commitment required from merchants and encouraging commercial collaboration.

Starting from the fourth active month, Aura's cashback funding responsibility ends.

Merchants may then explicitly enable cashback as an optional advertising and customer-retention mechanism. When enabled, the merchant funds the base cashback allocation and may additionally contribute MUCM to increase the total cashback offered to customers.

The cashback calculation remains consistent across both periods. The difference is exclusively the funding responsibility.

The referral commission model, Merchant Referral Match (MRM), and Platform Match Subsidy (PMS) are permanently removed from the economic architecture.

Aura does not depend on referral commissions, referral subscriptions, or referral-based bonuses for its transaction economics.

The core transaction remains economically viable through POF, with platform-funded cashback limited to the initial merchant launch period and merchant-funded cashback operating thereafter only when explicitly enabled.

**The fundamental commercial distinction is: Aura funds initial customer acquisition; merchants fund ongoing customer cashback as an optional advertising investment.**

# **21. Final verification and outstanding decisions**

New economic direction confirmed

The revised formulas are mathematically consistent with the existing POF category ladder and the 50% platform-funded incentive ceiling.

However, I would not label the entire Phase 3 document definitive until these remaining implementation details are settled.

| Item                    | Required decision                                                                        |
| ----------------------- | ---------------------------------------------------------------------------------------- |
| Active-month definition | Define whether months are calendar months or consecutive 30-day periods                  |
| Merchant inactivity     | Decide whether pausing a merchant pauses its three-month launch period                   |
| Cashback activation     | Define whether merchant activation takes effect immediately or from the next transaction |
| MUCM configuration      | Allow merchant to change its rate, with changes applying prospectively                   |
| Monthly cap             | Base UCB has priority over MUCM when the allowance is insufficient                       |
| Cashback liability      | Confirm settlement and funding collection mechanism for merchant-funded credits          |
| Tax treatment           | Obtain final Egyptian tax classification for merchant-funded cashback                    |

**One particularly important implementation detail:** the three-month launch period should be tied to the merchant's activation date and stored as a historical, auditable value. It should not be calculated from the current calendar month alone.

Also, the original Phase 3 contains several unrelated regulatory and tax assertions that I have not independently revalidated here. They should not be treated as legally confirmed merely because the economic formulas have been corrected.

**My confirmation:** The new model should use UCB + MUCM, with Aura funding base UCB for the first three active months and the merchant funding both base UCB and optional MUCM thereafter. CEM remains permanent. MRM, RC, PMS, and the monetary referral commission architecture are removed.

The text above provides the replacement specification for the affected sections; it is not yet a verbatim reproduction of every unchanged section and appendix of the original 33-section document.