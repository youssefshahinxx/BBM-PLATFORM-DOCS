# Phase 7.3 — Repository & Infrastructure Setup — Detailed Specifications

**Status:** DEFINITIVE
**Date:** December 5, 2026
**Audience:** Engineering, Architecture, DevOps, Security, Product
**Companion Documents:** `Phase 7 — Technology Stack — Detailed Specification` (v2), `Phase 7.1 — Technical Architecture — Detailed Specification`, `Phase 7.2 — Technical Implementation Roadmap`, `Reasons & Decisions`
**Depends On:** Phase 1, Phase 2, Phase 2.1, Phase 3, Phase 3.1, Phase 3.3, Phase 4, Phase 4.1, Phase 5, Phase 5.1, Phase 6, Phase 6.1, Phase 7, Phase 7.1, Phase 7.2, Phase 8
**Application Repo:** **separate** `aura` monorepo (this documents workspace stays docs-only). Nothing is scaffolded into the phase-docs repo.

> **v3 architecture and model alignment (December 21, 2026):** Phase 3 v2 and Phase 5.1 v2 are authoritative. The repository/tooling patterns remain useful, but the SQL, RLS, function, view, and endpoint examples in Appendix C onward are legacy scaffolding—not a current complete schema and **must not be deployed as written**. Rebuild financial/domain migrations from Phase 5.1 v2: six logical ledgers, PP classes/lots and escrow, Payout Balance origin lots/holds, pair Promo Window, no referrer role or financial referral objects, and no retired `prepaid_accounts` model. Production uses managed Supabase for authoritative user data and database services, Cloudflare for web delivery/CDN/WAF, and a durable outbox/queue with replaceable stateless worker compute. A VPS may host workers only; it is not the sole production database, object store, queue, or app node. Choose region/provider only after latency, legal/data-residency, cost, and recovery review.

---

# 1. Purpose

Phase 7.2 gives the ordered build phases and exit criteria; Phase 7.4.1 reconciles the schema migration baseline before consumer work. **Phase 7.3 defines the repository structure, environment boundaries, production topology, and operational controls** for Aura's separate application repo: monorepo skeleton, Supabase local/managed workflow, schema/RLS generated from Phase 5.1 v2, Auth, bounded Edge Functions, outbox/queue/workers, CI/CD, secrets, Cloudflare, EAS, PDPL/data lifecycle, observability, backup/recovery, and runbooks. The legacy SQL appendices are illustrative migration fragments, not a current deployable schema. **No secrets in repo; no service-role in client.**

**App repo location:** create **`aura`** as a **new git repo** (separate from this docs workspace). Apply schema and security policy only after the current Phase 5.1 v2 model has been translated into reviewed migrations and tests.

---

# 2. Repository Structure (monorepo)

```text
aura/                                   # NEW separate git repo
├─ .github/
│  ├─ workflows/                        # ci.yml · release-mobile.yml · deploy-web.yml · deploy-supabase.yml · deploy-worker.yml
│  ├─ CODEOWNERS · dependabot.yml · pull_request_template.md · ISSUE_TEMPLATE/
├─ apps/
│  ├─ consumer/                         # React Native + Expo + TS; Expo Router; NativeWind; Sentry RN
│  │  ├─ app/                           # Expo Router routes (+ auth/role guards; deep links; `+not-found`, `_layout`)
│  │  ├─ assets/                        # icon, splash, fonts
│  │  ├─ src/{components,hooks,lib,features,state,i18n,theme,supabase}
│  │  ├─ app.json · eas.json · tsconfig.json · .env.example · babel.config.js · metro.config.js
│  ├─ business/                         # SvelteKit + Tailwind + TS; @supabase/ssr; Cloudflare adapter; Sentry
│  │  ├─ src/{routes,lib,app.css,app.d.ts} · static · svelte.config.js · vite.config.ts · tsconfig.json · wrangler.toml · .env.example
│  ├─ worker/                           # TypeScript container worker; queue consumers; media/jobs; stateless
│  │  ├─ src/{jobs,providers,lib} · Dockerfile · tsconfig.json · .env.example
├─ packages/
│  ├─ core/                             # @aura/core: domain types · Zod schemas · pure logic · API contracts · error model (no RN/Svelte deps)
│  ├─ supabase/                         # generated DB types · typed clients (mobile/SSR) · RLS helpers · query keys
│  ├─ design-tokens/                    # shared tokens → Tailwind/NativeWind + SvelteKit
│  └─ config/                           # shared eslint/tsconfig/prettier
├─ supabase/
│  ├─ config.toml
│  ├─ migrations/                       # reviewed, ordered SQL generated from Phase 5.1 v2 (legacy Appendix C is not deployable)
│  ├─ seed.sql
│  ├─ functions/                        # Edge Functions (TypeScript/Deno); `_shared/` (App F/G); see §F
│  └─ tests/                            # SQL tests (pgTAP-style / `supabase test db`) for schema/RLS/functions
├─ docs/
│  ├─ adr/                              # architecture decision records
│  ├─ architecture.md · security.md · runbook.md · pdpl.md · onboarding.md · api.md
├─ scripts/                             # `setup.sh`, `seed.sh`, `gen-types.sh`, `check.sh`, `deploy-worker.sh`
├─ .env.example · .gitignore · .editorconfig · .nvmrc (22) · package.json (workspaces) · pnpm-workspace.yaml (if pnpm)
├─ README.md · CHANGELOG.md · SECURITY.md · LICENSE
```

**Workspaces:** `"workspaces":["apps/*","packages/*"]`. **`@aura/core`** no RN/Svelte deps. **App code is NOT in this docs workspace.** 

---

# 3. Tooling Baseline

* **Node 22 LTS** (`.nvmrc`), npm workspaces or **pnpm**, **TypeScript strict**, **ESLint + Prettier + `.editorconfig`**, Conventional Commits, SemVer, Husky/lint-staged (optional), `CHANGELOG`, `SECURITY.md`, ADRs. 
* **Consumer:** Expo SDK pinned; `expo-router`, `nativewind`, `@supabase/supabase-js`, `expo-secure-store`, `zustand`, `@tanstack/react-query`, `zod`, `@maplibre/maplibre-react-native`, `expo-location`, `expo-notifications`, `expo-image-picker`, `expo-image`, `expo-linking`, `@sentry/react-native`, `i18next`, `react-i18next`, `expo-localization`. `eas.json`. 
* **Console:** SvelteKit + Tailwind + `@sveltejs/adapter-cloudflare`, `@supabase/ssr`, `@supabase/supabase-js`, `svelte-i18n`, `@sentry/sveltekit`, `maplibre-gl`. `wrangler.toml`. 
* **Worker:** TypeScript container, queue adapter, idempotent handlers, health/readiness endpoints, structured logs/traces, graceful shutdown, bounded concurrency. Keep provider-specific queue/compute details behind config/adapters until the cloud-provider ADR is approved.
* **Supabase CLI**, **`supabase gen types`**, **`supabase db lint`**, `supabase test db`. 

---

# 4. Environment & Secrets

## 4.1 Environment matrix

```text
Local Development  (supabase local + Docker + WSL2; test Paymob; mocks; no prod creds)
Staging            (separate Supabase project + EAS staging + Cloudflare preview + provider sandbox + QA + pilot prep)
Production         (separate Supabase project + EAS production + Cloudflare prod + real + backups + monitoring + secrets)
```

## 4.2 `.gitignore` (must ignore)

```text
node_modules/ · dist/ · build/ · .expo/ · .svelte-kit/ · .turbo/ · coverage/
.env · .env.* · !.env.example · *.local · *.key · *.pem · supabase/.temp/ · .DS_Store
android/ · ios/            # generated native dirs (expo prebuild; EAS manages; don't commit unless customizing)
.cloudflare/ · .wrangler/ · .sentryclirc · *.log
```

## 4.3 `.env.example` (committed; **no real secrets**; `?/auth`→structured)

```bash
# ---- Public (safe in client; Expo EXPO_PUBLIC_* / SvelteKit PUBLIC_*) ----
EXPO_PUBLIC_SUPABASE_URL=
EXPO_PUBLIC_SUPABASE_ANON_KEY=
PUBLIC_SUPABASE_URL=
PUBLIC_SUPABASE_ANON_KEY=
EXPO_PUBLIC_MAPTILER_KEY=
PUBLIC_MAPTILER_KEY=
EXPO_PUBLIC_SENTRY_DSN=
PUBLIC_SENTRY_DSN=

# ---- Server-only (Edge Functions / SSR server; NEVER in client; never in logs/git) ----
SUPABASE_URL=
SUPABASE_ANON_KEY=
SUPABASE_SERVICE_ROLE_KEY=          # bypasses RLS; server-only!
PAYMOB_API_KEY=
PAYMOB_SECRET=
PAYMOB_HMAC_SECRET=
PAYMOB_MERCHANT_ID=
PAYMOB_PUBLIC_KEY=
OPENAI_API_KEY=
MAPTILER_KEY=
SENTRY_AUTH_TOKEN=
N8N_API_KEY=
N8N_WEBHOOK_URL=
FCM_SERVER_CREDENTIALS=             # or managed by Expo/EAS
APNS_KEY=                           # or managed by Expo/EAS
EAS_TOKEN=
CLOUDFLARE_API_TOKEN=
CLOUDFLARE_ACCOUNT_ID=
```

## 4.4 Secrets storage

* **Local:** `.env` (gitignored) + `.env.example`. 
* **CI:** **GitHub Actions secrets** + environments. 
* **Supabase Edge Functions:** `supabase secrets set KEY=value` (project secrets). 
* **Sensitive in-DB secrets:** **Supabase Vault** (`pgsodium` pending deprecation). 
* **Never** in client, binaries, public config, logs, commits, README. **`SUPABASE_SERVICE_ROLE_KEY` server-only.** **`SUPABASE_ANON_KEY` + RLS for client.** **No provider key to client. No model key to client.** (Phase 7 §47.) **PDPL.** 

---

# 5. Supabase Project Setup

**App B (Windows + WSL2 + Docker) checklist** (`?/Docker`,`?/WSL2` not blocking; managed alternative): WSL2 Ubuntu + Docker Desktop WSL2 integration; Node 22 in WSL2; `npx supabase init`; `npx supabase start` (Docker; `docker ps`); `supabase status`. **Managed Supabase** alternative: `supabase link --project-ref <ref>`, `supabase db push`, `supabase secrets set`, remote types. 

```bash
npx supabase init
npx supabase start
npx supabase db reset                                 # apply migrations + seed
npx supabase gen types typescript --local > packages/supabase/types.ts
npx supabase functions serve
npx supabase db lint && npx supabase test db          # if tests added
```

`supabase/config.toml`; **extensions `pgcrypto`, `postgis`, `vector`, `pg_cron`.** 

---

# Appendix C — Legacy Database Migration Examples (NOT deployable as written)

> These fragments predate the authoritative Phase 3 v2 / Phase 5.1 v2 model and are retained only as historical scaffolding. Do not paste or deploy this appendix. Rebuild and review the current schema, RLS, functions, views, queue/outbox, and tests from the authoritative phases before running migrations.

## C.0 `0001_init_extensions.sql`

```sql
create extension if not exists "pgcrypto";
create extension if not exists "postgis";
create extension if not exists "vector";
create extension if not exists "pg_cron";
```

## C.1 `0002_conventions.sql` — shared trigger + helpers

```sql
create or replace function public.set_updated_at() returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end $$;

-- append-only guard for financial tables
create or replace function public.forbid_mutation() returns trigger language plpgsql as $$
begin raise exception 'append-only table % cannot be modified', tg_table_name; end $$;

-- safe auth.uid()
create or replace function public.uid() returns uuid language sql stable as $$ select auth.uid() $$;
```

## C.2 `0003_identity.sql`

```sql
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text, avatar_url text, locale text default 'en',
  role text not null default 'consumer' check (role in ('consumer','business','staff','admin','referrer')),
  verified boolean not null default false,
  created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
create policy p_sel on public.profiles for select using (true);
create policy p_ins on public.profiles for insert with check (auth.uid() = id);
create policy p_upd on public.profiles for update using (auth.uid() = id) with check (auth.uid() = id);
create trigger trg_u before update on public.profiles for each row execute function public.set_updated_at();

create table public.consent (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  type text not null, granted boolean not null, created_at timestamptz not null default now()
);
alter table public.consent enable row level security;
create policy c_own on public.consent for all using (user_id = auth.uid()) with check (user_id = auth.uid());

create table public.privacy_event (   -- Phase 3 Appendix I; PRIVACY_EVENT accounting
  id uuid primary key default gen_random_uuid(),
  account_id uuid not null,
  type text not null check (type in ('VISIBILITY_CHANGE','ACTIVE_EXPIRY')),
  point jsonb, consent_action text check (consent_action in ('OPT_IN','OPT_OUT','AUTO')),
  timestamp timestamptz not null default now()
);
alter table public.privacy_event enable row level security;
create policy pe_own_read on public.privacy_event for select using (account_id = auth.uid());
-- writes via SECURITY DEFINER / service-role only
```

## C.3 `0004_business.sql`

```sql
create table public.businesses (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete restrict,
  name text not null, category text not null,         -- C1..C11
  is_individual boolean not null default false,       -- 0.70x POF multiplier (Phase 3)
  location geography(Point,4326),
  visible boolean not null default true, verified boolean not null default false,
  hours jsonb, contact jsonb,
  created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create index businesses_location_gix on public.businesses using gist (location);
alter table public.businesses enable row level security;
create policy b_sel on public.businesses for select using (true);
create policy b_wr on public.businesses for all using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create trigger trg_u before update on public.businesses for each row execute function public.set_updated_at();

create table public.business_members (
  business_id uuid not null references public.businesses(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  role text not null default 'staff' check (role in ('staff','admin')),
  primary key (business_id, user_id)
);
alter table public.business_members enable row level security;
create policy bm_read on public.business_members for select using (user_id = auth.uid());
create policy bm_manage on public.business_members for all
  using (exists(select 1 from public.businesses b where b.id=business_id and b.owner_id=auth.uid()))
  with check (exists(select 1 from public.businesses b where b.id=business_id and b.owner_id=auth.uid()));

create table public.catalog_items (
  id uuid primary key default gen_random_uuid(),
  business_id uuid not null references public.businesses(id) on delete cascade,
  name text not null, price_piasters bigint, inventory integer,
  created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
alter table public.catalog_items enable row level security;
create policy ci_sel on public.catalog_items for select using (true);
create policy ci_wr on public.catalog_items for all
  using (exists(select 1 from public.businesses b where b.id=business_id and (b.owner_id=auth.uid() or exists(select 1 from public.business_members m where m.business_id=b.id and m.user_id=auth.uid()))))
  with check (exists(select 1 from public.businesses b where b.id=business_id and b.owner_id=auth.uid()));
```

## C.4 `0005_activities.sql` (business Activities; Phase 1 §11; claim-safe)

```sql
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
create policy a_sel on public.activities for select using (status in ('published','active'));
create policy a_wr on public.activities for all
  using (exists(select 1 from public.businesses b where b.id=business_id and (b.owner_id=auth.uid() or exists(select 1 from public.business_members m where m.business_id=b.id and m.user_id=auth.uid()))))
  with check (exists(select 1 from public.businesses b where b.id=business_id and b.owner_id=auth.uid()));
create trigger trg_u before update on public.activities for each row execute function public.set_updated_at();
```

## C.5 `0006_people_entertainment.sql` (Phase 8 + Phase 3 §32–§33 + Phase 1 §11; 24h-active sole; no 7d TTL; live-when-open; no-scrolling)

```sql
create table public.people_stories (
  id uuid primary key default gen_random_uuid(),
  person_id uuid not null references auth.users(id) on delete cascade,
  media text, caption text, one_time boolean not null default false,   -- one-time LABEL; profile persists
  location geography(Point,4326),
  active boolean not null default true,
  created_at timestamptz not null default now(), active_at timestamptz not null default now(),
  expires_at timestamptz not null default (now() + interval '24 hours')  -- 24h-active; auto-inactive; no other presence mechanism
);
create index ps_loc on public.people_stories using gist (location);
create index ps_person on public.people_stories(person_id, active);
create index ps_active on public.people_stories(active, expires_at);
alter table public.people_stories enable row level security;
create policy s_sel on public.people_stories for select using (active = true);
create policy s_wr on public.people_stories for all using (person_id = auth.uid()) with check (person_id = auth.uid());

create table public.person_presence (
  person_id uuid primary key references auth.users(id) on delete cascade,
  location geography(Point,4326), app_open boolean not null default false,   -- live location ONLY while app open
  visible boolean not null default true, last_seen timestamptz not null default now()
);
alter table public.person_presence enable row level security;
create policy pp_sel on public.person_presence for select using (visible = true);
create policy pp_own on public.person_presence for all using (person_id = auth.uid()) with check (person_id = auth.uid());

create table public.follows (   -- followed + no active posts = persistent presence; unfollow removes; verified count for chat-gift
  follower_id uuid not null references auth.users(id) on delete cascade,
  followed_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (follower_id, followed_id), check (follower_id <> followed_id)
);
alter table public.follows enable row level security;
create policy f_sel on public.follows for select using (auth.uid()=follower_id or auth.uid()=followed_id);
create policy f_ins on public.follows for insert with check (follower_id=auth.uid());
create policy f_del on public.follows for delete using (follower_id=auth.uid());

create table public.likes (
  id uuid primary key default gen_random_uuid(),
  story_id uuid not null references public.people_stories(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(), unique (story_id, user_id)
);
alter table public.likes enable row level security;
create policy l_sel on public.likes for select using (true);
create policy l_ins on public.likes for insert with check (user_id=auth.uid());
create policy l_del on public.likes for delete using (user_id=auth.uid());

create table public.story_views (
  story_id uuid not null references public.people_stories(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(), primary key (story_id, user_id)
);
alter table public.story_views enable row level security;
create policy v_sel on public.story_views for select using (true);
create policy v_ins on public.story_views for insert with check (user_id=auth.uid());
```

## C.6 `0007_finance_ledger.sql` (Phase 1 §14 + Phase 3 + Phase 3.1; append-only; BIGINT piasters; UTC; idempotent; no e-money MVP; no multi-attribution; no hidden revenue; `?/database design`,`?/triggers`→generated + tested)

```sql
create table public.ledger_accounts (
  id uuid primary key default gen_random_uuid(), name text not null unique, created_at timestamptz not null default now()
);

create table public.ledger (   -- APPEND-ONLY; no UPDATE/DELETE; corrections = new compensating rows
  id uuid primary key default gen_random_uuid(),
  account_id uuid not null references public.ledger_accounts(id),
  event_id uuid not null, transaction_id uuid, order_id uuid, request_id uuid, operation_id uuid,
  provider_reference text, reversal_of uuid references public.ledger(id),
  payment_channel text check (payment_channel in ('IN_APP','VIRTUAL_CARD_POS','PREPAID','CHAT_GIFT','DONATION')),
  amount_piasters bigint not null,                 -- BIGINT piasters; signed double-entry; no float
  currency text not null default 'EGP',
  idempotency_key text not null unique,            -- no duplicate processing
  metadata jsonb, created_at timestamptz not null default now()   -- UTC
);
create index ledger_account on public.ledger(account_id, created_at);
create index ledger_tx on public.ledger(transaction_id);
alter table public.ledger enable row level security;
-- reads restricted; writes ONLY via SECURITY DEFINER server fn + service-role; no client write
create trigger trg_appendonly before update or delete on public.ledger for each row execute function public.forbid_mutation();

create table public.payment_intents (
  id uuid primary key default gen_random_uuid(), order_id uuid, provider_reference text unique,
  amount_piasters bigint not null, status text, created_at timestamptz not null default now()
);
create table public.payment_provider_events (   -- idempotent webhook store; HMAC-verified
  id uuid primary key default gen_random_uuid(), provider_reference text, event_id text unique,
  payload jsonb, verified boolean not null default false, created_at timestamptz not null default now()
);
create table public.orders (
  id uuid primary key default gen_random_uuid(), user_id uuid, business_id uuid,
  status text not null default 'created' check (status in ('created','payment_pending','paid','completed','settled','failed','refunded','chargeback','adjusted')),
  total_piasters bigint not null, created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create table public.transactions (
  id uuid primary key default gen_random_uuid(), order_id uuid, provider_reference text unique,
  amount_piasters bigint not null, status text, created_at timestamptz not null default now()
);
create table public.refunds ( id uuid primary key default gen_random_uuid(), transaction_id uuid, amount_piasters bigint not null, created_at timestamptz not null default now() );
create table public.chargebacks ( id uuid primary key default gen_random_uuid(), transaction_id uuid, amount_piasters bigint not null, created_at timestamptz not null default now() );
create table public.settlements ( id uuid primary key default gen_random_uuid(), provider_reference text, amount_piasters bigint not null, created_at timestamptz not null default now() );
create table public.gateway_fees ( id uuid primary key default gen_random_uuid(), transaction_id uuid, amount_piasters bigint not null, created_at timestamptz not null default now() ); -- pass-through; not revenue
create table public.prepaid_accounts (   -- Phase 3.1 Semi-Open Prepaid instrument; ledger-backed; NO cash withdrawal MVP; no e-money
  id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
  balance_piasters bigint not null default 0, created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
alter table public.prepaid_accounts enable row level security;
create policy pa_own_read on public.prepaid_accounts for select using (user_id=auth.uid()); -- writes server-only
```

## C.7 `0008_referrals_rewards.sql` (Phase 3; separate from `follows`; server-authoritative; clawback)

```sql
create table public.referrals ( id uuid primary key default gen_random_uuid(), referrer_id uuid, referred_id uuid, attributed_at timestamptz, window_ends_at timestamptz, status text, created_at timestamptz not null default now() );
create table public.referral_events ( id uuid primary key default gen_random_uuid(), referral_id uuid, type text, amount_piasters bigint, created_at timestamptz not null default now() );
create table public.cashback_ledger ( id uuid primary key default gen_random_uuid(), user_id uuid, transaction_id uuid, amount_piasters bigint not null, type text check(type in('credit','spend','clawback','expiry')), created_at timestamptz not null default now() ); -- append-only; in-app only; no withdrawal MVP
```

## C.8 `0009_chat_gift_donations.sql` (Phase 3.1 §37–§39 + Phase 8; separate revenue; prepaid; no POF; no withdrawal MVP; idempotent)

```sql
create table public.chat_threads ( id uuid primary key default gen_random_uuid(), a uuid, b uuid, created_at timestamptz not null default now() );
create table public.chat_messages ( id uuid primary key default gen_random_uuid(), thread_id uuid, sender_id uuid, body text, created_at timestamptz not null default now() );
create table public.chat_gifts (   -- Phase 3.1 §37 verified-follower tier 0/<1k free; 1k-1,999->5; 2k-3,999->10; 4k-7,999->15; >=8k->20 EGP; one fee per chat start; viewer->fee->recipient; Aura % retained
  id uuid primary key default gen_random_uuid(), thread_id uuid, viewer_id uuid, recipient_id uuid,
  fee_piasters bigint not null, platform_fee_piasters bigint not null, idempotency_key text unique,
  created_at timestamptz not null default now()
);
create table public.streams ( id uuid primary key default gen_random_uuid(), streamer_id uuid, active boolean not null default false, created_at timestamptz not null default now() );
create table public.donations (   -- Phase 3.1 §38 user-chosen; viewer->donation->streamer; Aura % retained; prepaid; min/cap flag
  id uuid primary key default gen_random_uuid(), stream_id uuid, viewer_id uuid, streamer_id uuid,
  amount_piasters bigint not null, platform_fee_piasters bigint not null, idempotency_key text unique,
  created_at timestamptz not null default now()
);
alter table public.chat_gifts enable row level security; create policy cg_read on public.chat_gifts for select using (viewer_id=auth.uid() or recipient_id=auth.uid()); -- writes server-only
alter table public.donations enable row level security; create policy dn_read on public.donations for select using (viewer_id=auth.uid() or streamer_id=auth.uid());   -- writes server-only
```

## C.9 `0010_subscriptions_ads_ai.sql`

```sql
create table public.subscriptions ( id uuid primary key default gen_random_uuid(), owner_id uuid, plan text, status text, created_at timestamptz not null default now(), updated_at timestamptz not null default now() );
create table public.entitlements ( id uuid primary key default gen_random_uuid(), subscription_id uuid, feature text, limit_value integer, created_at timestamptz not null default now() );
create table public.billing_events ( id uuid primary key default gen_random_uuid(), event_id text unique, payload jsonb, created_at timestamptz not null default now() );
create table public.campaigns ( id uuid primary key default gen_random_uuid(), business_id uuid, budget_piasters bigint not null, spent_piasters bigint not null default 0, status text, created_at timestamptz not null default now() ); -- separate from organic; labeled
create table public.ad_events ( id uuid primary key default gen_random_uuid(), campaign_id uuid, type text, created_at timestamptz not null default now() );
create table public.ai_usage ( id uuid primary key default gen_random_uuid(), business_id uuid, plan text, feature text, model text, usage jsonb, cost_context jsonb, created_at timestamptz not null default now() ); -- metered
create table public.ai_sessions ( id uuid primary key default gen_random_uuid(), business_id uuid, created_at timestamptz not null default now() );
create table public.ai_knowledge ( id uuid primary key default gen_random_uuid(), business_id uuid, content text, embedding vector(1536), created_at timestamptz not null default now() ); -- business-scoped; no cross-business
create index ai_knowledge_hnsw on public.ai_knowledge using hnsw (embedding vector_cosine_ops);
```

## C.10 `0011_notifications_analytics_risk.sql`

```sql
create table public.notifications ( id uuid primary key default gen_random_uuid(), user_id uuid, type text, payload jsonb, read boolean not null default false, created_at timestamptz not null default now() );
create table public.device_tokens ( id uuid primary key default gen_random_uuid(), user_id uuid, token text unique, platform text, created_at timestamptz not null default now() );
create table public.notification_preferences ( user_id uuid primary key references auth.users(id) on delete cascade, prefs jsonb );
create table public.events ( id uuid primary key default gen_random_uuid(), type text not null, actor_id uuid, business_id uuid, props jsonb, created_at timestamptz not null default now() ); -- first-party analytics; NO PII; not financial source
create index events_type on public.events(type, created_at);
create table public.audit_log ( id uuid primary key default gen_random_uuid(), actor_id uuid, action text, target text, meta jsonb, created_at timestamptz not null default now() );
create table public.risk_events ( id uuid primary key default gen_random_uuid(), user_id uuid, type text, meta jsonb, created_at timestamptz not null default now() );
create table public.rate_limits ( key text primary key, count integer not null default 0, window_start timestamptz not null default now() );
```

## C.11 `0012_claims_inventory.sql` (concurrency-safe; Phase 5.1)

```sql
create table public.claims ( id uuid primary key default gen_random_uuid(), activity_id uuid, user_id uuid, created_at timestamptz not null default now(), unique(activity_id, user_id) );
-- claim via SECURITY DEFINER fn with SELECT FOR UPDATE on activities + claim_limit check + atomic; no over-claim under concurrency
```

---

## Appendix D — Generated SQL functions / triggers / views + pg_cron (`?/functions`,`?/triggers`,`?/views`,`?/database design`→generated + tested; keep minimal; prefer app + Edge Functions; RLS retained)

**Functions (SECURITY DEFINER; `SET search_path=public`; `GRANT` explicit; called server-side/Edge Fn; service-role):**
`set_updated_at`, `forbid_mutation`, `post_ledger(...)` (atomic; `SELECT FOR UPDATE`; `pg_advisory_xact_lock`; `idempotency_key`; no dup; no partial; append-only; **no guardrail break**; **integer piasters**), `apply_verified_payment(...)`, `claim_activity(...)` (limit-safe; atomic), `chat_gift_apply(...)` (verified-follower tier + prepaid debit + fee + recipient + Aura% + ledger; idempotent), `donation_apply(...)` (user-chosen + prepaid + donation + streamer + Aura% + ledger; idempotent), `refund_apply(...)` (reverse POF+VAT+cashback+referral+match+subsidy+bonus+chat-gift/donation; compensating; idempotent), `pof_calculate(...)` (C1–C11 + individual 0.70× + **Guardrail A + B + stricter + auto-reduce + no silently-negative**; integer), `cashback_calculate(...)` (CEM tiered + monthly cap + no-withdrawal + no hidden + append-only + idempotent + clawback), `referral_calculate(...)`, `guardrail_check(...)`, `concurrency_claim(...)`, `sweep_24h_active()` (people stories inactive; **24h sole; no 7d TTL**; `PRIVACY_EVENT` `ACTIVE_EXPIRY`), `sweep_presence()`, `recompute_followers()`, `recompute_likes()`, `recompute_active_posts()`, `visible_points(...)` (**active + followed-persistent + live-when-open + no-scrolling + organic/sponsored separation + zoom filter**), `dsr_anonymize(...)`, `account_delete(...)` (removes all map points + PDPL), `audit(...)`. 

**Triggers:** `updated_at`, `audit_log`, `recompute_counts` (follows/likes/active-posts), **append-only on `ledger` + money tables** (`forbid_mutation`), `set_story_active`/24h, `PRIVACY_EVENT`. 

**Views:** `ledger_*` (5 logical + clearing + Chat Gift + Stream Donations + prepaid; no double-count; no multi-attribution), `map_circles` (active-post count → border segments; dots>3; `MAX_BORDER_SEGMENTS~3`; profile/emoji; persistent follow), `visible_points`, `business_analytics`, `people_engagement`, `settlement_summary`. 

**pg_cron:** `sweep_24h_active`, `sweep_presence`, `analytics_aggregate`, `subscription_check`, `campaign_transition`, `reward_housekeeping`, `reconciliation`, `notification`, `settlement`. **Migrations** + **`supabase test db`** tests. **No manual prod schema.** 

**Money invariants (server-enforced; integer; no client write; no hidden revenue; no multi-attribution; no silently-negative; no e-money MVP; no withdrawal; PDPL; no service-role-in-client; `?/database design`,`?/triggers`,`?/RLS`→generated + tested):** Phase 3 + Phase 3.1 + Phase 1 §14 + Phase 7.1 §12. **People presence/follows/likes not POF; chat-gift/donation separate ledger revenue; not POF.**

---

# Appendix F — Edge Functions inventory (`supabase/functions/<name>/index.ts`; TypeScript/Deno; small,stateless,idempotent,authenticated,Zod-validated,observable; no long-running; **service-role server-only; no client; secrets server-only; `?/REST`,`?/functions`,`?/triggers`,`?/auth`,`?/database design`→generated + tested**)

```text
_shared/ (auth, verifyHmac, zod, supabase-admin, error, idempotency, logger)   # Appendix G
auth-callback
payment-intention · paymob-webhook(verify HMAC + idempotent + reconcile + ledger + no dup; Appendix H starter) · order-* · fulfillment-* · redemption-*
reward-calculate · cashback-credit · reward-clawback · settlement-create · refund-apply
referral-attribute · referral-payout · referral-clawback · match-apply
chat-gift · donation                                                          # Phase 3.1 §37/§38; prepaid; ledger; idempotent
subscription-* · entitlement-check · billing-event
campaign-launch · ad-budget-authorize · ad-delivery · sponsored-rank-separate
notification-send · notification-preference
ai-* (AIProvider; approved context; retrieval; metering; safety; no key to client; `?/LLM APIs`→wired; `??` AI agents/n8n optional behind backend)
story-create · story-active-sweep(scheduled) · presence-update · follow · unfollow · like · map-query(PostGIS+presence+24h+zoom+organic/sponsored+ranking; no-scrolling)
privacy-event · dsr-process · account-delete · consent-update
admin-* (guarded; no client)
```

**`n8n` optional** behind backend (not second backend; no secrets in client; `??`). 

---

# Appendix G — `_shared` Edge Function utilities (generated; `?/REST`,`?/auth`,`?/functions`; secure)

```ts
// supabase/functions/_shared/supabase.ts
import { createClient } from "https://esm.sh/@supabase/supabase-js";
export const admin = () => createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!); // server-only
// verify caller JWT; auth.uid(); roles; never trust client; no service-role to client
// supabase/functions/_shared/verifyHmac.ts → constant-time compare; fail-closed; Paymob scheme; tested
// supabase/functions/_shared/idempotency.ts → key store + `INSERT ... ON CONFLICT`; no dup; no partial
// supabase/functions/_shared/error.ts → structured @aura/core error model
// supabase/functions/_shared/logger.ts → INFO/WARN/ERROR; request_id; NO PII/secrets
```

**Skill `?/REST APIs`,`?/auth`,`?/functions`,`?/triggers`,`?/database design`→ generated + documented + tested; no client service-role; no provider key to client.**

---

# Appendix H — `paymob-webhook` illustrative skeleton (not deployable; verify provider-specific HMAC before enabling)

```ts
import { serve } from "https://deno.land/std/http/server.ts";
import { admin } from "../_shared/supabase.ts";
const HMAC = Deno.env.get("PAYMOB_HMAC_SECRET")!;
serve(async (req) => {
  const raw = await req.text();
  if (!(await verifyPaymobHmac(req.headers, raw, HMAC))) return new Response("unauthorized", { status: 401 });
  const payload = JSON.parse(raw);
  const providerReference = String(payload?.id ?? payload?.transaction_id ?? "");
  const orderId = payload?.order_id ?? payload?.obj?.order?.id;
  const status = payload?.success ?? payload?.obj?.success;
  const idempotencyKey = `paymob:${providerReference}:${status}`;
  const { error } = await admin().rpc("apply_verified_payment", {
    p_provider_reference: providerReference, p_order_id: orderId, p_status: status,
    p_payload: payload, p_idempotency_key: idempotencyKey,
  });
  if (error) return new Response("error", { status: 500 }); // provider retries; idempotent
  return new Response("ok", { status: 200 });
});
async function verifyPaymobHmac(_h: Headers, _raw: string, _secret: string): Promise<boolean> { throw new Error("Implement and test Paymob's documented HMAC verification before enabling this endpoint."); }
```

---

# Appendix I — CI/CD (GitHub Actions; complete; `?/Docker`,`?/WSL2` not needed to read; no secrets in repo; no client service-role)

**`.github/workflows/ci.yml`** (PR + push):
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
      - uses: supabase/setup-cli@v1
      - run: supabase db start
      - run: supabase db lint
      - run: supabase db reset
      - run: supabase test db                 # if SQL tests added
      - run: npx playwright test              # console E2E
      # consumer build via EAS (release workflow) + sveltekit build + supabase functions deploy on release
```

**`release-mobile.yml`:** `npx eas build --profile production --platform all` + `npx eas submit --profile production --platform all` + `npx eas update --channel production` (`EAS_TOKEN`, `FCM/APNs` managed; `EXPO_PUBLIC_*` only public; no service-role/Paymob/OpenAI in app env). 

**`deploy-web.yml`:** SvelteKit + `@sveltejs/adapter-cloudflare` → Cloudflare Workers deployment via `wrangler deploy` (`CLOUDFLARE_API_TOKEN`, `CLOUDFLARE_ACCOUNT_ID`; `PUBLIC_*` only public; **no service-role in web env**).

**`deploy-supabase.yml`:** `supabase link`, `supabase db push`, `supabase functions deploy`, `supabase db lint`, migration check; `SUPABASE_SERVICE_ROLE_KEY` + provider secrets in **Supabase secrets + GitHub secrets + Vault**; **not in client.** 

**Secrets:** GitHub Actions secrets + environments; **Supabase secrets + Vault**; **no secrets in repo/logs.** 

---

# 6. Environments & Deployment

* **Local:** WSL2 + Docker + `supabase start` + local Supabase; test Paymob; mocks; no prod creds; `supabase db reset` + seed + gen types. 
* **Staging:** separate Supabase project + reviewed migrations/functions + **EAS staging** + **Cloudflare preview** + provider sandbox + queue/worker test deployment + QA + pilot.
* **Production:** separate managed Supabase project + reviewed migrations/functions + **EAS production + EAS Submit + Cloudflare prod** + real providers + queue/worker deployment + encrypted backups/PITR + monitoring + secrets + PDPL. **Migration-based; no manual prod schema; reviewed; `supabase db lint`; CI green; restore drill passed.**

## 6.1 Production topology

```text
Mobile app ────────────────┐
                            ├─ Supabase Auth / API / bounded Edge Functions
SvelteKit console → Cloudflare ─┘             │
                                              ├─ PostgreSQL + PostGIS + RLS
                                              ├─ private object storage
                                              └─ transactional outbox → queue dispatcher
                                                                            │
                                                                  managed durable queue
                                                                            │
                                                               stateless worker service
                                                                            │
                                                      Paymob / push / media / AI providers
```

* **User data:** managed PostgreSQL is the authoritative store. Keep private/profile, payment references, and financial records access-controlled; minimize location data and apply retention/deletion rules from the product phases.
* **Compute:** Supabase Edge Functions handle short authenticated requests and verified webhooks. A dispatcher publishes committed outbox records to a durable managed queue; workers handle retries, media transforms, notification delivery, and reconciliation. Workers are stateless, separately deployable, idempotent, and horizontally replaceable. Start with one worker image and queue contract; do not introduce a fleet of domain microservices.
* **Realtime:** Supabase Realtime serves bounded state updates. It is not the job queue or high-frequency location transport. Queue depth, job age, retry count, and dead-letter volume are monitored.
* **Storage:** object storage holds media, not PostgreSQL large binaries. Upload through signed URLs; keep originals private; publish approved derivatives through CDN; test purge/takedown and deletion behavior.
* **Network and secrets:** restrict database/worker access to required paths; use managed secrets/KMS; separate staging and production credentials; never ship privileged keys to clients.
* **Resilience:** define recovery-point and recovery-time objectives before launch; enable encrypted backups/PITR where supported; keep independent backup access; run scheduled restore tests and document who can execute recovery.
* **Deployment:** CI builds immutable app/web/worker artifacts; stage migrations first; use backward-compatible expand/migrate/contract changes; deploy workers and web independently; use staged EAS releases and a documented rollback/forward-fix procedure.

## 6.2 VPS decision

A VPS is acceptable for an early stateless worker or non-critical internal service. Do not place the only production database, user-data store, queue, and app runtime on one VPS. Moving the authoritative database to self-managed VPS infrastructure requires a separate approved design for high availability, encrypted backups/PITR, private networking, patching, monitoring, restore drills, and on-call ownership. The default recommendation is managed Supabase for the core data plane; choose worker hosting after regional latency, legal/data-residency, cost, and operational review.

---

# 7. Mobile Builds (Expo EAS) & Web (Cloudflare)

* **`eas.json`** profiles `development|staging|production`; `npx eas build`, `npx eas submit`, `npx eas update`; app store prep; `npx expo-doctor`; `npx expo prebuild`. **iOS + Android.** App icons/splash; privacy; listings; `??` After Effects/Premiere demo. **No native committed (unless customizing).** 
* **SvelteKit + `@sveltejs/adapter-cloudflare`** → **Cloudflare Pages/Workers**; `wrangler`; preview + prod; `PUBLIC_*` only public; no second backend; no client service-role. 

---

# 8. Security & Secrets checklist

No service-role in client; no provider key to client; no model key to client; RLS verified; server authority; webhook verification; idempotency; Zod; signed file upload; rate limits; CSRF/XSS/injection; `.env` gitignore; `.env.example`; secrets in managed stores; no PII/secrets in logs; append-only; audit; PDPL; PP is not cash; Payout Balance withdrawal is Stage-2 gated; no hidden revenue; `SECURITY.md`. `?/auth`,`?/database design`→generated + tested.

---

# 9. PDPL / Data Lifecycle (Phase 3 §27 + §33 + Appendix I + Phase 3.1 #081 + Phase 7.1 §21; `?/database design`,`?/auth`→generated)

* **Consent** stored + revocable; **promotional opt-out**; **notification consent**; **location minimization + manual fallback + live-only-while-open + PRIVACY_EVENT**; **no PII in logs**. 
* **DSR:** access, rectification, erasure, portability, objection; **`dsr-process`**. 
* **Account deletion / anonymization:** `account-delete` removes **all map points + personal data** + PDPL; **financial append-only retained as lawfully required + anonymized; no PII**; `PRIVACY_EVENT`. 
* **Retention** policy; audit; no PII revenue; PDPL 2020; ECA; ETA-visible POF; licensing and partner gates follow Phase 3 v2.
* PP is a virtual item, not cash; Payout Balance is a separate EGP entitlement; withdrawal remains Stage-2 gated under Phase 3 v2.

---

# 10. Operational Runbook (docs/runbook.md; concise; you run + I help)

* **Setup:** WSL2+Docker (App B); `npm ci`; `supabase start`; `supabase db reset`; `gen types`; `.env`; `supabase functions serve`; `npm run dev`. 
* **Migrations:** create and review migration, `db lint`, apply to local/staging, test, commit, then promote to production; never hand-edit production. Financial corrections use the current phase-defined compensating-event rules; schema rollback is not assumed safe.
* **Auth:** Supabase dashboard + `auth-callback`; roles; **no service-role in client.** 
* **Secrets:** `supabase secrets set`, Vault, GitHub secrets, EAS, Cloudflare; `.env.example`. 
* **CI/CD:** workflows App I; staging→prod; EAS; Cloudflare Workers; Supabase migrations/functions; worker image and queue configuration.
* **Deploy staging/prod; rollback** (previous EAS channel; Cloudflare deployment rollback; worker image rollback; database forward-fix or reviewed recovery plan—never blindly push an old schema).
* **Backups/DR:** Confirm the selected production plan's backup/PITR guarantees; configure encrypted backups and independent recovery access; execute and record restore drills against the defined RPO/RTO. Append-only financial records are retained only as required by the authoritative retention policy.
* **Monitoring:** Sentry + Supabase + logs + correlation + runbook on incident; **no PII.** 
* **Payment incident:** unknown→unresolved until verified; reconcile; **no dup; no partial; compensating; `?/database design`,`?/triggers`,`?/REST`,`?/auth`→generated + tested.** 
* **PDPL DSR.** 
* **`SECURITY.md`, ADRs, Reasons & Decisions sync.** 

---

# 11. Onboarding checklist (you build; production-grade; `?`-weak compensated)

```text
[ ] separate `aura` git repo; structure §2; Node22; pnpm/npm workspaces; strict TS; ESLint/Prettier; .gitignore; .env.example; SECURITY.md; ADR
[ ] scaffold apps/consumer (Expo) + apps/business (SvelteKit+Cloudflare) + packages/@aura/core + packages/supabase + design-tokens + config
[ ] supabase init/start; translate Phase 5.1 v2 into reviewed migrations (Appendix C is historical only); seed; gen types; db lint; RLS tests; **`?/database design`,`?/RLS`,`?/triggers`,`?/views`,`?/functions`,`?/PostgreSQL`→generated + tested**
[ ] Supabase Auth + roles + `auth-callback` + secure-store + SSR + guards; no client service-role; `?/auth`→wired
[ ] Edge Functions `_shared` + inventory; `paymob-webhook`; `apply_verified_payment`; `supabase functions serve/deploy`; `?/REST`,`?/functions`,`?/auth`,`?/triggers`,`?/database design`→generated + tested
[ ] pg_cron 24h sweep + presence + recon; pgvector HNSW; PostGIS GiST
[ ] Paymob sandbox server-only; HMAC; idempotent; `?/REST`,`?/auth`→wired; no client secret
[ ] CI workflows App I; secrets; staging→prod; EAS; Cloudflare; Supabase migrations/functions; durable queue + worker deployment; restore drill; `?/Docker`,`?/WSL2`→commands + managed alternative
[ ] PDPL; append-only; no withdrawal MVP; no hidden revenue; no multi-attribution; integer piasters; UTC; UUID; RLS; no PII in logs
[ ] Phase-8 + Phase-3.1 consistent; `??` SvelteKit/RN+Expo/TS/Supabase/PostgreSQL/Figma/AI-agents/n8n/image-gen/STT-TTS/Premiere/After-Effects used
[ ] testing; security; perf; observability; backups; runbook; pilot; app store; portfolio/demo
```

---

# 12. Phase 7.3 Boundary & Locked Outcome

Phase 7.3 locks the repository structure, production topology, environments, and operational controls. It does **not** make the legacy SQL appendices a deployable schema; Phase 7.4.1 reconciles the consumer migration baseline against Phase 3 v2, Phase 5.1 v2, and Phase 7.1, and full financial/domain migrations follow Phase 5.1 v2. Pin tool and dependency versions when the application repository is scaffolded; keep actual secret values in managed secret stores.

> **Separate `aura` monorepo (RN+Expo+TS consumer + SvelteKit console + stateless worker + shared TypeScript packages + reviewed Phase-5.1-v2 migrations/RLS/functions/tests); managed Supabase Dev/Staging/Prod; Cloudflare Workers/CDN/WAF; transactional outbox + durable queue; private object storage + approved CDN derivatives; GitHub Actions + EAS + observability + backup/restore runbooks; PDPL; no service-role in client; production readiness demonstrated by performance tests, recovery drills, and security checks.**

Use Phase 7.2 for the ordered implementation phases and exit criteria; use Phase 7.4.1 for the reconciled schema migration baseline before Phase 7.5. Before production, select the managed queue/worker provider and deployment region through an ADR, verify latency and legal/data-residency requirements, and demonstrate backup restoration against defined recovery objectives.

---

**End of Phase 7.3 — Repository & Infrastructure Setup — Detailed Specifications**
