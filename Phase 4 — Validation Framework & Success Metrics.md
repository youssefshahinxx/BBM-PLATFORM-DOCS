# Aura — Phase 4: Validation Framework & Success Metrics

**Date:** September 23, 2026
**Document Status:** Locked Specification
**Parent Document:** Phase 2.1 — Product Definition, Validation & Specification
**Related Documents:** Phase 1 — Product Strategy & Technical Definition; Phase 2 — Problem Validation & Market Evidence; Phase 3 — Business Model & Economics; Phase 3.1 — Monetization Architecture & Revenue Sources; Phase 4.1 — Go-to-Market Strategy; Phase 5 — Commercial & Product Rules

---

# 1. Purpose

Phase 4 defines how Aura determines whether the product is working before committing significant resources to broader rollout.

The purpose is not to generate attractive metrics.

The purpose is to determine whether the fundamental assumptions behind Aura are supported by real evidence.

The validation system measures five questions:

```text
1. Is the problem real?
2. Do businesses and users adopt the product?
3. Does discovery produce meaningful action?
4. Does action produce real commerce?
5. Does that commerce create sustainable value?
```

Aura is not considered validated because it has:

* downloads,
* registered accounts,
* large impressions,
* many businesses listed,
* or high GMV generated through incentives.

Validation requires evidence that the marketplace creates useful behavior **without depending on artificial or economically unsustainable activity**.

---

# 2. Validation Philosophy

## VAL-001 — Evidence Over Opinion

Product decisions must be supported by observed behavior, measured outcomes, or clearly documented qualitative evidence.

---

## VAL-002 — Behavior Over Intent

When survey/interview responses conflict with actual user behavior, observed behavior receives greater weight.

Statements such as:

> "I would use this"

are not equivalent to:

> "I used this."

---

## VAL-003 — Real Transactions Over Simulated Transactions

Economic validation requires real commercial transactions whenever the validation stage permits them.

---

## VAL-004 — Net Economics Over Gross Volume

GMV is not sufficient evidence of business viability.

Aura must separately measure:

* platform revenue,
* reward expense,
* referral expense,
* platform incentives,
* merchant economics,
* refunds,
* chargebacks,
* and contribution.

---

## VAL-005 — Cohort Measurement

Metrics must be analyzed by cohort rather than relying only on aggregate totals.

Important cohort dimensions include:

* acquisition date,
* acquisition source,
* merchant,
* merchant category,
* geography,
* activity type,
* first transaction date,
* user type,
* referrer involvement,
* promotion involvement.

---

## VAL-006 — Controlled Iteration

A failed test should change the product, commercial model, or market hypothesis rather than simply being repeated under identical conditions.

---

# 3. Validation Scope

Phase 4 validates the following system layers:

```text
Problem
   ↓
Product Understanding
   ↓
Business Adoption
   ↓
User Adoption
   ↓
Discovery
   ↓
Action
   ↓
Transaction
   ↓
Reward
   ↓
Retention
   ↓
Merchant Value
   ↓
Platform Economics
```

---

# 4. Validation Hypotheses

## H1 — Business Pain

**Hypothesis:**

Local businesses experience a meaningful problem acquiring and retaining nearby customers using existing channels.

### Evidence required

Businesses should consistently describe:

* difficulty reaching relevant nearby customers,
* fragmented promotion channels,
* poor attribution,
* difficulty filling underused capacity,
* weak visibility into campaign outcomes,
* or similar commercially relevant pain.

### Validation method

* Structured business interviews
* Merchant workflow observation
* Existing-channel analysis
* Problem ranking

### Minimum evidence gate

At least:

```text
20 qualified businesses interviewed
```

and:

```text
≥ 60% identify at least one relevant problem
as frequent and commercially meaningful
```

A business must describe a real business consequence, not merely express interest in the product concept.

---

# 5. H2 — Business Value

**Hypothesis:**

Businesses perceive Aura as capable of producing measurable value that existing channels do not provide efficiently.

### Evidence

Look for willingness to:

* create activities,
* provide inventory/capacity,
* accept transactions,
* promote Aura,
* share business data required for measurement,
* or pay for a validated capability.

### Core measurement

```text
Merchant Activation Rate
=
Activated Merchants / Onboarded Merchants
```

### Initial validation target

```text
≥ 60% of onboarded pilot merchants
reach Activated state
```

Activation requires:

1. verified profile,
2. published activity,
3. discovery exposure,
4. meaningful user action.

---

# 6. H3 — Business Activity Adoption

**Hypothesis:**

Businesses will repeatedly create and maintain live activities rather than treating Aura as a static directory.

### Metrics

```text
Activity Creation Rate
=
Merchants creating ≥1 activity
/
Active merchants
```

```text
Activity Refresh Rate
=
Merchants publishing a new or materially updated activity
/
Active merchants
```

```text
Activity Survival
=
Activities still valid and maintained after 30 days
/
Activities published
```

### Validation targets

For an active pilot cohort:

```text
≥ 60% publish at least one activity

≥ 40% publish or refresh another activity
within 30 days
```

The objective is not maximum activity volume.

The objective is evidence that businesses naturally maintain a live marketplace presence.

---

# 7. H4 — User Discovery Demand

**Hypothesis:**

Users value discovering live local opportunities through a location-first interface.

### Primary metrics

```text
Discovery Activation Rate
=
Users who view ≥1 activity
/
New users reaching discovery
```

```text
Activity View Rate
=
Sessions containing an activity view
/
Discovery sessions
```

```text
Meaningful Discovery Rate
=
Sessions with Save, Share, Business View, Claim,
Book, Reserve, or Purchase
/
Activity-view sessions
```

### Initial targets

```text
≥ 60% of activated users
view at least one activity

≥ 25% of activity-view sessions
produce a meaningful action
```

These are validation thresholds rather than permanent product benchmarks.

---

# 8. H5 — Discovery-to-Transaction Conversion

**Hypothesis:**

Aura can move a user from discovery to real commerce.

This is the most important product validation hypothesis.

### Funnel

```text
Activity Impression
      ↓
Activity View
      ↓
Business / Commerce View
      ↓
Action
      ↓
Checkout
      ↓
Payment Initiated
      ↓
Payment Completed
      ↓
Transaction Completed
```

### Core formulas

```text
Activity View Rate
=
Activity Views / Activity Impressions
```

```text
Action Rate
=
Qualified Actions / Activity Views
```

```text
Checkout Rate
=
Checkouts / Qualified Actions
```

```text
Payment Completion Rate
=
Successful Payments / Payment Attempts
```

```text
Transaction Completion Rate
=
Completed Transactions / Payment Attempts
```

```text
Discovery-to-Transaction Rate
=
Completed Transactions
/
Qualified Activity Discovery Sessions
```

### Initial pilot target

The pilot should achieve:

```text
≥ 5% completed-transaction rate
from qualified activity discovery sessions
```

where a qualified discovery session means that the user actually viewed an eligible activity.

The metric must be reported by activity category and acquisition source.

---

# 9. H6 — Merchant Commercial Value

**Hypothesis:**

Aura-generated activity can produce commercially meaningful outcomes for participating businesses.

Aura must distinguish:

```text
Traffic
from
Commercial Value
```

### Core merchant metrics

* Aura-attributed transactions
* Aura-attributed GMV
* New customers
* Repeat customers
* Booking value
* Claim-to-redemption rate
* Refund rate
* Customer acquisition cost where measurable
* Merchant platform cost
* Merchant contribution

### Merchant Value Formula

```text
Merchant Contribution
=
Aura-attributed Incremental Revenue
× Gross Margin
− Aura-related Merchant Costs
− Incremental Direct Costs
```

The exact merchant economics model is governed by the commercial/economics specifications.

---

# 10. H7 — User Retention

**Hypothesis:**

Aura creates enough recurring value that users return without relying entirely on acquisition incentives.

### Cohorts

Track:

* Day 1
* Day 7
* Day 30
* Day 60
* Day 90

### Core metrics

```text
D7 Retention
=
Users active on day 7
/
Users in cohort
```

```text
D30 Retention
=
Users active on day 30
/
Users in cohort
```

### Secondary retention signals

* repeat activity views,
* repeat saves,
* repeat business visits,
* repeat transactions,
* repeat redemption,
* reward usage.

### Initial target

For the first meaningful pilot cohort:

```text
D30 retained users ≥ 20%
```

This is a product validation threshold, not a permanent company KPI.

---

# 11. H8 — Reward Effectiveness

**Hypothesis:**

Cashback and referral mechanisms increase desirable marketplace behavior enough to justify their economic cost.

Aura must never assume:

> "More rewards = better product."

The real question is:

> **Does the incremental behavior justify the incremental reward cost?**

---

## 11.1 Reward Metrics

Track:

* cashback issued,
* cashback redeemed,
* cashback redemption rate,
* transactions with cashback,
* transactions without cashback,
* referral transactions,
* referral-generated users,
* repeat behavior after reward receipt.

---

## 11.2 Reward Incrementality Test

Where sample size permits, compare:

```text
Reward Exposure Group
vs.
Eligible Non-Exposure / Control Group
```

Measure:

* transaction conversion,
* repeat transaction rate,
* retention,
* merchant value.

---

## 11.3 Reward Decision Rule

A reward mechanism should be expanded only when:

```text
Incremental Contribution Value
>
Incremental Reward Cost
```

with a sufficiently robust test result.

---

# 12. H9 — Referral Effectiveness

**Hypothesis:**

Referral can acquire commercially valuable users at an acceptable variable cost.

### Metrics

```text
Referral Conversion
=
Referred users completing ≥1 qualifying transaction
/
Referred users
```

```text
Referral Transaction Share
=
Referral-attributed transactions
/
All qualifying transactions
```

```text
Referral Cost per Activated User
=
Total Referral Cost
/
New Activated Users from Referral
```

```text
Referral Incremental Value
=
Incremental Merchant / Platform Contribution
− Referral Cost
```

The referral program should not be evaluated purely on the number of referral signups.

A referred account without a meaningful transaction is not a successful acquisition outcome.

---

# 13. H10 — Platform Economic Viability

**Hypothesis:**

Aura's transaction engine remains economically positive under real transaction conditions.

### Core platform metric

```text
Platform Transaction Contribution
=
POF
− Cashback
− Platform Referral Subsidy
− Platform-funded Transaction Bonuses
```

### Guardrail

```text
Platform Transaction Contribution
≥
4.25% of MNS
```

under the standard Phase 3 model.

This is a product/economic guardrail, not an accounting profit metric.

---

# 14. Unit Economics Validation

Every real-transaction validation batch must calculate:

```text
MNS
POF
VAT
Cashback
RC
Merchant Match
Platform Subsidy
Gateway Cost
Refunds
Chargebacks
Platform-funded Incentives
Platform Transaction Contribution
```

The system must also calculate:

```text
Contribution / MNS
Contribution / Transaction
Contribution / Active User
Contribution / Merchant
```

---

# 15. Merchant Economics Validation

Merchant economics must be measured independently from Aura economics.

### Merchant test

For every sufficiently active pilot merchant:

```text
Merchant Incremental Gross Profit
>
Merchant Aura Economic Cost
```

should become the core commercial validation hypothesis.

Merchant economic cost can include:

* POF,
* merchant referral match,
* gateway cost where relevant,
* promotion spend,
* subscription,
* other directly attributable Aura costs.

The validation framework must distinguish:

```text
Revenue generated
from
Incremental revenue caused by Aura
```

because total merchant revenue cannot automatically be attributed to the platform.

---

# 16. Validation Stages

Aura validation proceeds through four progressively more expensive stages.

```text
Stage 1
Problem & Concept Validation
        ↓
Stage 2
Concierge Marketplace
        ↓
Stage 3
Real Transaction Validation
        ↓
Stage 4
Economic Validation
```

A stage should not be considered complete merely because its calendar period has elapsed.

It is complete when its decision gate has been met.

---

# 17. Stage 1 — Problem & Concept Validation

## Objective

Determine whether the problem is sufficiently real to justify building the next layer.

### Methods

* business interviews,
* user interviews,
* prototype demonstrations,
* workflow observation,
* concept tests.

### Sample

Initial target:

```text
20–30 businesses
30–50 users
```

### Outputs

* confirmed problems,
* rejected assumptions,
* language users naturally use,
* highest-value use cases,
* objections,
* willingness-to-test signals.

### Gate

Proceed only if:

```text
H1 evidence = supported
AND
H4 evidence = directionally supported
```

Otherwise revise positioning or product proposition.

---

# 18. Stage 2 — Concierge Marketplace

## Objective

Prove supply and demand interaction without requiring the complete platform.

### Initial market unit

Target:

```text
10–20 businesses
50–100 users
30+ active activities
```

### Manual activities may include:

* merchant onboarding,
* activity setup,
* user matching,
* customer communication,
* basic redemption,
* manual analytics.

The purpose is to test behavior, not engineering scalability.

### Primary measurements

* merchant activation,
* activity creation,
* user discovery,
* activity engagement,
* claims,
* visits,
* qualitative satisfaction.

### Gate

Proceed to real transaction validation when:

```text
≥ 60% merchant activation
AND
≥ 25% meaningful activity action rate
AND
users demonstrate repeated discovery behavior
```

---

# 19. Stage 3 — Real Transaction Validation

## Objective

Verify that the marketplace can move from discovery to real commerce.

### Test conditions

Use a small controlled set of merchants and genuine transactions.

The test must include:

* real customer,
* real merchant,
* real payment,
* real fulfillment,
* real reward calculation,
* real refund handling where applicable.

### Core metrics

* payment success,
* transaction completion,
* redemption,
* refund rate,
* reward correctness,
* merchant value,
* user repeat behavior.

### Gate

Proceed when:

```text
Payment flow is reliable
AND
reward calculations are correct
AND
≥ 5% qualified discovery-to-transaction conversion
AND
merchant receives measurable commercial value
```

---

# 20. Stage 4 — Economic Validation

## Objective

Prove that the marketplace can operate with sustainable transaction economics.

### Minimum dataset

The test should gather enough transactions to cover:

* multiple merchants,
* multiple transaction values,
* multiple activity types,
* at least two major categories,
* transactions with and without referral,
* refunds,
* varied payment methods where available.

### Economics must be evaluated on:

```text
Gross
→
Net
→
Reward
→
Referral
→
Gateway
→
Refund
→
Platform Contribution
```

---

# 21. Validation Decision Matrix

| Evidence                                             | Interpretation                            | Decision                        |
| :--------------------------------------------------- | :---------------------------------------- | :------------------------------ |
| Problem weak                                         | Product solves weak problem               | Rework / stop                   |
| Business interest but no activation                  | Value proposition or onboarding problem   | Iterate                         |
| User discovery strong but actions weak               | Discovery value not translating to action | Product iteration               |
| Actions strong but transactions weak                 | Commerce friction / offer quality problem | Iterate checkout/offer          |
| Transactions strong but merchant value weak          | Business model problem                    | Rework commercial proposition   |
| Merchant value strong but platform contribution weak | Economics problem                         | Rework pricing/reward structure |
| Platform economics strong but retention weak         | Product habit problem                     | Improve retention               |
| All major gates pass                                 | Evidence supports scaling                 | Proceed to GTM expansion        |

---

# 22. Validation Confidence Levels

Each hypothesis receives a confidence status.

| Status                 | Meaning                                    |
| :--------------------- | :----------------------------------------- |
| **Unvalidated**        | Insufficient evidence                      |
| **Weak Evidence**      | Early signals but insufficient             |
| **Supported**          | Minimum gate met                           |
| **Strongly Supported** | Multiple cohorts / methods confirm         |
| **Rejected**           | Evidence materially contradicts hypothesis |
| **Inconclusive**       | Results contaminated or insufficient       |

A hypothesis should not be marked "validated" simply because one experiment succeeded.

---

# 23. North Star Metric

Aura's primary product-level North Star Metric is:

> **Completed Value-Creating Local Transactions per Active User**

The metric combines:

```text id="hglfnq"
Discovery
+
Action
+
Commerce
```

rather than measuring raw engagement.

---

# 24. Supporting North Star Metrics

## Marketplace

* active merchants,
* active users,
* active activities,
* transaction density.

## Discovery

* activity views,
* meaningful discovery rate,
* discovery-to-action rate.

## Commerce

* transactions,
* completed GMV,
* transaction completion rate.

## Retention

* D7,
* D30,
* repeat transaction rate.

## Merchant Value

* merchant-attributed transactions,
* incremental gross profit where measurable,
* merchant retention.

## Economics

* POF revenue,
* reward cost,
* referral cost,
* platform transaction contribution.

---

# 25. Metric Definitions

Every production metric must have:

* name,
* formula,
* numerator,
* denominator,
* event source,
* time window,
* cohort definition,
* exclusion rules,
* owner.

Example:

```text id="o8tsmf"
Metric:
Discovery-to-Transaction Rate

Numerator:
Completed transactions

Denominator:
Qualified sessions where an eligible activity was viewed

Exclude:
Fraud
Refunded transactions
Chargebacks
Internal/test accounts
```

---

# 26. Event Instrumentation

Aura must capture the event stream required to reconstruct the marketplace funnel.

## Identity

* signup,
* verification,
* login,
* account activation.

## Discovery

* map opened,
* map moved,
* activity impression,
* activity view,
* search,
* business view,
* Explore view.

## Engagement

* save,
* unsave,
* follow,
* unfollow,
* share,
* like,
* comment.

## Commerce

* product viewed,
* activity claim,
* checkout started,
* payment started,
* payment succeeded,
* payment failed,
* order completed,
* redemption,
* refund,
* chargeback.

## Rewards

* cashback calculated,
* cashback credited,
* cashback spent,
* cashback clawed back.

## Referral

* referral generated,
* referral click,
* referral signup,
* referral qualification,
* referral transaction,
* RC credited,
* merchant match credited.

## Merchant

* onboarding started,
* onboarding completed,
* activity created,
* activity published,
* activity updated,
* campaign launched,
* analytics viewed.

---

# 27. Event Quality Rules

## EVT-001 — Unique Event ID

Every analytics event has a unique event ID.

## EVT-002 — Server Confirmation

Financial events use server-confirmed states rather than client-only events.

## EVT-003 — Timestamp

Every event includes a server timestamp.

## EVT-004 — Actor

Every event identifies the relevant user, merchant, or system actor.

## EVT-005 — Source

Every event records the originating surface or channel.

## EVT-006 — Version

Major event definitions are versioned.

## EVT-007 — No Sensitive Payloads

Analytics events must not contain unnecessary personal or payment information.

---

# 28. Experiment Design

Where the question concerns causality, Aura should prefer controlled experiments.

Examples:

```text
Reward
    vs.
No Reward

Activity Format A
    vs.
Activity Format B

Map Ranking A
    vs.
Map Ranking B

Campaign Exposure
    vs.
Control
```

Experiments must define:

* hypothesis,
* population,
* control,
* treatment,
* primary metric,
* guardrail metrics,
* experiment duration,
* stopping rule,
* decision rule.

---

# 29. Guardrail Metrics

A feature cannot be declared successful by improving one metric while materially damaging another critical metric.

Guardrails include:

### User

* uninstall rate,
* notification opt-out,
* complaint rate,
* fraud incidents.

### Merchant

* cancellation,
* refund,
* merchant churn,
* support burden.

### Platform

* reward cost,
* fraud loss,
* refund loss,
* contribution margin.

---

# 30. Incentive Contamination

Validation results must identify whether behavior was created by:

* genuine product value,
* merchant discount,
* cashback,
* referral reward,
* advertising,
* founder intervention,
* manual concierge effort.

A transaction generated only through unusually high incentives cannot automatically be treated as evidence of organic product demand.

---

# 31. Cohort Structure

Every major experiment should define:

```text Acquisition Cohort
+
Merchant Cohort
+
Activity Cohort
+
Transaction Cohort
```

Example:

```text September 2026
Users acquired organically
from Pilot District
who viewed F&B activities
```

This allows Aura to separate:

* marketplace growth,
* user behavior,
* merchant behavior,
* and commercial effects.

---

# 32. Merchant Cohorts

Merchants should be grouped by:

* onboarding month,
* category,
* location,
* GMV,
* activity frequency,
* paid-plan status,
* referral participation.

This prevents one unusually successful merchant from masking poor marketplace-wide performance.

---

# 33. User Cohorts

Users should be grouped by:

* acquisition source,
* signup month,
* geographic market,
* first activity viewed,
* first transaction,
* referral status,
* reward exposure.

---

# 34. Transaction Cohorts

Transactions should be analyzed by:

* MNS,
* category,
* activity type,
* payment method,
* referral status,
* cashback status,
* merchant age,
* transaction outcome.

---

# 35. Data Integrity and Reconciliation

Validation data must reconcile across:

```text
Product Events
      ↕
Commerce Records
      ↕
Financial Ledgers
      ↕
Merchant Reporting
```

A validation report cannot use analytics totals without checking them against transactional records where applicable.

---

# 36. Fraud and Invalid Activity Exclusion

Validation metrics exclude:

* internal test accounts,
* known fraudulent transactions,
* reversed transactions,
* duplicate transactions,
* chargebacks where the final economic state is invalid,
* artificial founder-generated activity,
* known gaming behavior.

Excluded activity must still be retained for audit purposes.

---

# 37. Success Dashboard

The Phase 4 dashboard should contain six sections.

## Marketplace

```text
Active Users
Active Merchants
Active Activities
Transaction Density
```

## Discovery

```text
Activity Views
Meaningful Action Rate
Discovery-to-Transaction
```

## Commerce

```text
Completed Transactions
GMV
Completion Rate
Refund Rate
```

## Retention

```text
D7
D30
Repeat Transactions
```

## Merchant Value

```text
Aura-attributed Revenue
Repeat Customers
Merchant Contribution
Merchant Retention
```

## Economics

```text
POF Revenue
Reward Cost
Referral Cost
Platform Transaction Contribution
Contribution / MNS
```

---

# 38. Scaling Gate

Aura should not expand geographically simply because the pilot has achieved user or merchant volume.

A pilot market is considered **scale-ready** only when:

```text
Problem evidence is supported
AND
Merchant activation is supported
AND
User discovery is supported
AND
Discovery creates meaningful actions
AND
Real transactions occur
AND
Merchant value is demonstrated
AND
Platform economics remain within guardrails
AND
Retention is directionally healthy
```

The exact expansion strategy is defined in Phase 4.1.

---

# 39. Kill / Pivot Criteria

Aura should consider a major product or commercial pivot when repeated testing demonstrates:

### Problem Failure

Users/businesses do not experience the assumed pain.

### Adoption Failure

Businesses repeatedly refuse to activate despite reasonable onboarding.

### Discovery Failure

Users do not find activity-based discovery useful.

### Conversion Failure

Discovery produces attention but not meaningful action or transactions.

### Merchant Value Failure

Transactions occur but do not create sufficient merchant value.

### Economics Failure

Transactions cannot meet the Phase 3 contribution requirements under realistic conditions.

### Retention Failure

Users transact once but do not return after incentives are reduced.

The purpose of these criteria is to stop prolonged investment in an unsupported assumption.

---

# 40. Validation Reporting

Every completed validation stage must produce a report containing:

1. Hypotheses tested
2. Population
3. Method
4. Sample size
5. Metrics
6. Results
7. Segment breakdown
8. Qualitative findings
9. Economic results
10. Data-quality limitations
11. Decision
12. Required changes

---

# 41. Validation Report Standard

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
18 of 30 merchants published an activity.

Interpretation:
60% activation in the pilot cohort.

Decision:
Business activation hypothesis meets the Stage 2 gate.
```

This prevents assumptions from being presented as facts.

---

# 42. Phase 4 Success Criteria

Phase 4 as a specification is complete when Aura has:

* defined the major hypotheses,
* defined measurable metrics,
* defined event instrumentation,
* defined validation stages,
* defined evidence thresholds,
* defined cohort structures,
* defined economic guardrails,
* defined experiment structure,
* defined scaling gates,
* defined pivot criteria,
* and defined reporting standards.

---

# 43. Phase 4 Master KPI Table

| Dimension         | Primary Metric                         | Initial Gate                  |
| :---------------- | :------------------------------------- | :---------------------------- |
| Problem           | Meaningful problem confirmation        | ≥ 60% of qualified interviews |
| Merchant Adoption | Merchant activation                    | ≥ 60%                         |
| Activity          | 30-day activity refresh                | ≥ 40%                         |
| User Discovery    | Users viewing activities               | ≥ 60%                         |
| User Action       | Meaningful action after activity view  | ≥ 25%                         |
| Commerce          | Qualified discovery → transaction      | ≥ 5%                          |
| Retention         | D30                                    | ≥ 20%                         |
| Economics         | Platform transaction contribution      | ≥ 4.25% of MNS                |
| Merchant Value    | Incremental merchant contribution      | Positive after Aura costs     |
| Referral          | Incremental value > referral cost      | Required                      |
| Reward            | Incremental contribution > reward cost | Required                      |

These are **validation gates**, not forecasts and not permanent operating targets.

---

# 44. Phase 4 Final Decision Framework

A decision is made at the intersection of:

```text
PRODUCT
+
MARKET
+
BEHAVIOR
+
ECONOMICS
```

A product should not scale because only one dimension succeeds.

For example:

```text
High engagement
+
Low transactions
=
Not yet commercially validated
```

or:

```text
High GMV
+
Negative contribution
=
Not economically validated
```

or:

```text
Strong merchant interest
+
Weak user behavior
=
Not marketplace validated
```

The marketplace must demonstrate a coherent system.

---

# 45. Phase 4 Final Position

Aura's validation philosophy is therefore:

```text
Do not ask:
"Did people like Aura?"

Ask:
"Did real people and businesses repeatedly perform
the behaviors required for Aura to become a viable marketplace?"
```

The validation chain is:

```text
Problem
  ↓
Adoption
  ↓
Discovery
  ↓
Action
  ↓
Transaction
  ↓
Reward
  ↓
Retention
  ↓
Merchant Value
  ↓
Platform Contribution
  ↓
Scale
```

Only evidence that survives this chain should be used to justify the next stage of investment.

---

**End of Phase 4 — Validation Framework & Success Metrics**
