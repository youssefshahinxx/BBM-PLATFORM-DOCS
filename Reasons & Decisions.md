# Reasons & Decisions

**Purpose:** This document logs the strategic rationale, business justifications, and definitive choices made for every phase of Aura's specification. It is cumulative across all phases.

---

## Phase 1 — Product Strategy & Technical Definition

### Decision #001 — Product Positioning

**Decision:** Position Aura as an **Entertainment-First, Map-Driven Social Platform** rather than a commerce-only directory, social clone, or offers application in isolation.

**Rationale:** Aura's core value is connecting people's daily stories on a live map to nearby audiences seeking entertainment, with commerce as a guided, opt-in layer. Individual features — people circles, Stories-style posts, commerce pay-through, rewards, advertising, AI — reinforce this broader positioning. Narrow positioning as "local commerce only" would misrepresent the product and limit the entertainment-first product vision.

---

### Decision #002 — Public-Facing Tagline

**Decision:** Public-facing positioning line is:

> **Entertain first. Discover nearby lives. Link to commerce when you choose.**

**Rationale:** The raw version ("turns nearby business activity into discoverable, actionable, measurable commerce") was accurate but abstract. The revised line clearly communicates the entertainment-first philosophy, the map-based discovery of people's stories, and the opt-in bridge to commerce.

---

### Decision #003 — Core Loop

**Decision:** Core user experience is:

```
ENTERTAIN → DISCOVER → LINK → TRANSACT → REWARD → RETURN
```

**Rationale:** This sequence connects Aura's entertainment-first proposition (people's 24h-active Stories on the map) to measurable commercial value when the user chooses to link to a business. The loop creates a repeatable engagement pattern: entertain first, discover people and places, optionally link to commerce, transact, receive rewards, and return for more.

---

### Decision #004 — MVP Focus

**Decision:** The MVP proves the core entertainment-to-discovery-to-transaction loop before advanced product expansion.

**Rationale:** AI, advanced advertising, missions, scoring, and enterprise capabilities can only create complexity before the core loop (Entertain → Discover → Link → Transact) is proven. The MVP must validate that people can entertain themselves on the map, discover nearby content, and opt-in to commerce at their own pace.

---

### Decision #005 — Marketplace Strategy

**Decision:** Use a **density-before-geography** strategy. Begin in a high-density Cairo pilot district.

**Rationale:** Local marketplace density is more important initially than broad geographic coverage. An empty map destroys the discovery proposition.

---

### Decision #006 — Multi-Layer Commercial Model

**Decision:** Aura is designed around multiple revenue layers rather than relying permanently on transaction fees alone.

**Rationale:** POF provides the transaction backbone; subscriptions, advertising, AI, and enterprise create recurring and diversified revenue.

---

### Decision #007 — Economics Phase Separation

**Decision:** Move all exact financial formulas (cashback percentages, referral tiers, thresholds, merchant match values, subsidy formulas) out of Phase 1 and into Phase 3 / Phase 3.1.

**Rationale:** The raw Phase 1 simultaneously claimed that economics belong to Phase 3 and locked precise financial values. This created a contradiction and weakened the document's professionalism. Phase 1 now defines product-level principles only.

---

### Decision #008 — UCB Removal

**Decision:** Remove all references to "UCB" from Phase 1.

**Rationale:** UCB was used in the raw referral model but never defined. This made the referral model non-executable as written. Phase 3 will define the referral commission base explicitly.

---

### Decision #009 — Economic Guardrail

**Decision:** Total platform-funded incentives per transaction are capped at **50% of POF**.

**Rationale:** The raw model included cashback at 45% of POF plus referral subsidies and bonuses, which could exceed 50% of POF in aggregate and silently turn a healthy transaction economically negative. The 50% cap is a hard guardrail.

---

### Decision #010 — Merchant Referral Match Default

**Decision:** MVP default merchant referral match is **0%**. Merchants may optionally enable 50%, 75%, or 100% match.

**Rationale:** The raw default of 100% merchant match created unexpected merchant liability and could discourage merchant onboarding. Optional matching keeps MVP merchant-friendly and commercially safer.

---

### Decision #011 — Referral Tier Complexity

**Decision:** MVP uses a **single global referrer tier**. Merchant-specific tiering is deferred to Phase 5.1.

**Rationale:** Per-merchant tier calculation added unnecessary complexity for MVP users and engineering. A single global tier is sufficient for MVP validation.

---

### Decision #012 — Cashback Expiry

**Decision:** Cashback does not expire during active use. If an account is inactive for **24 consecutive months**, credits may expire with prior notice, subject to legal requirements.

**Rationale:** The raw "does not expire while account active" created indefinite liability. The revised rule protects the platform while remaining user-fair.

---

### Decision #013 — Cashback Visibility

**Decision:** Users see cashback as an **EGP amount**, not Aura's internal calculation percentage. Merchants receive the full financial breakdown.

**Rationale:** Showing percentages to users invites comparison and confusion. Showing EGP amounts is cleaner and matches consumer expectations.

---

### Decision #014 — Cashback Withdrawal

**Decision:** MVP reward balances are **in-app credits only**. No cash withdrawal in MVP.

**Rationale:** Cash withdrawal introduces regulatory, financial, and fraud complexity that is out of scope for MVP.

---

### Decision #015 — Technical Architecture

**Decision:** Use a **modular monolith** with clear domain boundaries.

**Rationale:** A single transactional source of truth is important for commerce, rewards, subscriptions, and financial ledgers.

---

### Decision #016 — Initial Technology Direction

**Decision:** Use Flutter + Dart, Supabase/PostgreSQL/PostGIS, MapLibre, and a payment-provider integration initially targeting Paymob.

**Rationale:** This gives the MVP a mobile-first, geospatial, transactional architecture with integrated authentication and database security while keeping payment-provider coupling replaceable.

---

### Decision #017 — Async Financial Processing

**Decision:** Supabase Edge Functions are complemented by a **background job queue** for async reconciliation, webhook retries, and settlement processing.

**Rationale:** Edge Functions alone are not ideal for long-running financial reconciliation. A background job queue ensures reliability and retry-ability.

---

### Decision #018 — Payment Clearing Sub-Ledger

**Decision:** Add a **Payment Clearing sub-ledger** inside the Platform Ledger.

**Rationale:** The raw five-ledger model lacked a dedicated clearing account for provider settlement, chargebacks, and reconciliation. Without it, the ledger model was incomplete.

---

### Decision #019 — Compliance & Privacy Domain

**Decision:** Add **Compliance & Privacy** as a first-class domain boundary.

**Rationale:** The raw domain model lacked any dedicated surface for consent management, data subject requests, or PDPL compliance. This is a regulatory requirement in Egypt.

---

### Decision #020 — Referral Architecture

**Decision:** Referral rewards use a platform-defined commission base with a first-N-purchases / time-limited reward window. Exact percentages and thresholds are defined in Phase 3.

**Rationale:** The raw model defined precise percentages (5%/10%/15%) and windows (first 3 purchases / 90 days) in Phase 1, contradicting the document's own phase separation. The system rewards acquisition and early repeat behavior without creating unlimited lifetime referral liability.

---

### Decision #021 — Gateway Fee Policy

**Decision:** Gateway fees are passed through at actual provider cost.

**Rationale:** Aura's revenue comes from the platform's commercial model rather than payment-provider markup.

---

### Decision #022 — Mobile Platform

**Decision:** Flutter + Dart is the initial mobile implementation direction.

**Rationale:** Aura is fundamentally a mobile-first location product requiring map interaction, notifications, payments, and cross-platform support.

---

### Decision #023 — Map Technology

**Decision:** Use MapLibre as the initial map-rendering direction.

**Rationale:** MapLibre provides strong native map capabilities while reducing dependence on a single proprietary map-rendering platform.

---

### Decision #024 — Currency

**Decision:** EGP only for MVP.

**Rationale:** The initial market is Egypt. A single currency substantially simplifies transaction, accounting, pricing, and reporting.

---

### Decision #025 — Provider-Based Settlement

**Decision:** Merchant settlement follows the payment provider's actual settlement framework, with T+2 as the platform's target where supported.

**Rationale:** Settlement is a payment-infrastructure concern and must not be treated as an unrestricted Aura-controlled process.

---

### Decision #026 — Initial Market

**Decision:** Begin in Cairo, Egypt, using a high-density pilot district.

**Rationale:** The initial marketplace requires sufficient local supply and demand to make the discovery proposition meaningful.

---

### Decision #027 — Validation Strategy

**Decision:** Aura will validate the marketplace progressively before scaling.

**Rationale:** Validation reduces the risk of building a technically complete but commercially weak platform. Detailed methodology belongs to Phase 4.

---

### Decision #028 — MVP Boundary

**Decision:** The MVP proves the core entertainment-to-discovery-to-transaction loop: users entertain themselves with people's 24h-active Stories on the map, discover nearby content via people circles and map zoom, optionally link to a business for a pay-through transaction, receive rewards, and create measurable value. It excludes advanced AI, advanced advertising, missions, enterprise, virtual card POS, and other secondary systems.

**Rationale:** The MVP must validate the entertaining-first experience — that users engage with people's stories on the map, use map zoom for discovery, and opt-in to commerce when they choose. Proving this loop before adding complexity ensures the platform's distinguishing feature (entertainment-first) is validated early.

---

### Decision #029 — Documentation Structure

**Decision:** Phase 1.md is a public-facing document. Reasons & Decisions.md tracks internal rationale.

**Rationale:** The raw Phase 1 mixed internal meta-commentary, "Next Phase" status, and a full internal decision log into the same file. Separating public content from internal rationale improves professionalism and clarity.

---

**End of Reasons & Decisions — Phase 1**

---

## Phase 2 — Problem Validation & Market Evidence

### Decision #030 — Scope Separation of Phase 2 from Phase 2.1

**Decision:** Phase 2 contains only problem validation, market evidence, hypotheses, and the validation framework. Product specification, feature definition, and solution design belong to Phase 2.1.

**Rationale:** The raw Phase 2 conflated problem validation with product specification, and ended with "End of Phase 2.1." Phase 1's dependency map defines these as separate documents. Keeping them separate improves document clarity and lets each phase be reviewed on its own terms.

---

### Decision #031 — Removal of Financial Values from Phase 2

**Decision:** All specific financial percentages, thresholds, and monetary caps (cashback rate, referral commission rate, business contribution rate, cashback cap) are removed from Phase 2. They are defined exclusively in Phase 3 and Phase 3.1.

**Rationale:** The raw Phase 2 cited "3.25% business contribution," "1.5% referral commission," "6.5% cashback," and "EGP 100 cap." These values were never locked in revised Phase 1 and belong to the financial specification. Keeping them in Phase 2 reintroduced the phase-separation error corrected in Phase 1.

---

### Decision #032 — Tier 1A vs Tier 1B Evidence Reclassification

**Decision:** U.S.-sourced research (SOCi, BrightLocal, Baymard) is classified as **Tier 1B — Analogical Verified Evidence**, not Tier 1A.

**Rationale:** Aura's launch market is Cairo, Egypt. U.S. data validates structural consumer behavior but does not establish Egyptian market facts. Presenting it as direct evidence would be misleading to stakeholders, investors, and regulators.

---

### Decision #033 — Egypt-First Evidence Standard

**Decision:** All local market claims require Tier 1A sources: CAPMAS, MSMEDA, CBE, MCIT, ETA, PDPL, ECA, or Paymob public documentation.

**Rationale:** Establishes intellectual credibility with industry specialists, investors, and regulators. Anchors the product in verifiable local data rather than imported assumptions.

---

### Decision #034 — Hypothesis Expansion to H1–H10

**Decision:** Expand from 6 hypotheses to **10 (H1–H10)**, covering both behavioral assumptions (H1–H6) and commercial model assumptions (H7–H10). H10 is new and tests merchant preference for a single global referrer tier.

**Rationale:** The commercial model — platform-governed cashback, optional referral, pass-through gateway fees, global referrer tiers — is a core pillar of Phase 1 and must be validated alongside behavioral assumptions.

---

### Decision #035 — Validation and Invalidation Thresholds Required

**Decision:** Every hypothesis carries an explicit numeric **validation threshold** and **invalidation threshold**.

**Rationale:** Prevents retroactive justification of results. Forces the team to define success before running experiments. Enables decisive go / pivot / stop decisions.

---

### Decision #036 — Competitive Landscape Expanded

**Decision:** The competitive landscape matrix is expanded to include Egyptian telecom / bank super-apps (Vodafone Cash, Etisalat Cash), hyperlocal delivery players (Breadfast, Rabbit), and merchant SaaS providers (Foodics, Ordable).

**Rationale:** Aura competes in an existing Egyptian market. Failing to position against local super-apps, vertical delivery players, and merchant back-office tools would be commercially negligent. The expansion makes the analysis credible to Egyptian stakeholders.

---

### Decision #037 — Market Sizing Numeric and Tier-Labeled

**Decision:** Phase 2 includes a numeric TAM / SAM / SOM model with explicit tier labels. Figures are drawn from CAPMAS / MSMEDA where available (Tier 1A), and derived ranges are labeled Tier 3.

**Rationale:** Investors, partners, and stakeholders require a defensible view of market size. Labeling estimates by tier prevents over-claiming. The raw Phase 2 described the TAM / SAM / SOM structure but provided no numbers, which was incomplete for a public-facing market evidence document.

---

### Decision #038 — Regulatory Constraints Locked

**Decision:** VAT, CBE, PDPL 2020, and ECA rules are documented as **constraints**, not hypotheses.

**Rationale:** Regulatory compliance is non-negotiable. The financial engine, data model, and user consent flows must reflect these requirements from day one.

---

### Decision #039 — Five-Tier Evidence Hierarchy

**Decision:** Formalize five tiers: Tier 1A (direct verified), Tier 1B (analogical verified), Tier 2 (internal measured), Tier 3 (product hypothesis), Tier 4 (anecdotal / informal).

**Rationale:** Prevents conflation of analogical research with local facts. Ensures every statistic in the documentation carries a tier tag. Protects the project from intellectual criticism.

---

### Decision #040 — Citation Registry Required

**Decision:** Every phase with market evidence must include an appendix citation registry with organization, title, year, tier, and notes.

**Rationale:** Transparency and traceability. Every claim must be attributable. Full URLs and methodology notes are maintained in the internal research repository and referenced by ref ID.

---

### Decision #041 — Validation Framework V1–V4 Replaces 6B–6E

**Decision:** Phase 2 defines a four-stage validation framework: **V1 Problem Discovery, V2 Concierge Marketplace, V3 Real Transaction Test, V4 Economics Validation.** All references to "6B–6E" are removed.

**Rationale:** The raw Phase 2 referenced "Phase 1 validation funnel stages 6B–6E," which do not exist in revised Phase 1. This was an orphaned artifact from an earlier draft. The V1–V4 framework is now canonical and will be referenced by Phase 4.

---

### Decision #042 — Geographic Scope Locked

**Decision:** Launch in Egypt only. Pilot in one Cairo district. MENA expansion only after Egyptian unit economics are proven positive on ≥100 real transactions.

**Rationale:** Prevents premature geographic expansion. Aligns with the density-before-geography strategy from Phase 1.

---

### Decision #043 — Hypothesis Scorecard Maintained

**Decision:** Maintain a live **Hypothesis Validation Scorecard** (Appendix B) updated after each validation stage.

**Rationale:** Provides a single source of truth for the project's evidence state. Makes invalidation visible and prevents sunk-cost bias.

---

### Decision #044 — Chronology Correction

**Decision:** Phase 2 is dated September 25, 2026. The raw Phase 2 was dated September 16, 2026, which preceded the revised Phase 1 date of September 23, 2026.

**Rationale:** Phase 2 must post-date Phase 1 to reflect the correct sequence of work. Chronological consistency is required for a public-facing documentation suite.

---

**End of Reasons & Decisions — Phase 2**

---

## Phase 2.1 — Product Definition, Validation & Specification

### Decision #045 — Financial Values Removed from Phase 2.1

**Decision:** All specific financial percentages, thresholds, caps, and default values are removed from Phase 2.1. Cashback rates, referral commission rates, merchant match defaults, and platform subsidy formulas are defined exclusively in Phase 3 and Phase 3.1.

**Rationale:** The raw Phase 2.1 stated the 45% of POF cashback, 5% / 10% / 15% referral tiers, 100% merchant match default, EGP 500 subsidy cap, and multiple thresholds. These were already deferred to Phase 3 during the Phase 1 revision. Reintroducing them in Phase 2.1 repeated the phase-separation error corrected in Phase 1.

---

### Decision #046 — UCB Removed (Re-Confirmed)

**Decision:** All references to "UCB" are removed from Phase 2.1. Phase 2.1 refers only to a "platform-defined referral commission base."

**Rationale:** UCB was removed from Phase 1 as undefined. Its reappearance in the raw Phase 2.1 reintroduced an ambiguous term into the product specification. Phase 3 will define the referral commission base explicitly.

---

### Decision #047 — Single Global Referrer Tier Locked for MVP

**Decision:** MVP uses a single global referrer tier. All qualifying referrers receive the same platform-defined referral commission rate. Merchant-specific tiering and multi-tier progression are deferred.

**Rationale:** The raw Phase 2.1 described merchant-specific referral tiers with three progression levels. Revised Phase 1 locked a single global tier for MVP to reduce complexity for users and engineering. Phase 2.1 now reflects this lock.

---

### Decision #048 — Merchant Match Default Locked to 0%

**Decision:** MVP default merchant referral match is 0%. Merchants may opt into higher matching values within platform-approved options defined in Phase 3.

**Rationale:** The raw Phase 2.1 set the default merchant match at 100%, contradicting Phase 1's lock. A 0% default reduces merchant liability, is simpler to explain, and keeps MVP merchant-friendly.

---

### Decision #049 — Cashback Inactivity Expiry Rule Added

**Decision:** Cashback does not expire during active use. If an account is inactive for 24 consecutive months, cashback credits may expire with prior notice, subject to applicable legal requirements.

**Rationale:** Phase 1 established this rule to prevent indefinite liability. The raw Phase 2.1 omitted the rule, leaving an inconsistency. Phase 2.1 now carries the rule forward.

---

### Decision #050 — 50% POF Economic Guardrail Referenced

**Decision:** Phase 2.1 references the Phase 1 economic guardrail: total platform-funded incentives per transaction are capped at 50% of POF.

**Rationale:** The raw Phase 2.1 did not reference the guardrail anywhere, even though it defined reward and referral behaviors that could collectively exceed it. Referencing the guardrail in the product spec ensures product behavior remains aligned with the financial model from Phase 3 onward.

---

### Decision #051 — Compliance & Privacy Domain Added to Product Scope

**Decision:** Compliance & Privacy is added as a first-class domain in the Phase 2.1 product scope table. Consent flows, data subject rights, and PDPL alignment are treated as MVP-required.

**Rationale:** Phase 1 added Compliance & Privacy as a domain boundary. The raw Phase 2.1 omitted it from the product scope. Egypt's PDPL 2020 makes this domain non-negotiable for launch.

---

### Decision #052 — Payment Clearing Sub-Ledger Referenced

**Decision:** Section 16 references the Phase 1 Payment Clearing sub-ledger for provider settlement, chargebacks, and reconciliation.

**Rationale:** The raw Phase 2.1 did not mention the clearing sub-ledger, leaving the payment definition disconnected from the ledger architecture locked in Phase 1.

---

### Decision #053 — Validation Section Reframed as Product Conditions

**Decision:** Section 32 is reframed from "Validation Requirements V-001 through V-010" into "Product Conditions for Validation PC-001 through PC-010." These conditions describe what the product must support; validation methodology remains owned by Phase 2 (V1–V4) and Phase 4.

**Rationale:** The raw Phase 2.1 duplicated validation content that belongs to Phase 2 and Phase 4. Reframing as product capability conditions removes the overlap and preserves phase separation.

---

### Decision #054 — MVP Priority Tiers Reconciled

**Decision:** P0 / P1 / P2 tiers are reconciled with the Phase 1 MVP boundary (Entertainment-first loop):

- **P0** corresponds to Phase 1's MVP-in list (must block launch): account creation, authentication, location, map with people circles, Stories-style post entry, 24h-active rule, basic circle UI.
- **P1** covers Phase 1's MVP-in items that may ship slightly after launch (basic analytics, people follow/save, social feed for people content, cashback, referral attribution, compliance flows, payment provider integration).
- **P2** corresponds to Phase 1's MVP-out list: advanced AI, advanced advertising, missions, enterprise, virtual card POS, entertainment analytics at scale, commerce-layer features beyond the pay-through bridge.

**Rationale:** The raw Phase 2.1 mixed items across tiers (for example, placing basic people social feed in P1 while Phase 1 included it in MVP-in, and placing referral attribution in P0 in a way that was ambiguous relative to the new Entertainment-first loop). The reconciliation ensures that MVP scope is consistent across Phase 1 and Phase 2.1, with the entertainment layer as the default experience and commerce as the opt-in layer.

---

### Decision #055 — Chronology Correction

**Decision:** Phase 2.1 is dated September 26, 2026. The raw Phase 2.1 was dated September 23, 2026, which preceded the Phase 2 date of September 25, 2026.

**Rationale:** Phase 2.1 must post-date Phase 2 to reflect the correct sequence of work. Chronological consistency is required across the documentation suite.

---

### Decision #056 — Document Status Set to "Definitive"

**Decision:** Phase 2.1 status is "Definitive" (not "Locked").

**Rationale:** "Locked" implies that all values inside the document are frozen, including economic parameters. Because Phase 2.1 defers all financial rates to Phase 3, the correct status is "Definitive" for product structure.

---

**End of Reasons & Decisions — Phase 2.1**

---

## Phase 3 — Business Model & Economics

### Decision #057 — Chronology Correction

**Decision:** Phase 3 is dated October 2, 2026. The raw Phase 3 was dated September 22, 2026, which preceded Phase 2.1 (September 26, 2026).

**Rationale:** Phase 3 must post-date Phase 2.1 to reflect the correct sequence of work. Chronological consistency is required across the documentation suite.

---

### Decision #058 — Merchant Match Default Realigned to 0%

**Decision:** The MVP default merchant referral match is **0%**. Merchants explicitly opt into 50%, 75%, or 100% match. The platform onboarding subsidy applies only when the merchant has opted into a match greater than 0%.

**Rationale:** The raw Phase 3 set the default merchant match at 100%, contradicting Phase 1 and Phase 2.1. Aligning to 0% simplifies MVP merchant onboarding, avoids unexpected merchant cost, and remains consistent with the locked Phase 1 decision.

---

### Decision #059 — MVP Single Global Referrer Tier Confirmed

**Decision:** MVP uses a single global referrer tier at the Starter rate (5% of UCB). Active (10%) and Champion (15%) tiers are marked Stage 2 (Post-MVP).

**Rationale:** The raw Phase 3 used merchant-specific tiers with Starter / Active / Champion progression. Phase 1 and Phase 2.1 locked a single global tier for MVP. The Stage 2 model is retained in the document for architectural completeness, clearly marked as Post-MVP.

---

### Decision #060 — Cashback Inactivity Expiry Rule Added

**Decision:** Cashback does not expire during active use. If an account is inactive for 24 consecutive months, cashback credits may expire with prior notice, subject to applicable legal requirements.

**Rationale:** The raw Phase 3 stated "No expiry while account remains active" without the inactivity clause. Phase 1 and Phase 2.1 locked the 24-month inactivity rule to prevent indefinite liability. Phase 3 now carries the rule forward.

---

### Decision #061 — Dual Guardrails Confirmed Compatible and Both Binding

**Decision:** Both Guardrail A (PTC_Final ≥ per-category floor, Phase 3 §2.3) and Guardrail B (platform-funded incentives ≤ 50% of POF) are binding. When they would conflict in an edge case, the stricter constraint applies.

**Rationale:** Phase 1 locked the 50% POF cap; Phase 3's raw version defined an MNS-absolute floor (4.25%), then Phase 3 v2 replaced it with the per-category floor table. Both are necessary: Guardrail A protects per-transaction contribution; Guardrail B protects aggregate platform-funded intensity. Verification confirmed the two are compatible across all category rates (maximum platform-funded intensity is 47.295% of POF).

---

### Decision #062 — Payment Clearing Sub-Ledger Integrated

**Decision:** The Platform Ledger includes a Payment Clearing sub-ledger tracking provider settlement received, chargeback deductions, clearing adjustments, and provider fee recharges.

**Rationale:** Phase 1 added this sub-ledger. The raw Phase 3 omitted it. Integrating it into Phase 3 closes the gap between Phase 1's ledger architecture and the payment/settlement mechanics defined here.

---

### Decision #063 — Compliance & Privacy Integrated into Regulatory Alignment

**Decision:** Section 27 now includes explicit rows for PDPL 2020 data protection, consent management, data subject requests, cross-border data transfer, and ECA consumer protection.

**Rationale:** Phase 1 added Compliance & Privacy as a first-class domain. Phase 2 §9 documented PDPL, CBE, ETA, and ECA as regulatory constraints. Phase 3 now reflects these constraints in the financial specification — particularly around consent state, DSR workflows, and retention obligations that interact with financial ledger data.

---

### Decision #064 — Section 29 Reframed as Principle → Resolution Table

**Decision:** Section 29 is renamed "Phase 1 Principles → Phase 3 Resolutions." It no longer describes Phase 1 values as "superseded." It shows how each Phase 1 economic principle is resolved into a Phase 3 concrete rule.

**Rationale:** The raw Section 29 referenced Phase 1 values (co-funded fixed cashback, 6.5%, 1.5% referral, 50/50 PRM) that were already removed during the Phase 1 revision. Framing Phase 3 as "superseding" a version of Phase 1 that no longer exists was misleading. The new table provides traceability from the locked Phase 1 principles to their Phase 3 resolutions.

---

### Decision #065 — Worked Examples Updated for Default 0% Match

**Decision:** Examples 2, 3, and 5 are relabeled with explicit merchant match assumptions. A new Example 8 demonstrates the MVP default merchant match of 0% under a Champion referrer scenario (illustrative of Stage 2 tier behavior).

**Rationale:** All raw examples assumed 100% merchant match. With the default realigned to 0%, the examples needed explicit labels and a new default-match scenario to reflect the MVP state.

---

### Decision #066 — POF Tier Structure and Welcome Rate Locked

**Decision (superseded):** POF tier structure locked at 11% / 10% / 9% / 8.5%; welcome rate 9.5% for 3 active months.

**Supersession:** Phase 3 v2 (Category Ladder — see Decisions #086–#089) replaced the volume-tier + welcome-rate system with the category ladder (C1–C11, base 2.5%); Decision #066 is retained only as history.

---

### Decision #067 — Economic Invariants Extended

**Decision:** Section 28 invariants now include:
- Rule 10: Platform-funded incentives ≤ 50% of POF.
- Rule 11: When the two guardrails would conflict, the stricter rule applies.
- Rule 18: All financial events are append-only and auditable.
Plus the full renumbering to reflect the extended set.

**Rationale:** The raw invariants did not include the 50% POF cap. Adding it ensures the invariant set fully reflects both economic guardrails and the strict-constraint priority rule.

---

### Decision #068 — Subscription and Advertising Sections Marked as Summaries

**Decision:** Section 4 (Merchant Subscription Plans), Section 8 (Referrer Subscription Plans), Section 23 (Paid Feature Pricing), and Section 26 (Enterprise) are marked as summaries. Full architecture, entitlements, enforcement, and billing belong to Phase 3.1 — Monetization Architecture & Revenue Sources.

**Rationale:** The raw Phase 3 included detailed subscription and advertising content without a clean handoff to Phase 3.1. Marking them as summaries with explicit cross-references clarifies that Phase 3 defines transaction economics only, while Phase 3.1 owns the revenue-layer architecture.

---

### Decision #069 — Deferred Items List Extended with Handoff References

**Decision:** Section 30 (Deferred Items) now includes explicit handoff references: subscription architecture → Phase 3.1, advertising architecture → Phase 3.1, enterprise contracts → Phase 3.1, crew system → Stage 2, Active/Champion tiers → Stage 2.

**Rationale:** Provides clear traceability for every deferred item. Prevents items from falling out of scope between phases.

---

### Decision #070 — Tiered Cashback Eligible MNS (CEM) Replaces Flat Cap

**Decision:** The flat EGP 100,000 Cashback Eligible MNS (CEM) cap is replaced with a **tiered milestone cap**:

| MNS Range | CEM Cap |
|---|---|
| MNS < EGP 1,000,000 | EGP 100,000 |
| EGP 1,000,000 ≤ MNS < EGP 10,000,000 | EGP 1,000,000 |
| MNS ≥ EGP 10,000,000 | EGP 10,000,000 |

The unlock is **step-based, not linear**. A transaction at EGP 999,999 uses the EGP 100,000 cap; a transaction at EGP 1,000,000 uses the EGP 1,000,000 cap.

**Rationale:** The flat EGP 100,000 cap protected the platform on ordinary transactions but created an artificial ceiling that penalized genuinely high-value transactions. The tiered structure preserves the flat-cap protection for the majority of transactions (MNS < EGP 1M) while allowing milestone-scale transactions to unlock proportionally higher reward ceilings only when they reach defined thresholds. The step-based (non-linear) unlock prevents proportional liability growth across the mid-market and avoids creating a linear relationship between transaction size and platform cashback expense. Because Guardrails A and B are expressed as ratios of POF and MNS, and because CEM never exceeds MNS, the tiered structure does not introduce any new guardrail conflict. All three tiers yield the same bound behavior: platform-funded intensity ≤ 47.295% of POF and PTC_Final ≥ 4.4799% of MNS at the 8.5% POF floor.

---

### Decision #071 — Monthly Cashback Credit Limit Retained at EGP 20,000

**Decision:** The EGP 20,000 monthly cashback credit limit per user is retained. It is not removed in the current model.

**Rationale:** The monthly cap is a **portfolio-level safety constraint**, not a per-transaction guardrail. Without it, a single user executing many high-value transactions in one month could consume a disproportionate share of the platform's reward budget and generate negative platform contribution in aggregate. The per-transaction tiered CEM cap limits single-transaction exposure; the monthly cap limits total monthly exposure regardless of transaction count. Removing it would require a dynamic monthly cap tied to user lifetime value and referral activity — a Stage 2 enhancement, not an MVP change. The EGP 20,000 cap remains the correct MVP posture.

---

### Decision #072 — Cashback Withdrawal Prohibited in MVP

**Decision:** Cashback remains **in-app promotional credit only**. No cash withdrawal, no transfer between users, no cash-out in MVP.

**Rationale:** Under CBE regulations, the moment cashback becomes withdrawable, it **converts from promotional credit into e-money**, which triggers:
- E-money Issuer License requirement under CBE regulations
- Anti-Money Laundering (AML) compliance under Law No. 80 of 2002
- Customer Due Diligence (CDD) obligations
- Safeguarding requirements for customer funds

Aura does not hold an e-money license and does not intend to obtain one for MVP. The Egyptian Dar al-Ifta ruling on cashback as a permissible gift (hiba) addresses the **receipt** of cashback, not the **withdrawal** of it as cash. The regulatory classification of the instrument — not the Islamic ruling on the reward — is the binding constraint. Cashback withdrawal is therefore deferred to a future phase requiring an E-money license and full CDD/AML infrastructure.

---

### Decision #073 — Virtual Card POS Payments Added to Phase 3

**Decision:** Aura adds **Virtual Card POS Payments** as a Phase 3 capability, enabling users to make in-store payments using a virtual card issued through a **CBE-licensed card issuer partner**. When the merchant is an active Aura-signed merchant, the full Aura economic engine fires (POF, cashback, referral, guardrails). When the merchant is not Aura-signed, the payment completes at normal card processing rates with **no POF, no cashback, and no platform transaction contribution**.

**Rationale:** The virtual card POS capability extends Aura's economic engine into physical retail without altering the underlying transaction economics. It addresses a core gap in the in-app-only model: users who are physically present at a merchant location but have not opened the app. The conditional logic (POF and cashback only at Aura-signed merchants) preserves the integrity of both economic guardrails — no Aura economic liability is created for transactions at non-signed merchants. The card issuer fee is treated as a pass-through cost (gateway-equivalent), excluded from PTC and guardrail calculations. This is economically identical to in-app transactions when the merchant is Aura-signed.

---

### Decision #074 — Virtual Card Issuance Through CBE-Licensed Partner

**Decision:** Aura does **not** issue virtual cards directly. Card issuance is performed through a **CBE-licensed bank or card issuer partner** (e.g., NymCard or equivalent). Aura integrates with the licensed issuer's API for card creation, tokenization, and lifecycle management.

**Rationale:** Card issuance is a regulated activity in Egypt. NymCard received final CBE approval in May 2025 to commercialize card issuance in Egypt, enabling banks, fintechs, and telcos to issue virtual cards instantly. Aura's role is integration, not issuance. This preserves Aura's regulatory posture as a platform, not a payment institution.

---

### Decision #075 — Virtual Card Classification as Semi-Open Prepaid

**Decision:** The Aura virtual card is classified as a **Semi-Open Prepaid Card** under CBE rules — usable at POS terminals and online, **no cash withdrawal**, can be used at any company or establishment without specification.

**Rationale:** This is the correct CBE classification for a reward-linked payment instrument that is not intended as a general-purpose cash access tool. It aligns with the MVP decision to prohibit cashback withdrawal and preserves the separation between promotional credit and e-money.

---

### Decision #076 — Tokenization Compliance Required

**Decision:** Virtual card tokenization must comply with **CBE Tokenization Regulations (approved 21 February 2023)**. Tokenization allows registering payment cards on smart devices and making contactless payments at POS terminals.

**Rationale:** Tokenization is a CBE requirement for card-on-device payments. Non-compliance would block POS acceptance. The tokenization framework also provides fraud protection (card numbers are not stored on device or transmitted at POS).

---

### Decision #077 — Real-Time Merchant Verification Required for Virtual Card POS

**Decision:** For every virtual card POS transaction, the system must verify **merchant signing status at the time of transaction** via the PSP/acquirer data feed and the Aura merchant registry. POF and cashback only fire when the merchant is an active Aura-signed merchant.

**Rationale:** Without real-time verification, a user could attempt to claim cashback at a non-signed merchant, or a merchant that was previously signed but is no longer active could trigger unintended platform liability. Real-time verification is the authoritative control that prevents merchant spoofing and ensures the economic engine only fires where a valid merchant agreement exists.

---

### Decision #078 — Virtual Card Issuer Fee Treated as Pass-Through

**Decision:** The card issuer fee charged by the CBE-licensed partner is treated as a **pass-through cost** (gateway-equivalent), recorded separately in the Payment Clearing sub-ledger, and excluded from PTC and guardrail calculations.

**Rationale:** Consistent with Aura's existing policy on gateway fees (Phase 1 Decision #021), pass-through costs are not Aura revenue and are not counted as platform-funded incentives. This preserves the integrity of both guardrails and ensures that the card issuer's economics do not distort Aura's transaction contribution analysis.

---

### Decision #079 — Virtual Card POS Deferred to Stage 2

**Decision:** Virtual card POS capability is documented in Phase 3 for architectural completeness but is **deferred to Stage 2** (Post-MVP). MVP includes in-app cashback only.

**Rationale:** The virtual card POS capability requires: (1) a CBE-licensed card issuer partner integration; (2) tokenization infrastructure; (3) real-time merchant registry verification via PSP/acquirer data feed; (4) POS acceptance on Meeza or international rails. These dependencies are non-trivial and add operational complexity that is not required to prove the core in-app loop. The economic logic is sound, but MVP focus should remain on the in-app transaction engine.

---

### Decision #080 — Bonus Safety Verified and Guardrails Enforced Automatically

**Decision:** Performance bonuses, crew bonuses, and crew leader bonuses are platform-funded and capped at **9% of RC combined**. If any calculated bonus would cause `PTC_Final < 4.25% of MNS` or `Platform-funded incentives > 50% of POF`, the bonus is **automatically reduced** to the maximum amount permitted. The guardrails always take priority over the promotional reward.

**Rationale:** At Champion tier (15% of UCB) and 11% POF, the maximum combined bonus is 0.6075% of POF (9% of RC, where RC = 0.7425% of MNS). This is well within the 50% cap. The bonus safety rule ensures that even in edge cases, the guardrails are never violated. Bonuses are paid after month-end reconciliation, calculated only on net eligible RC, and fully clawback-able on refunds, reversals, chargebacks, or fraud.

---

### Decision #081 — Payment Gateway Treatment Extended for Virtual Card

**Decision:** Section 13 (Payment Gateway Treatment) now explicitly covers virtual card POS transactions: the card issuer fee is recorded as a separate pass-through entry, reconciled against provider settlement data, and reversed or adjusted according to the provider's actual refund policy.

**Rationale:** Consistency with existing gateway treatment policy. The card issuer fee is economically equivalent to a gateway fee — it is a cost of processing the payment, not Aura revenue. Treating it identically ensures clean accounting and preserves guardrail integrity.

---

### Decision #082 — Ledger Schema Extended for Virtual Card

**Decision:** Ledger schemas in Appendix D now include a `payment_channel` field (ENUM: `IN_APP`, `VIRTUAL_CARD_POS`) in the User Reward Ledger and Merchant Ledger metadata. The Payment Clearing sub-ledger now includes a `CARD_ISSUER_FEE_RECHARGE` entry type.

**Rationale:** The virtual card POS capability introduces a new payment channel that must be distinguishable in the ledger for reconciliation, reporting, and audit purposes. The card issuer fee is a new pass-through cost that must be tracked separately from gateway fees and platform revenue.

---

### Decision #083 — Anti-Fraud Section Extended for Virtual Card

**Decision:** Section 22 (Anti-Fraud Economics) now includes explicit mitigations for virtual card POS threats: merchant spoofing (real-time registry verification), transaction splitting (velocity controls), card sharing (device binding and biometric authentication), and POS terminal manipulation (PSP fraud controls and chargeback monitoring).

**Rationale:** The virtual card POS capability introduces new attack surfaces that must be addressed. Real-time merchant verification is the primary control; velocity controls and device binding are secondary defenses. Without these controls, the conditional POF/cashback logic could be gamed.

---

### Decision #084 — Economic Invariants Extended for Virtual Card

**Decision:** Section 28 (Economic Invariants) now includes:
- Rule 19: Virtual card POS transactions only trigger POF and cashback when the merchant is an active Aura-signed merchant.
- Rule 20: Virtual card issuer fees are pass-through costs and are not counted as Aura revenue.

**Rationale:** These invariants ensure that the virtual card POS capability cannot be used to bypass the economic guardrails or to inflate Aura revenue recognition. They are non-negotiable platform safety constraints.

---

### Decision #085 — Phase 1 Principles → Phase 3 Resolutions Table Extended

**Decision:** Section 29 now includes a row for "In-store payment capability" resolved as "Virtual card POS via CBE-licensed issuer; conditional on merchant signing status."

**Rationale:** Provides traceability from the Phase 1 principle (physical-world commerce is part of the local commerce layer) to its Phase 3 resolution (virtual card POS with conditional POF/cashback).

---

### Decision #086 — Worked Examples Extended for Virtual Card POS

**Decision:** Appendix E now includes:
- Example 2: Virtual Card POS at Aura-Signed Merchant, No Referral
- Example 3: Virtual Card POS at Non-Aura Merchant
- Example 6: Virtual Card POS with Champion Referral and 100% Match

**Rationale:** Demonstrates the conditional economic logic (POF and cashback at signed merchants; no POF or cashback at non-signed merchants) and confirms that the card issuer fee does not affect PTC or guardrail calculations.

---

### Decision #087 — Deferred Items List Extended with Virtual Card Handoff

**Decision:** Section 30 (Deferred Items) now includes "Virtual card cash withdrawal" deferred to "Future phase + regulatory review (requires E-money license)." Virtual card POS itself is marked as Stage 2 (Post-MVP).

**Rationale:** Clarifies that the virtual card POS capability is architecturally documented in Phase 3 but operationally deferred to Stage 2, and that cash withdrawal from the virtual card is a separate future-phase item requiring regulatory approval.

---

**End of Reasons & Decisions — Phase 3**

---

# Phase 3.1 Final Decisions

## Decision #071 — Monetization Is Multi-Layered

Aura uses transaction, software, advertising, and enterprise revenue rather than relying solely on transaction fees.

---

## Decision #072 — POF Remains Primary Revenue

POF remains the financial foundation.

---

## Decision #073 — Merchant Subscriptions Are a Core Recurring Revenue Layer

Merchant subscriptions monetize software value without depending entirely on GMV.

---

## Decision #074 — Referrer Subscriptions Monetize Professional Referral Tooling

Referrer plans do not buy higher RC percentages.

---

## Decision #075 — Advertising Is Merchant-Funded

Push, banner, and sponsored discovery campaigns are paid marketing services.

---

## Decision #076 — Sponsored Discovery Is Separate From Organic Ranking

Aura may monetize discovery while maintaining the integrity of organic discovery.

---

## Decision #077 — AI Is a Paid Software Layer

AI capabilities beyond the free/basic product surface become a recurring software revenue source.

---

## Decision #078 — AI Usage Is Bounded

Aura does not provide unrestricted AI usage on low fixed-price plans.

---

## Decision #079 — Enterprise Is a Custom Commercial Layer

Enterprise contracts may combine recurring fees, implementation, integrations, support, and AI.

---

## Decision #080 — Missions Are Not Automatically Platform Revenue

Mission rewards remain merchant-funded. Mission software monetization is deferred until willingness to pay is validated.

---

## Decision #081 — Personal Data Is Not a Revenue Product

Aura does not monetize identifiable personal user data.

---

## Decision #082 — Cashback Breakage Is Not a Planned Revenue Source

The business model must remain viable without users abandoning cashback.

---

## Decision #083 — Gateway Markup Is Not Aura Revenue

Payment-provider fees remain pass-through costs.

---

## Decision #084 — No Hidden Monetization

Every merchant charge requires explicit commercial disclosure.

---

## Decision #085 — Commercial Revenue Must Be Ledger-Backed

Every revenue event must map to an auditable ledger entry and source reference.

---

### Decision #086 — Category POF Ladder v2

**Decision:** Phase 3 v2 assigns the Platform One Fee per category (Phase 3 §3.1): C1 Food & Beverage / Cafés / Restaurants 8.5%, C2 Beauty & Wellness 8.5%, C3 Retail & General Merchandise 8.0%, C4 Home / Repair Services 7.0%, C5 Health / Education / Fitness & Professional Services 7.0%, C6 Events & Entertainment 6.0%, C7 Travel, Hotels & Packages 6.0%, C8 Electronics & High-Value Goods 5.0%, C9 Furniture & Home Appliances 4.0%, C10 Vehicles, Motorcycles & Auto Parts 3.0%, C11 Real Estate (Rental, Sale, Brokerage) 2.5%. The rate comes from the listed item's category, not the merchant tier.

**Rationale:** Flat volume tiers distorted margins for high-cost verticals and low-margin ones; a category ladder is disclosed, capped (8.5% max, 2.5% base), and reflects the true nature of each category's costs.

---

### Decision #087 — Individual Seller Discount v2

**Decision:** Individually listed items (non-company sellers) receive a 0.70× multiplier on their category POF rate (Phase 3 §3.3).

**Rationale:** Individual sellers lack the volume of companies; reducing their fees helps acquire informal merchants; the anti-abuse cap (10 txns / EGP 25,000 MNS/month) and reclassification rule bound the abuse surface.

---

### Decision #088 — ETA Accepts Aura's POF (Phase 3 v2)

**Decision:** Aura's POF is positioned as an ETA-visible, taxable marketplace/brokerage service fee (Phase 3 §27). The ETA-acceptance position rests on: no double-tax (POF is a separate taxable supply; Aura never supplies the goods), automatic collection at the statutory rate via ETA filings, full document-level transparency, input-VAT-credit benefit (≈12.1% of POF), formalization contribution, and prepaid-instrument traceability (Semi-Open Prepaid Card, §27.4).

**Rationale:** This gives Aura regulatory standing to compute and collect its fee transparently while respecting ETA's invoicing pipeline; ETA's own digital services framework (electronic distribution platforms) makes such platform-mediated fee collection a recognized precedent.

---

### Decision #089 — Map Presence: Active Posts + Follow-Persistence (Social Layer v1b)

**Decision:** An entity is on the map iff it has active posts (24h-active — Phase 3 §33.2) or is followed by the viewer with no active posts; the 7-day TTL from earlier drafts is canceled (Phase 3 §33.1–§33.3). Live location streams only while the entity has the app open.

**Rationale:** The user said: "the 24h-active is the sole mechanism... followed by the user will keep persistent... not change location only if opened."

---

### Decision #092 — Phase 8 — Social & Entertainment Layer (Map-First)

**Decision:** New file `Phase 8 — Social & Entertainment Layer (Map-First).md` — Phase 8 introduced (phases run to 7 today; Phase 8 keeps numbering consistent).

**Rationale:** The team wants a separate, numbered phase for the entertainment/social layer (people rules, circle UI, medium view, map zoom filtering, chat gift + streaming donation surfaces).

---

### Decision #093 — Post-to-Map Entry Rules

**Decision:** Phase 8 §8.2 — people appear on the map via 24h-active posts; unlimited posting per day; one-time labeled content is required; follow-persistence and unfollow-removes-presence added (Phase 8 §8.2).

**Rationale:** Follows from the user's map-presence rules.

---

### Decision #094 — Circle UI & Medium View

**Decision:** Phase 8 §8.4 (bordered circle by post count, dots border on overflow) and §8.5 (medium view above the circle: stories-style skip, person pic + name, prev/next arrows for fast-forward to adjacent people).

**Rationale:** User-specified UI.

---

### Decision #095 — Map Zoom Engagement Filtering

**Decision:** Phase 8 §8.6 — zoomed-out shows high-engagement people; zoomed-in shows more with lower thresholds.

**Rationale:** User-specified.

---

### Decision #096 — Chat Gift & Streaming Donation Money Surfaces

**Decision:** Phase 8 §8.9 — chat-gift model and streaming + donations modeled as money surfaces; implemented in Phase 3.1 / Phase 3.3.

**Rationale:** User-confirmed: "Money surfaces: yes, they belong to Phase 3.1/3.3".

---

### Decision #097 — People Rules & Safety

**Decision:** Phase 8 §8.7 — behavioral posting caps; unfollow escape hatch; one-time labels (all flagged for pinning in Phase 8.7.1).

**Rationale:** Team to review/verify caps with user.

---

### Decision #090 — Health Mode: No Infinite Scroll (Social Layer v2)

**Decision:** No-scrolling contract (Phase 3 §32): scrolling is replaced by moving the map to new people; applies to everyone by default.

**Rationale:** Matches the user-stated philosophy "at the end you may get tired → no scrolling, but moving around the map".

---

### Decision #091 — Map Privacy Accounting Is Mandatory (Social Layer v3)

**Decision:** All map visibility changes, post activation/expiry events, and consent actions append PRIVACY_EVENTs (Phase 3 Appendix I); account deletion removes all points.

**Rationale:** Location data is sensitive; the audit trail is the mechanism by which reviewers can verify no abuse.

---

### Decision #098 — Chat Gift & Stream Donation Money Surfaces (Phase 3.1 #37–#39)

**Decision:** Chat-as-payment: price per chat start by verified followers tier (0–999 free; 1k–1,999 → 5 EGP; 2k–3,999 → 10 EGP; 4k–7,999 → 15 EGP; ≥8k → 20 EGP). Donations are user-chosen amounts; platform takes a percentage of chat gift revenue and donation revenue (Phase 3.1 §37–§39, §31.1). Platform fee constants proposed at 5%, flagged for user decision.

**Rationale:** User's specs in Phase 8.9: chat price starts at 1k followers (5 EGP); stream donations are user-chosen; revenue = platform % of the transactions (chat gift, donations).

---

### Decision #099 — Chat Gift & Donation Attribution & Money Flow

**Decision:** Attribution: `Chat Gift → Chat Gift Revenue`, `Donation → Stream Donations Revenue` (Phase 3.1 §39.1); money flows viewer → chat fee → recipient (chat), viewer → donation → streamer (donations); Aura Platform % stays with Aura (Prepaid instrument, Phase 3 §27.4).

---

**End of Reasons & Decisions — Phase 3.1**
