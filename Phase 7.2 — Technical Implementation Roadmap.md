# Phase 7.2 — Technical Implementation Roadmap

**Status:** DEFINITIVE
**Date:** December 5, 2026
**Audience:** Engineering, Architecture, DevOps, Security, Product
**Companion Documents:** `Phase 7 — Technology Stack — Detailed Specification` (v2), `Phase 7.1 — Technical Architecture — Detailed Specification`, `Reasons & Decisions`
**Depends On:** Phase 1, Phase 2, Phase 2.1, Phase 3, Phase 3.1, Phase 3.3, Phase 4, Phase 4.1, Phase 5, Phase 5.1, Phase 6, Phase 6.1, Phase 7, Phase 7.1, Phase 8
**Next Phase:** Phase 7.3 — Repository & Infrastructure Setup

> **v3 architecture and model alignment (December 21, 2026):** Phase 3 v2 and Phase 5.1 v2 are authoritative for all financial and product rules. Legacy examples in this roadmap and its appendices—including referral roles/payouts, five-ledger and prepaid-wallet schemas, EGP 20,000 cap, old gift fees, and MVP withdrawal—are historical scaffolding, **not executable implementation instructions**. Generate migrations, APIs, and tests from the current six-ledger PP/Payout Balance model before running any sample SQL. Keep the React Native + Expo, SvelteKit, Supabase/PostgreSQL/PostGIS, and MapLibre stack. Production uses managed Supabase for authoritative data, Cloudflare for web/CDN/WAF, and a durable outbox/queue with replaceable stateless workers for long-running work; do not make a single VPS the production data plane. Track B's detailed walkthrough is not changed by this update.

---

# 1. Purpose

Phase 7 locked **technologies**. Phase 7.1 defined **architecture**. **Phase 7.2 is the ordered, concrete, production-grade build sequence** — exactly what to do, in what order, with copy-paste commands and generated artifacts. You build it yourself with my help. **Skill-calibrated:** `??` (you're strong) vs `?` (weak → I generate + explain + test).

**Goal:** ship a working **demonstration project that's production-grade**, **portfolio-ready full-stack**, following standard practices **idea → design → build → test → ship → iterate.**

**Repo note:** This workspace holds the phase documents. The **application itself lives in a separate repo** created in Phase 7.3; everything below is ready to paste/run there. I am not scaffolding app code into this docs workspace.

---

# 2. Ordered Build Sequence (do in order; slice-by-slice)

## PHASE 0 — Setup & Standards

| # | Step | You run / I provide | `?` support |
|---|---|---|---|
| 0.1 | Install Node 22 LTS, Git, VS Code (Svelte, ESLint, Prettier, Tailwind, PostgreSQL, GitLens, i18n-ally), Docker Desktop, **WSL2 Ubuntu (Windows)** | manual | `?/WSL2`,`?/Docker` → checklist (App B) |
| 0.2 | `npm i -g eas-cli supabase pnpm` | RUN | `?/Docker` safe |
| 0.3 | Create accounts: GitHub, Expo, Supabase, Cloudflare, Sentry, MapTiler, Paymob sandbox, OpenAI, optional n8n | manual | secrets list (App D) |
| 0.4 | `mkdir aura && cd aura && git init`; `.gitignore`, `.env.example`, README, `CHANGELOG`, `SECURITY.md`, `docs/adr`, Conventional Commits, Prettier, strict TS | RUN + I generate | — |
| 0.5 | Confirm **not in plan mode**; nothing committed to docs repo needed | — | — |

**Do NOT** put secrets in git. `.env` ignored; `.env.example` documented; `SUPABASE_SERVICE_ROLE_KEY` **server-only**; `EXPO_PUBLIC_*`/`PUBLIC_*` **only public** values.

## PHASE 1 — Requirements & Scope (already largely done)

* Re-affirm **Phase 1** MVP (Entertaining-first + commerce pay-through; loop **Entertain→Discover→Link→Transact→Reward→Return**; People Activity; map circles; 24h-active; no-scrolling), **Phase 2/2.1**, **Phase 3 v2/3.1** (POF + cashback/PP + pair Promo Windows + Payout Balance + gifts/donations + subscriptions + ads + AI), **Phase 4/4.1**, **Phase 5/5.1 v2**, **Phase 6/6.1**, **Phase 8**. Referral attribution, if used, is analytics-only.
* Choose **thin vertical slice** for first demo + a **portfolio narrative**. 
* Write **acceptance criteria** per feature (testable; tie to Phase 4 + §79 E2E). **No financial logic in client.**

## PHASE 2 — Design (Figma `??`, first)

* Research → personas → IA → journeys (consumer + business + Phase-8). 
* **Figma** design system: tokens (color/type/spacing/radius/elevation/motion; light/dark; **EN + Arabic RTL**); component library incl. **map circle + medium view + story skip + prev/next**; screens; prototype; **export tokens → `packages/design-tokens`** (shared Tailwind/NativeWind + SvelteKit). 
* Identity, app icon, splash; **Premiere + After Effects** (`??`) demo/portfolio video + screenshots. **a11y + responsive.** (You `?` Photoshop/Illustrator/XD → not needed; Figma.) **LiveKit `?` not needed MVP.**

## PHASE 3 — Architecture confirm (Phase 7.1; Phase 7.3 next)

* Modular monolith; domains; **DB schema conventions + key tables** (App C + Phase 7.1 §7); **PostGIS**; **RLS**; **migrations**; **auth model**; **API contracts**; **Edge Function list**; **financial ledger + transaction boundaries**; provider adapters; env/secrets; **ADRs**. 
* **`@aura/core`** shared TS+Zod+generated types; repo structure (App E). **Weak `?` → generated.**

## PHASE 4 — Scaffold monorepo (CONCRETE; App A commands)

```bash
mkdir aura && cd aura && git init
npm init -y
# (use pnpm or npm workspaces; add "workspaces":["apps/*","packages/*"])
npx create-expo-app apps/consumer --template blank-typescript
npx sv create apps/business                 # SvelteKit + Tailwind + TS + Cloudflare adapter
mkdir -p packages/core packages/supabase packages/design-tokens packages/config
mkdir -p supabase/migrations supabase/functions
```

**Consumer `apps/consumer`:** `npm i expo-router @supabase/supabase-js expo-secure-store zustand @tanstack/react-query zod @maplibre/maplibre-react-native expo-location expo-notifications expo-image-picker expo-image expo-linking nativewind tailwindcss @sentry/react-native i18next react-i18next expo-localization`; `app.json`+`eas.json`. **`app/` Expo Router.**

**Console `apps/business`:** `npm i @supabase/ssr @supabase/supabase-js svelte-i18n @sentry/sveltekit maplibre-gl`; Tailwind; `@sveltejs/adapter-cloudflare`. 

**Shared `@aura/core`:** TS+Zod; re-export; no RN/Svelte deps; workspace link. **TS strict; ESLint; Prettier.**

**Supabase local:** `npx supabase init && npx supabase start` (Docker; WSL2; `?/Docker`,`?/WSL2` safe; App B); `npx supabase gen types typescript --local > packages/supabase/types.ts`. `.env`. **(Skill `?` not blocking; commands.)**

## PHASE 5 — Backend first (Supabase; `?` DB design/RLS/functions/triggers → generated; you run + test)

Ordered:
1. **Schema migrations** `supabase/migrations/*.sql` (App C starter; then full; `supabase db reset`). 
2. **Conventions** (UUID, `timestamptz`, `created_at/updated_at`, `updated_at` trigger, CHECK/FK/UNIQUE, `BIGINT` piasters, `geography`, `active`, `active_at`, `append-only`). 
3. Add the transactional outbox and durable queue boundary for post-commit jobs; generate schema and financial operations from Phase 5.1 v2. **Do not run the legacy Appendix C SQL as a current schema.**
4. **`supabase gen types`**.
5. **RLS** `ENABLE ROW LEVEL SECURITY` + policies (App F); **tests** (anon + 2 users + cross-business + service-role separation).
6. **Auth** Supabase + current roles + business_members + `auth.uid()` + secure-store + SSR + guards (App G); `SUPABASE_SERVICE_ROLE_KEY` server-only. `?/auth`→wired.
7. **SQL functions + triggers + views** (Phase 7.1 §11; generated from Phase 5.1 v2 + tested).
8. **pg_cron** for bounded schedules; queue workers handle durable/long-running jobs with retries and dead-letter monitoring.
9. **Edge Functions (TS)** for short authenticated operations and verified webhooks (Phase 7.1 §10); `supabase functions deploy`. `?/functions`,`?/REST`→generated.
10. **Storage** private/public derivative buckets + policies + signed uploads. **Realtime** for bounded events, not durable jobs or high-frequency location transport. **Vault** secrets + Supabase secrets.
11. **Migration discipline** (`supabase db diff/push`, review, commit; no manual prod; `supabase db lint`; test restore/rollback procedure; **`?/database design`,`?/triggers`,`?/views`→generated + tested**).

## PHASE 6 — Consumer app (RN+Expo+TS), build slices

* **Shell:** Expo Router + auth guards + roles; Sentry; env; `@aura/core`; TanStack+Zustand; `@supabase/supabase-js`+secure-store; `expo-notifications`; `expo-location`; `expo-linking` deep links; NativeWind; i18n EN/AR RTL; a11y; loading/empty/error; theming; offline-safe. 
* **Auth.** 
* **Phase-8 map core:** MapLibre; location + manual fallback; people circles; 24h-active stories; controlled upload; medium view; follow/unfollow/like; zoom filtering; live location only while app is open; no infinite scroll; 24h sweep. Query only the visible viewport, bound results, preserve viewport state, lazy-load media, and profile render and tile performance on representative devices.
* **Detailed, checkpointed consumer slices:** complete the Phase 7.4.1 auth/business schema and RLS foundation first; Phase 7.5 then continues Track B with consumer auth, business onboarding, native map shell, and the people layer, one verified checkpoint at a time.
* **Commerce opt-in "Link":** business pin → business → activity → select → checkout → Paymob → verified webhook → order → PP award and six-ledger postings → fulfillment; gifts/donations follow PP escrow/conversion and Payout Balance rules. No referral financial UI or payout.
* **Notifications, saved, AI (optional), settings + PDPL (consent/DSR/delete), i18n, a11y, performance, polish.**
* **Vertical slices end-to-end** + test as you go. **EAS Build/Submit.**

## PHASE 7 — Business console (SvelteKit+Tailwind+TS; `??`)

Shell + `@supabase/ssr` + auth + roles; SSR; dashboards; **JOIN→BUILD→ACTIVATE→DISCOVER→CONVERT→RETAIN→OPTIMIZE**; activity + catalog + orders + financial (server-authoritative read-only views) + analytics + campaigns/ads + team + AI add-ons + people-activity + settings; no monetary referral surfaces; same `@aura/core` + generated types + RLS + Edge Functions; no client money writes; Cloudflare; i18n; a11y; Sentry.

## PHASE 8 — Payments, AI, Notifications, Automation

* **Payments:** Paymob sandbox→prod; `PaymentProvider`; intention + **HMAC verify** + **idempotent** + no secret to client; test all states (§80 Phase 7). `?/REST`,`?/auth`→wired. 
* **AI:** OpenAI `AIProvider`; approved context; pgvector; metering; caps; no key to client. `?/LLM APIs`→wired; `??` AI agents; **optional n8n behind backend** `??`. `??` image-gen/STT/TTS optional. 
* **Notifications:** Expo→FCM+APNs; consent; server. 
* PP, Payout Balance, gift/donation conversion, subscription, advertising, and AI billing paths are server-side and follow Phase 3 v2/5.1 v2. Stage-gate Purchased PP, virtual card POS, and payout withdrawal; do not model PP as a cash wallet.

## PHASE 9 — Testing (production-grade; calibrated; Phase 7 §75–§82)

* **Unit:** Vitest/Jest; integer-piaster financial, PP class/lot rules, Promo Window, eligibility, Zod, 24h-active, ledger invariants, gift escrow/donation decline and conversion; highest coverage.
* **Component:** RNTL + Svelte. **Integration:** app↔Supabase↔Auth↔DB↔Edge Fns/workers; RLS; SQL/pgTAP-style; concurrency (claim, inventory, webhook replay, PP credit/spend, refund, campaign, settlement, outbox retry, gift escrow, donation finalization, 24h sweep, follow). E2E: Maestro consumer + Playwright console; commerce + map/story + business. Security + payment + a11y + performance + recovery + regression. CI gate.

## PHASE 10 — CI/CD, environments, infra (GitHub Actions + EAS + Cloudflare + Supabase; `?/Docker`,`?/WSL2` safe)

* **`.github/workflows` (App I scaffold):** PR `tsc`, ESLint, Prettier, tests, generated-types check, `supabase db lint`, migration check, build; release integration + EAS Build/Submit + Cloudflare + reviewed migrations/functions + Playwright/Maestro.
* **Supabase:** migration-based, separate Dev/Staging/Prod projects, Vault + Supabase secrets, encryption, backup/PITR plan, and restore validation.
* **Async compute:** transactional outbox → durable queue → stateless worker service; separate deployment, retry/dead-letter handling, health checks, and queue-depth scaling. Select managed container hosting or replaceable VPS workers after region, legal, cost, and recovery review.
* **Mobile:** **EAS Build + EAS Submit**, channels `development|staging|production`, OTA `eas update`, app-store prep (icons/splash/privacy/listings; **After Effects + Premiere**; `??`). 
* **Web:** SvelteKit + **Cloudflare Pages/Workers**; preview + prod; per-env. 
* **Environments:** Dev (local Supabase + **Docker + WSL2 + commands**; test pay; mocks) → Staging → Prod. **Secrets isolation.** **`.env`/`.env.example`.**

## PHASE 11 — Security & Compliance hardening (Phase 7.1 §21; Phase 7 §111–§112)

RLS verified; server authority; no service-role in client; webhook verification; idempotency; Zod; signed file upload; rate limits; CSRF/XSS/injection controls; secrets; audit; append-only ledgers; PDPL (consent/DSR/delete/anonymize/retention); stage-gated payout; provider isolation; least privilege; no PII in logs. `SECURITY.md` and security tests.

## PHASE 12 — Performance, observability, cost

* **Perf:** PostGIS GiST + bounded viewport queries; TanStack cache; scoped realtime; map clustering/tiles as measured, circle/zoom batching, cached styles, debounced geocoding, lazy media, bundle and device profiling. Initial targets: p95 viewport query ≤300 ms; p95 core API ≤500 ms excluding provider time; realtime publication ≤1 sec after commit. Validate client-observed experience separately under local network conditions.
* **Observability:** Sentry RN+SvelteKit+Edge Fn+workers; structured logs (no PII); correlation; Supabase and queue health; backup status; provider health; business + people-engagement + financial dashboards; alerts and runbook. Test restore procedures before production.
* **Cost:** DB/storage/map/payment/AI/push/monitoring + **AI/map/edge/ad caps** + 24h volume. `?`→safe. (Phase 7 §94–§98.)

## PHASE 13 — Staging, QA, pilot, launch + portfolio/demo

* **Staging E2E + provider sandbox** (Paymob/MapTiler/OpenAI/FCM/APNs); QA + a11y + i18n AR RTL + responsive + offline; pilot; app stores. Production checklist includes migrations, secrets, RLS, queue/worker health, monitoring, backups, successful restore drill, runbook, docs/ADRs, CI green, SemVer.

## PHASE 14 — Iteration & maintenance

CI/CD; intentional upgrades (must pass); migration discipline; monitoring→fixes; metrics (Phase 4); provider swap; **Reasons & Decisions** + Phase 7/7.1/7.2/7.3 sync; scale later only on measured need. 

---

# 3. Build sequence for a **thin vertical slice** (start here; fastest to a working demo)

```text
0. setup + scaffold monorepo + local Supabase
1. migration: profiles + businesses + business_members + activities (+RLS) + generated types
2. Supabase Auth + roles + secure-store + SSR + guards
3. Consumer: map + location + business pin (no commerce yet)
4. People slice: people_stories + 24h-active + post + circle + medium view + follow + like (Phase 8)
5. Commerce slice: order + Paymob intention + verified webhook + transaction + ledger + cashback (one item)
6. Business console: business + activity + orders + analytics (minimal)
7. tests + CI + staging + EAS/Cloudflare + Sentry + PDPL minimal
→ then expand slices (non-financial attribution, ads, subscriptions, AI, gifts/donations, …)
```

---

# Appendix A — Exact commands (RUN; copy-paste)

**Setup + scaffold (see §PHASE 4).** 

**Local Supabase:**
```bash
npx supabase init
npx supabase start
npx supabase status
npx supabase db reset                                 # apply migrations + seed
npx supabase gen types typescript --local > packages/supabase/types.ts
npx supabase functions serve                          # local Edge Functions
npx supabase functions deploy                         # prod/staging
npx supabase db lint
npx supabase db push                                  # apply migrations to linked project
npx supabase db pull                                  # pull remote schema
npx supabase db diff
npx supabase migration new <name>
npx supabase secrets set KEY=value
npx supabase link --project-ref <ref>
```

**Codegen / quality:**
```bash
npx tsc --noEmit
npx eslint . --max-warnings=0
npx prettier --check .
npm test            # vitest / jest
```

**Mobile:**
```bash
npx expo start
npx expo run:android            # or run:ios (mac)
npx expo prebuild
npx eas build --profile development --platform all
npx eas build --profile staging   --platform all
npx eas build --profile production --platform all
npx eas submit --profile production --platform all
npx eas update --channel production
npx expo-doctor
```
(`npx sv create` for SvelteKit; use the selected Cloudflare adapter and deploy target consistently—`wrangler deploy` for Workers, or the Pages adapter and `wrangler pages deploy` when Pages is selected; use the matching local preview command.)

**Git:** `git checkout -b feat/...`, Conventional Commits, PR review, `git push` → GitHub Actions.

---

# Appendix B — Windows + WSL2 + Docker checklist (you `?`, I give commands; not blocking)

1. Windows 11; install **WSL2** (`wsl --install`, Ubuntu). 
2. **Docker Desktop**; Settings → Resources → WSL2 integration ON; `docker ps`. 
3. Use a **WSL2 shell** for `npx supabase start`. Docker pulls Supabase images. 
4. Node 22 LTS **inside WSL2**. 
5. **Managed Supabase** alternative reduces local Docker needs; `supabase link`. 
6. You don't need deep Docker/Postgres admin; `supabase` CLI + my commands suffice; **no `?/Docker`,`?/WSL2` blocker.** 
7. `.env` inside WSL2 repo; no secrets in git.

---

# Appendix C — First migration starter (I generate full; paste; `supabase db reset`; `?/database design`,`?/RLS`,`?/triggers` covered)

`supabase/migrations/0001_init.sql`:

```sql
create extension if not exists "pgcrypto";
create extension if not exists "postgis";
create extension if not exists "vector";

create or replace function public.set_updated_at() returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end $$;

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text, avatar_url text, locale text default 'en',
  role text not null default 'consumer' check (role in ('consumer','business','staff','admin')),
  verified boolean not null default false,
  created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
create policy "profiles_select_public" on public.profiles for select using (true);
create policy "profiles_upsert_own" on public.profiles for insert with check (auth.uid() = id);
create policy "profiles_update_own" on public.profiles for update using (auth.uid() = id) with check (auth.uid() = id);
create trigger trg_profiles_updated before update on public.profiles for each row execute function public.set_updated_at();

create table public.businesses (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete restrict,
  name text not null, category text not null, -- C1..C11 + individual flag below
  is_individual boolean not null default false,
  location geography(Point,4326),
  visible boolean not null default true, verified boolean not null default false,
  created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create index businesses_location_gix on public.businesses using gist (location);
alter table public.businesses enable row level security;
create policy "businesses_select_public" on public.businesses for select using (true);
create policy "businesses_owner_write" on public.businesses for all
  using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create trigger trg_businesses_updated before update on public.businesses for each row execute function public.set_updated_at();

create table public.business_members (
  business_id uuid not null references public.businesses(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  role text not null default 'staff' check (role in ('staff','admin')),
  primary key (business_id, user_id)
);
alter table public.business_members enable row level security;
create policy "bm_member_read" on public.business_members for select using (user_id = auth.uid());
create policy "bm_owner_manage" on public.business_members for all
  using (exists (select 1 from public.businesses b where b.id = business_id and b.owner_id = auth.uid()))
  with check (exists (select 1 from public.businesses b where b.id = business_id and b.owner_id = auth.uid()));

create table public.activities (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references public.businesses(id) on delete cascade,
  type text not null, title text not null, description text, media text,
  status text not null default 'draft' check (status in ('draft','published','active','expired','suspended')),
  price_piasters bigint, claim_limit integer, claims integer not null default 0,
  starts_at timestamptz, expires_at timestamptz,
  created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
alter table public.activities enable row level security;
create policy "activities_select_active" on public.activities for select using (status in ('published','active'));
create policy "activities_owner_write" on public.activities for all
  using (exists (select 1 from public.businesses b where b.id = business_id and (b.owner_id = auth.uid()
        or exists (select 1 from public.business_members m where m.business_id = b.id and m.user_id = auth.uid()))))
  with check (exists (select 1 from public.businesses b where b.id = business_id and b.owner_id = auth.uid()));
create trigger trg_activities_updated before update on public.activities for each row execute function public.set_updated_at();

-- Phase 8: people stories (24h-active sole presence)
create table public.people_stories (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null references auth.users(id) on delete cascade,
  media text, caption text, one_time boolean not null default false,
  location geography(Point,4326), active boolean not null default true,
  created_at timestamptz not null default now(), active_at timestamptz not null default now(),
  expires_at timestamptz not null default (now() + interval '24 hours')
);
create index people_stories_location_gix on public.people_stories using gist (location);
create index people_stories_person_idx on public.people_stories(person_id, active);
alter table public.people_stories enable row level security;
create policy "stories_select_active" on public.people_stories for select using (active = true);
create policy "stories_own_write" on public.people_stories for all using (person_id = auth.uid()) with check (person_id = auth.uid());

-- Phase 8: follows (followed + no active posts = persistent presence; verified count for chat-gift)
create table public.follows (
  follower_id uuid not null references auth.users(id) on delete cascade,
  followed_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (follower_id, followed_id),
  check (follower_id <> followed_id)
);
alter table public.follows enable row level security;
create policy "follows_select" on public.follows for select using (auth.uid() = follower_id or auth.uid() = followed_id);
create policy "follows_own" on public.follows for insert with check (follower_id = auth.uid());
create policy "follows_unfollow" on public.follows for delete using (follower_id = auth.uid());
```

*(`follows` + `people_stories.active` + `PRIVACY_EVENT` + Phase-5.1-v2 six-ledger/PP/Payout Balance model + payments + gift escrow + donations + pair Promo Window + transactional outbox/queue; **all money server-authoritative + append-only + idempotent + `BIGINT` piasters + UTC; no financial referral slice; `?/database design`,`?/RLS`,`?/triggers`,`?/views`,`?/functions`→generated + tested**.)*

---

# Appendix D — `.env.example` (no real secrets; `?/auth` covered; service-role server-only)

```bash
# Public (safe in client; Expo EXPO_PUBLIC_* / SvelteKit PUBLIC_*)
EXPO_PUBLIC_SUPABASE_URL=
EXPO_PUBLIC_SUPABASE_ANON_KEY=
PUBLIC_SUPABASE_URL=
PUBLIC_SUPABASE_ANON_KEY=
EXPO_PUBLIC_MAPTILER_KEY=
PUBLIC_MAPTILER_KEY=
EXPO_PUBLIC_SENTRY_DSN=
PUBLIC_SENTRY_DSN=

# Server-only (Edge Functions / SSR server; NEVER in client; .gitignore)
SUPABASE_SERVICE_ROLE_KEY=
SUPABASE_URL=
SUPABASE_ANON_KEY=
PAYMOB_API_KEY=
PAYMOB_SECRET=
PAYMOB_HMAC_SECRET=
PAYMOB_MERCHANT_ID=
OPENAI_API_KEY=
MAPTILER_KEY=
SENTRY_AUTH_TOKEN=
N8N_API_KEY=
N8N_WEBHOOK_URL=
FCM_SERVER_CREDENTIALS=        # or managed by Expo/EAS
APNS_KEY=                       # or managed by Expo/EAS
```

Supabase secrets + **Vault** for server; `.env` gitignored; `.env.example` committed. **No PII/secrets in logs.** (Skill `?/auth`→structured.)

---

# Appendix F — RLS summary (generated + tested; `?/RLS`,`?/database design`; service-role server-only; **not** sufficient for money → Edge Functions + atomic tx + idempotency)

```text
ENABLE ROW LEVEL SECURITY everywhere
- own profile r/w; public read active; business member/staff; admin; service role server-only
- people_stories: public read active; own write; privacy_event own+service
- follows/likes/views: own + relevant read; own write; unfollow own
- ledger/* money tables: own read (user/business) where appropriate; **writes ONLY via SECURITY DEFINER server fn + service-role Edge Functions; append-only; no client write**
- business tables: member/staff; cross-business isolation; no cross-business AI
```

Tests: anon, user A/B, cross-business, staff, admin, service-role separation. (`supabase test db`.) 

---

# Appendix G — Auth wiring (generated; `?/auth`,`?/REST`; **no client service-role**; secure-store + SSR + guards + `auth.uid()` + RLS; review)

* Consumer: `@supabase/supabase-js` + `expo-secure-store`; `onAuthStateChange`; Expo Router guards; refresh. 
* Console: `@supabase/ssr`; `+layout.server` session; `safeGetUser`; form actions; hooks. 
* `auth-callback` Edge Function. Roles via `profiles.role` + `business_members`. **Service-role only in Edge Functions/SSR server.** 

---

# Appendix H — First Edge Function starter: `paymob-webhook` (TS; verify + idempotent; `?/REST`,`?/functions`,`?/triggers`,`?/database design`,`?/auth`→generated + tested; **no client call; secret server-only**)

```ts
// supabase/functions/paymob-webhook/index.ts
import { serve } from "https://deno.land/std/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js";

const PAYMOB_HMAC_SECRET = Deno.env.get("PAYMOB_HMAC_SECRET")!;
const supabase = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!);

serve(async (req) => {
  const raw = await req.text();
  // 1) verify Paymob HMAC/signature against raw body + your shared secret (see Paymob docs; fail-closed)
  const ok = await verifyPaymobHmac(req.headers, raw, PAYMOB_HMAC_SECRET);
  if (!ok) return new Response("unauthorized", { status: 401 });

  const payload = JSON.parse(raw);
  const providerReference = String(payload?.id ?? payload?.transaction_id ?? "");
  const orderId = payload?.order_id ?? payload?.obj?.order?.id;
  const status = payload?.success ?? payload?.obj?.success;
  const idempotencyKey = `paymob:${providerReference}:${status}`;

  // 2) atomic + idempotent DB application (single tx; no dup; no partial; append-only ledger; no guardrail break)
  const { error } = await supabase.rpc("apply_verified_payment", {
    p_provider_reference: providerReference,
    p_order_id: orderId,
    p_status: status,
    p_payload: payload,
    p_idempotency_key: idempotencyKey,
  });
  if (error) return new Response("error", { status: 500 }); // provider will retry; function is idempotent

  return new Response("ok", { status: 200 });
});

async function verifyPaymobHmac(_headers: Headers, _raw: string, _secret: string): Promise<boolean> {
  // implement exact Paymob HMAC scheme; constant-time compare; fail-closed; (generated + tested)
  throw new Error("Implement and test Paymob's documented HMAC verification before enabling this endpoint.");
}
```

*(`apply_verified_payment` SQL `SECURITY DEFINER` + `SELECT FOR UPDATE` + idempotency + append-only ledgers + PP award/settlement + **no POF on non-MNS / no gift-as-POF** + guardrails; outbox event emitted in the same transaction; **generated + tested; secret server-only; no client; no service-role in client**.)* `?/REST`,`?/functions`,`?/triggers`,`?/auth`,`?/database design`→covered.

---

# Appendix I — CI/CD scaffold (`.github/workflows/ci.yml`; `?/Docker` not needed to read; generated; no secrets in repo; `?/WSL2` irrelevant in CI)

```yaml
name: ci
on: { pull_request: {}, push: { branches: [main] } }
jobs:
  checks:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with: { node-version: 22, cache: npm }
      - run: npm ci
      - run: npx tsc --noEmit
      - run: npx eslint . --max-warnings=0
      - run: npx prettier --check .
      - run: npm test -- --ci
      # Supabase local for db lint + migration check + tests (Docker available in CI):
      - uses: supabase/setup-cli@v1
      - run: supabase db start
      - run: supabase db lint
      - run: supabase db reset
      # - run: supabase test db
      # - run: npx playwright test
      # build: expo (eas build --local or CI) + sveltekit (adapter-cloudflare) + supabase functions deploy on release
```

Secrets via **GitHub Actions secrets + Supabase secrets + Vault**; **no secrets in repo.** EAS + Cloudflare deploy on release. 

---

# Appendix J — Skill-calibrated "what you run / what I generate"

| Step | You run | I generate |
|---|---|---|
| setup | installs + `supabase start` | `.env.example`, checklist (App B), commands |
| scaffold | `npx create-expo-app`, `npx sv create`, `mkdir`, `npm i` | `package.json`, tsconfig, ESLint/Prettier, workspaces, `@aura/core`, eas/svelte/cloudflare configs |
| schema | `supabase db reset`, `gen types`, `db push`, `db lint`, `db diff`, `test db` | **migrations + RLS + functions + triggers + views + seed + types + tests** (App C/F) |
| auth | review | wiring + roles + `auth-callback` + guards + secure-store + SSR (App G) `?/auth` |
| REST/Edge | `supabase functions serve/deploy` | typed contracts + **Edge Functions** + idempotency + verify (App H) `?/REST`,`?/functions`,`?/triggers`,`?/database design` |
| payments | Paymob sandbox keys (server) | `payment-intention` + **`paymob-webhook`** + recon + ledger + tests `?/auth`,`?/REST` |
| AI | (no key to client) | `AIProvider` + OpenAI + pgvector + metering + safety `?/LLM APIs`; `??` AI agents/n8n |
| Phase 8 | review | people-story + presence + follows + likes + circle + medium view + zoom + 24h + privacy + chat-gift/donation |
| CI/CD | `git push`, EAS/Cloudflare, `supabase` | workflows (App I) + envs + secrets + deploy; `?/Docker`,`?/WSL2` safe |
| testing | `npm test`, `tsc`, CI | unit/component/integration/**RLS**/**SQL**/concurrency/E2E/security/payment scaffolds |
| portfolio | Figma + After Effects + Premiere `??` + your build | architecture + docs + demo assets guidance |

---

# 4. Phase 7.2 Boundary & Next

Phase 7.2 defines the ordered build sequence and validation gates. Its legacy SQL/config appendices are historical examples, not current ready-to-run artifacts. Phase 7.3 defines repository and production infrastructure setup; implement schema, RLS, functions, and tests from the current Phase 3 v2 and Phase 5.1 v2 model.

**Next:** **Phase 7.3 — Repository & Infrastructure Setup** (repo skeleton, reviewed migrations, RLS, Auth, Edge Functions, outbox/queue/workers, CI/CD, environments, secrets, Cloudflare/EAS, privacy, backups/recovery, and runbooks).

---

**End of Phase 7.2 — Technical Implementation Roadmap**
