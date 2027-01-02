# System Design — Aura

**Status:** Zoom Level 1 confirmed & updated for Decision #214; Zoom Level 2 drafted for review
**Date:** 27 December 2026
**Scope:** Whole Aura platform (consumer app, business console, backend), consumer-first
**Market:** Egypt-first, Arabic + English bilingual

> **What this is:** A ground-up system-design definition of Aura, written level by level:
> Zoom 1 (high level) → Zoom 2 (architecture) → Zoom 3 (tech stack & implementation).
> It **builds on** the existing Phase documents with traceability. Conflicts are flagged
> in §6 of the relevant file, never silently overridden.

---

## 1. Zoom map

| Zoom | Question answered | Files | Status |
|---|---|---|---|
| 1 — High level | Who is it for, what are we building, under which constraints? | `01`, `02`, `03` | Confirmed; updated for Decision #214 (Jan 2, 2027) |
| 2 — Architecture | Which external services, and how is the code structured? | `04`, `05` | Draft — for review |
| 3 — Tech stack & implementation | Protocols, API, schema, data, media, security, observability | `06`–`12` | Not started |
| — | Traceability and open questions across all levels | `13` | Created (Step 9) |

Work stops at each zoom boundary for review. Zoom 2 does not start until Zoom 1 is confirmed.

## 2. File index

| File | Topic | Zoom |
|---|---|---|
| `01-users-and-context.md` | User base (age, tech level, device, language, region, profession) and contexts of use | 1 |
| `02-features-and-functional-requirements.md` | Features → numbered functional requirements (`FR-…`) | 1 |
| `03-non-functional-requirements.md` | Battery, network, memory, performance, localization, scale (`NFR-…`) | 1 |
| `04-external-services.md` | External services: messaging, auth, media, contact, analytics, notifications, maps, payments | 2 |
| `05-architecture-and-code-structure.md` | Layers, patterns (MVVM/MVI, clean architecture, repository), module boundaries | 2 |
| `06-communication-protocols.md` | REST / WebSocket / SSE / GraphQL decisions | 3 |
| `07-api-design.md` | Endpoints/RPCs, contracts, pagination, errors | 3 |
| `08-database-schema.md` | Tables, relations, indexes | 3 |
| `09-data-policies.md` | Offline-first, single source of truth, sync, conflict resolution | 3 |
| `10-media-handling.md` | Media types, upload/download, chunking, caching | 3 |
| `11-security.md` | Auth, token/key storage, encryption model | 3 |
| `12-observability.md` | Crash reporting, analytics, performance monitoring, remote config, A/B | 3 |
| `13-traceability-and-open-questions.md` | Requirement → source mapping, conflict log, open questions | All |

## 3. Sources and precedence

This folder does not replace the Phase documents. It re-states them as a design, in this order:

| Order | Source | Role |
|---|---|---|
| 1 | Phase 3 v2 — Business Model, Economics & Monetization (Unified Final) | Authoritative product/economic model. Wins on conflict. |
| 2 | Phase 5.1 v2 — Technical Product Rules | Authoritative technical behavior (`IDT`, `ACTT`, `COMT`, `RWDT`, `CWRT`, `PPT`, `ENGT`, `DSCT`, invariants). |
| 3 | Phase 7.1 — Technical Architecture | Architecture, data conventions, RLS, map/PostGIS. |
| 4 | Phase 8 §§8.2–8.6 — Social & Entertainment Layer | People-layer behavior: 24h stories, follow-persistence, live location, circles, medium view, zoom filtering. |
| 5 | Phase 6 / 6.1 — UX specifications | Surface and interaction behavior, accessibility, Arabic UX. |
| 6 | Phase 1 / 2 / 2.1 — Product definition and Egypt market evidence | Positioning, users/actors, market sizing (with evidence tiers). |
| 7 | Phase 7 / 7.2 / 7.4.1 / 7.5 | Stack targets and performance budgets; roadmap; reconciled schema baseline; consumer build slices and staging. |

Phase 7.4 starter SQL is historical scaffolding only (Phase 7.4.1 §2) and is never cited as authority.

## 4. Confirmed decisions

| # | Decision |
|---|---|
| D-01 | Folder is `System design/` at the documentation-repo root. |
| D-02 | Scope is the whole platform — consumer app, business console, backend — consumer-first. |
| D-03 | Egypt-first; Arabic + English bilingual (Arabic is first-class, RTL). |
| D-04 | Builds on the Phase documents with traceability; conflicts are flagged, not overridden. |
| D-05 | One file per topic; reviewed level by level. |
| D-06 | **Decision #214 expansion (Jan 2, 2027):** additive Random/Play/Group Events/supervised Date/C2C/Hire + Core Monetization Principle (free limits → subscription or per-use; business trials), propagated through Phases 1–8 and reflected in files 01–03 (§12A/§12A requirements). Date + wagering fail-closed pending legal gates. See `Reasons & Decisions.md` #214 and file 13. |

## 5. Staging model (used across all files)

Requirements carry a stage tag. Conflating these stages is the single easiest way to misread the sources, so every `FR` in `02` is tagged:

| Tag | Meaning | Source |
|---|---|---|
| `FND` | Foundation now: Phase 7.4.1 schema baseline + Phase 7.5 consumer slices 1–4 | Phase 7.5 §§4–7 |
| `MVP` | Full product MVP: P0/P1 marketplace + Stage 1 monetization, built in later roadmap phases | Phase 2.1 §34; Phase 3 §16.6 |
| `S2` | Stage 2, licensing/partner-gated, **fail-closed OFF** until its gate passes | Phase 3 §16.6, §27; Phase 5.1 `TPR-010`, `PPT-029` |
| `DEF` | Deferred / future (Stage 3–4 or validation-gated) | Phase 3 §§15, 27 |

`FND` explicitly excludes checkout/payments, financial rewards, and the full financial schema
(Phase 7.5 §1; Phase 7.4.1 §1). A feature being in `02` does **not** mean it is in the foundation slice.

## 6. How to read requirement tables

- IDs: `FR-<AREA>-<nn>` (functional, file 02), `NFR-<AREA>-<nn>` (non-functional, file 03), `OQ-<AREA>-<nn>` (open questions).
- **Source** — the Phase document/section the statement traces to. Every row has one.
- **Status** values: `Sourced` (stated in a source) · `Proposed target` (a numeric target this design proposes, not in a source — needs confirmation) · `TBD` (must be pinned before the stated gate).
- Money is integer piasters (`BIGINT`), never float; timestamps are UTC `timestamptz`; server time is authoritative (Phase 5.1 `TPR-002`, `TPR-007`; Phase 7.1 §7.1). Calendar boundaries for Egyptian budgets use `Africa/Cairo`.

## 7. Review gates

1. **Zoom 1 gate (passed, updated Jan 2, 2027):** user base/contexts, feature scope + staging, and NFR targets in files 01–03 confirmed as amended by Decision #214.
2. **Zoom 2 gate (now):** confirm external-service choices and architecture/code structure (files 04–05).
3. **Zoom 3 gate:** confirm protocols, API, schema, data/media/security/observability decisions (files 06–12).
4. File `13` is maintained at every gate.

## 8. Document control

| Date | Change | Status |
|---|---|---|
| 2026-12-27 | Folder created; Zoom 1 drafted (files 01–03) from Phase 1, 2, 2.1, 3, 5.1, 6, 7, 7.1, 7.2, 7.4.1, 7.5, 8 | Draft for review |
| 2027-01-02 | Decision #214 expansion propagated through Phases 1–8 (Steps 0–8); files 01–03 updated (§12A/expansion actors & requirements); file 13 created; Zoom 2 drafted (files 04–05) | Zoom 1 confirmed (as amended); Zoom 2 for review |
