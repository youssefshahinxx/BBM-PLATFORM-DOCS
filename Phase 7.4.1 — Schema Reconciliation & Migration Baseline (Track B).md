# Phase 7.4.1 — Schema Reconciliation & Migration Baseline (Track B)

**Status:** Step-by-step implementation guide — prerequisite to Phase 7.5
**Date:** December 22, 2026
**Audience:** Aura application builder
**Continues from:** Phase 7.4 Track B (§45), after local Supabase, the local migration, generated types, and both app shells work
**Prerequisite for:** Phase 7.5 — Consumer App — Build Slices (Track B)
**Application repository:** `aura` (this guide belongs in the separate documentation repository)
**Authoritative sources:** Phase 3 v2, Phase 5.1 v2, Phase 7.1; Phase 8 §§8.2–8.6 for the people layer

> **Purpose:** Phase 7.4 includes legacy schema examples that are explicitly marked historical and non-deployable. Do not apply or extend them as the feature schema. This phase reconciles the migrations against Phase 3 v2, Phase 5.1 v2, and Phase 7.1 before any Phase 7.5 feature query is written. It produces a reviewed migration baseline, proves authorization and database-time behavior with tests, and generates current Supabase types.

## 1. Goal and boundaries

Establish the reviewed local database baseline required by Phase 7.5 Checkpoint 0. The application remains in the separate `aura` repository; do not scaffold or edit SQL in this documentation workspace. The reference SQL in §6 is written for copying into that repository's `supabase/migrations/` and `supabase/tests/`.

This phase:

1. Inventories every existing file in `supabase/migrations/`, its policies, functions, grants, and generated types.
2. Treats the Phase 7.4 12-table starter as historical scaffolding, not as the authoritative feature schema.
3. Reconciles the identity/profile, business/ownership, discovery, people, privacy, and access-control foundation against Phase 3 v2, Phase 5.1 v2, and Phase 7.1.
4. Creates reviewed forward migrations and adds SQL authorization tests.
5. Rebuilds the local database from an empty state and regenerates Supabase types.

This phase does **not**:

- add consumer screens, feature hooks, or map/people UI (those belong to Phase 7.5);
- create the full commerce, payment, order, subscription, advertising, AI, or six-ledger PP/Payout financial schema (that belongs to Phase 7.2 Phase 5 and later work under Phase 3 v2/Phase 5.1 v2);
- add Decision #214 expansion schema (games, group events, supervised Date, C2C listings, jobs/tasks, entitlement counters) — deferred to later forward migrations after the Phase 3 §16.7 / Phase 5.1 §14A rule batches; this baseline neither creates nor pre-approves those tables, and no expansion feature may charge access fees through this foundation;
- enable Purchased PP, virtual card POS, Payout Balance withdrawal, or any other Stage-2 gate;
- create referral roles, referral tables, referral rewards, or a Referral Ledger;
- rewrite a migration already applied to a shared database;
- add background location, an infinite feed, or client-side authorization fallbacks.

## 2. Sources of truth and precedence

Use the documents in this order when reconciling a migration decision:

| Order | Source | Use in this phase |
|---|---|---|
| 1 | **Phase 3 v2** — Business Model, Economics & Monetization | Authoritative product and economic model: PP classes and Virtual Items Policy, Promo Window, Payout Balance, delivery split/exclusions, individual seller exclusion, people map presence and privacy rules. |
| 2 | **Phase 5.1 v2** — Technical Product Rules | Authoritative technical behavior and invariants: server authority, deterministic results, atomic changes, idempotency, immutability, server time, auditability, fail-closed stage gates, `IDT`, `ACTT`, `COMT`, `RWDT`, `CWRT`, `PPT`, `ENGT`, `DSCT`, and test requirements. |
| 3 | **Phase 7.1** — Technical Architecture | Database conventions, identity/authorization architecture, RLS patterns, map/PostGIS architecture (§§7–8 and §15), and transaction boundaries. |
| 4 | **Phase 8 §§8.2–8.6** | People-layer behavior: 24-hour-active stories, follow-persistence, live location while the app is open, circles, medium view, and zoom filtering. |
| 5 | **Phase 7.2 / 7.3 / 7.4 / 7.5** | Roadmap, repository/infrastructure specification, setup workflow, and consumer slices. These explain how to build; they do not override Phase 3 v2 or Phase 5.1 v2. |
| 6 | **Phase 7.4 §17 / §39 starter** | Historical setup example only. Never use it as the feature-schema authority or as proof that an authorization rule is correct. |

If a source is silent on an implementation detail, make a small reviewed decision, record it in an ADR, and keep it consistent with the higher-precedence rules. Never resolve a conflict by restoring a retired referral, wallet, prepaid, old-fee, 20K-cap, Active Merchant Month, or MVP-withdrawal rule.

## 3. Non-negotiable reconciliation rules

- **Server and database authority.** Clients are presentation layers. They cannot decide identity roles, business ownership, verification, visibility, story expiry, presence freshness, or financial outcomes.
- **RLS plus explicit grants.** Enable RLS on every client-accessible table, revoke unneeded `anon`/`authenticated` privileges, and grant only the operations each role needs. RLS being enabled is not sufficient by itself.
- **Server time is authoritative.** Story activation/expiry, presence freshness, consent records, and privacy events use database/server time. Client timestamps never extend or reset them.
- **Profiles are auth-linked and server-controlled.** Profile creation resolves from `auth.users`; the default role is `consumer`; role, verification, account status, and ownership fields cannot be changed by a client profile update. No `referrer` role exists.
- **Business ownership is explicit.** `businesses.owner_id` identifies the owner; `business_members` governs additional staff. Owning or working for a business does not promote a user's global profile role to `business`, `staff`, or `admin`. Do not invent an `owner` membership role unless a reviewed schema decision adds and governs it.
- **Discovery is server-filtered and bounded.** Use PostGIS `geography(Point, 4326)` with a GiST index, server-side eligibility/visibility filters, and a bounded viewport query/RPC. Never fetch all businesses and filter on the device.
- **People presence is privacy-bounded.** A story is active for a server-defined 24-hour interval. A person appears through active stories or follow-persistence; live location updates only while the app is open and visible; age/consent/PDPL rules are enforced server-side; private media stays private.
- **Social interactions are non-financial.** Follows, likes, story views, and presence events must not create PP, ledger entries, cashback, Payout Balance, or financial reward events.
- **Retired objects stay out.** No referrer role, `prepaid_accounts`, legacy wallet balances, referral tables/functions/ledger, 20K user cap, old 5% social/2% withdrawal fees, Active Merchant Month, or MVP withdrawal/Purchased PP/POS.
- **Do not build Stage-2 or full financial schema early.** Keep the consumer foundation limited to what the approved slices need; record deferred financial/commercial objects for Phase 7.2 Phase 5. Fail-closed gates remain untouched.

## 4. What must be reconciled from the Phase 7.4 starter

The Phase 7.4 12-table SQL is a setup/historical example, not a deployable schema. At minimum, review and correct these items:

| Legacy item | Why it is not the feature schema | Required reconciliation outcome |
|---|---|---|
| `profiles.role` check and update policy | Includes retired `referrer`; the self-update policy lets a client change `role` and `verified`. | Remove `referrer`; use the authoritative role set; default new users to `consumer`; protect role, verification, status, and timestamps from client writes. |
| `profiles` public select policy | `using (true)` exposes profile rows beyond what a caller needs. | Allow a user to read/update only their safe own fields; expose other-person display data only through an approved public projection or server query. Never expose private or privileged fields. |
| `handle_new_user()` trigger | Signup metadata must not influence privileged profile fields. | Create exactly one profile per auth user with server defaults; use `display_name` from metadata only as non-authoritative display data; pin `search_path`, qualify objects, and restrict execution. |
| `businesses` select/update policies | Public read exposes hidden/unpublished rows; an owner update can set `verified`, `status`, or `visible`; category/type/location rules are loose. | Expose only eligible discovery fields through bounded RPCs; make `owner_id`, verification, status, and visibility server-controlled; constrain category to `C1`–`C11` and type to `PHYSICAL`/`VIRTUAL` with virtual businesses unlocated; create businesses only through `create_business_for_current_user(... p_request_id ...)` with server-set owner and retry deduplication. |
| `business_members` policies | Needs positive owner/member access, an allowed role set, and negative cross-business tests. | Keep ownership in `businesses.owner_id`; map legacy membership `admin` to `manager` and allow only `manager`/`staff` memberships (no `owner` membership role); prevent self-escalation, cross-business membership, and global role promotion; test all paths. |
| `people_stories` table and policies | Public active reads; owner can set `active`, timestamps, `expires_at`, or location; expiry is not database-authoritative; no private media policy. | Drop the client-controlled `active` column; derive active state from server-set `expires_at`; create stories/record expiry through `create_story`/`expire_stories`; prevent direct client writes; expose bounded active-story RPCs; keep media in the private `story-media` bucket with path-scoped policies. |
| `person_presence` table and policies | Client controls `app_open`, `visible`, `last_seen`, and location; public visible reads; no consent/privacy event path. | Rebuild ephemeral presence with server timestamps; write only through `update_my_presence`; require current `LIVE_LOCATION` consent for live or persisted visible presence; keep own-row reads only; exclude stale presence in discovery; append privacy events on visibility change. |
| `follows` policies | Relationship is mostly aligned, but grants and negative tests are incomplete. | Unique follower/followed pair; no self-follow; own insert/delete; visibility to the two people as approved; idempotent retry via the unique pair; no financial effect. Do not overload person follows with merchant-follow semantics without a reviewed decision. |
| `likes` policies | Public `using (true)` read; no gating to active/eligible stories; raw rows are exposed. | Unique `(story_id, user_id)`; own insert/delete and own raw-row read only; gate likes to active stories of active profiles; expose aggregate counts through `story_like_counts`/`get_story_like_count`; no financial effect. |
| `story_views` policies | Own-only insert/read without active-story gating; broad table grants let a client supply timestamps. | Keep `(story_id, user_id)` unique; allow viewer/story-owner reads and own inserts only for active stories; grant insert only on `(story_id, user_id)` so timestamps stay server-controlled; no financial effect. |
| `privacy_event` | Only two legacy types; server-write and append-only rules are not proven. | Server-write only; own-user read; append-only (no client update/delete); allow `VISIBILITY_CHANGE`, `ACTIVE_EXPIRY`, `POST_ACTIVATED`, `POST_EXPIRED`, and `CONSENT_DECISION`; write events through server functions. |
| `catalog_items` / `activities` | Loose types, visibility, and lifecycle constraints; not reconciled for the first consumer slices. | Do not build Phase 7.5 features on them. Drop all legacy client policies and revoke `anon`/`authenticated` privileges (`service_role` only until hardened to `ACTT`/lifecycle rules in a later reviewed migration); never let a client set publication/verification state directly. |
| Grants and functions | RLS was enabled, but explicit `anon`/`authenticated` grants and function privileges were not demonstrated. | Revoke unintended privileges; grant least privilege; keep `service_role` server-only; restrict `SECURITY DEFINER` functions and pin `search_path`; add tests. |
| Missing SQL tests | No repeatable proof of cross-user, cross-business, or database-time behavior. | Add the positive, negative, boundary, retry/idempotency, and permission tests described in §6.7 before wiring feature queries. |

## 5. Migration strategy and ordering

Do not paste the Phase 7.4 starter into a new feature migration or extend its weak policies. Reconcile it explicitly.

- If the legacy `*_init.sql` starter is already applied to a shared or cloud database, **do not edit or delete it**. Add forward reconciliation migrations.
- If the repository is brand-new and the legacy file has never been applied or pushed, either keep it as history and add forward migrations (recommended) or remove it and create a reviewed baseline. Record the choice in an ADR.
- Keep the reconciliation changes in separate, reviewable migrations. Do not create the people/map tables inside the auth/business foundation migration.

Recommended forward migration order:

1. **`consumer_auth_business_foundation`** — profiles/auth trigger, profile protection, businesses and ownership, business members, consent/privacy-event foundation, grants/RLS, authorization tests.
2. **`consumer_discovery_foundation`** — business discovery fields, PostGIS location index, bounded viewport query/RPC, public-safe discovery projection, visibility/RLS tests.
3. **`consumer_people_foundation`** — stories, presence, follows, likes, optional story views, private media bucket/policies, database-time active/expiry queries/RPC, privacy events, RLS/grants/tests.

**Decision #214 expansion deferral (January 2, 2027):** Random discovery is a presentation of the bounded viewport/people RPCs above and needs no new schema. Games (regular/sponsored), group events, supervised Date, C2C listings, jobs/tasks (EGP escrow), and entitlement counters/subscription state are **explicitly out of this baseline**: they enter only as later forward migrations once a reviewed migration plan exists for them under Phase 5.1 §14A (session-scoped game location must never reuse or pollute `person_presence`; Date location sharing is event-window-scoped and separate). Do not pre-create empty expansion tables "for later" in these three migrations.

Create each migration with:

```powershell
supabase migration new consumer_auth_business_foundation
supabase migration new consumer_discovery_foundation
supabase migration new consumer_people_foundation
```

For each migration: implement only its scope, rebuild the local database, regenerate types, run the relevant SQL tests, review the diff, and commit before starting the next migration.

## 6. Step-by-step work

### 6.1 Inspect the existing migration baseline

Before writing SQL, run from the `aura` root:

```powershell
git status --short
Get-ChildItem supabase/migrations
```

Read `supabase/config.toml` (or `config.jsonc`), every migration file, `packages/supabase/src/types.ts`, and any existing SQL tests. Record which migration created each table, function, index, and policy; mark anything originating from the Phase 7.4 starter as legacy.

With the local database running, inspect the catalog (for example in local Studio SQL Editor):

```sql
select tablename, rowsecurity
from pg_tables
where schemaname = 'public'
order by tablename;

select tablename, policyname, roles, cmd, qual, with_check
from pg_policies
where schemaname = 'public'
order by tablename, policyname;
```

Also inspect table grants and function privileges. Do not run `supabase db reset` until you have identified any local data you need to keep; it deletes local database contents.

### 6.2 Record the reconciliation decision

In the `aura` repository, create an ADR (for example `docs/adr/0003-schema-reconciliation.md`) or equivalent reviewed note that records:

- the existing legacy migration and whether it was applied only locally or to a shared database;
- the authoritative Phase 3 v2 / Phase 5.1 v2 / Phase 7.1 sections for each retained object;
- which legacy objects are corrected forward, retired, or explicitly deferred;
- the forward migration split and the RLS/test plan;
- confirmation that the Phase 7.4 starter is not the feature schema and that financial/commercial schema is deferred to Phase 7.2 Phase 5.

Do not paste a full schema into the ADR. Keep it as a decision record.

### 6.3 Migration 1 — auth, profiles, and business ownership

Reconcile the identity and business foundation:

- Create one auth-linked profile per user with a server-controlled `consumer` default and an explicit `status` using the `IDT-009` states. Keep `display_name`, `avatar_url`, and `locale` as the only user-editable fields. Normalize legacy `referrer` profiles to `consumer`; never let a user change their own `role`, `verified`, account status, ownership, or another user's profile.
- Remove `referrer` from every role check and function. Do not add a replacement referral role. Age/KYC state is not a client-editable profile claim; when compliance storage is implemented, it belongs in the server-side compliance boundary (`IDT-013`).
- Harden the auth trigger and any profile function: qualify objects, pin `search_path`, set explicit grants, and make profile creation idempotent. Do not derive privileged values from `raw_user_meta_data`.
- Reconcile `businesses` with authoritative fields and constraints for this slice: canonical `owner_id`, controlled category (`C1`–`C11`) and `business_type` (`PHYSICAL`/`VIRTUAL`, with virtual businesses unlocated), `status` using the `IDT-009` merchant states, and optional valid location. Keep `owner_id`, `verified`, `status`, and `visible` server-controlled; a newly created business defaults to unverified, `ACTIVE`, and visible.
- Keep `businesses.owner_id` as the ownership relationship and `business_members` for additional staff. Do not promote the user's global profile role and do not invent an owner membership role. Map legacy membership `admin` to `manager`, allow only `manager`/`staff`, and record the terminology decision in the ADR.
- Provide the reviewed `create_business_for_current_user` operation that sets `owner_id = auth.uid()`, validates inputs, requires a client `p_request_id` for retry deduplication, creates the business atomically, returns the created row, and does not accept a client-supplied owner ID. Make retries idempotent through the unique `(owner_id, creation_request_id)` key. Pin `search_path`, grant execute only to `authenticated` (and `service_role` for server use), and use `SECURITY DEFINER` only if required by the reviewed RLS design.
- Reconcile `consent` and `privacy_event` foundations needed by the approved model. `privacy_event` remains server-write only and append-only; `record_consent_decision(p_type, p_granted)` records the consent row and a `CONSENT_DECISION` privacy event atomically.
- Neutralize legacy `catalog_items` and `activities` by dropping their client policies and revoking `anon`/`authenticated` access until a later reviewed migration hardens them; keep them `service_role`-only and out of Phase 7.5 queries.

Execute the migration locally, regenerate types, add the authorization tests from §6.7, run them, and commit this checkpoint before continuing.

Reference forward migration SQL (`supabase/migrations/<timestamp>_consumer_auth_business_foundation.sql`). It assumes the legacy 12-table starter migration is already in the migration history and converts it forward; do not paste it into the starter file. It normalizes legacy `referrer` to `consumer`, protects `role`/`verified`/`status` and business `owner_id`/`verified`/`status`/`visible`, requires `p_request_id` for retry deduplication, maps legacy membership `admin` to `IDT-008` `manager`, leaves `owner` in `businesses.owner_id` only, and revokes legacy client access to `catalog_items`/`activities`.

```sql
-- =========================================================
-- Forward reconciliation 1 of 3
-- consumer_auth_business_foundation
-- Assumes the legacy Phase 7.4 12-table starter migration exists.
-- =========================================================

-- ---------------------------------------------------------
-- Shared helpers (harden legacy function)
-- ---------------------------------------------------------

create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at = pg_catalog.now();
  return new;
end;
$$;

-- ---------------------------------------------------------
-- Profiles: authoritative role/status, protected columns
-- ---------------------------------------------------------

update public.profiles
set role = 'consumer'
where role = 'referrer';

do $$
begin
  if exists (
    select 1
    from public.profiles
    where display_name is not null and char_length(display_name) > 80
  ) then
    raise exception 'profiles.display_name exceeds 80 characters; reconcile before applying';
  end if;
end;
$$;

alter table public.profiles
  drop constraint if exists profiles_role_check;

alter table public.profiles
  add constraint profiles_role_check
  check (role in ('consumer', 'business', 'staff', 'admin'));

alter table public.profiles
  add column status text not null default 'ACTIVE'
  check (status in ('PENDING', 'ACTIVE', 'SUSPENDED', 'FROZEN', 'DELETION_GRACE', 'DEACTIVATED', 'TERMINATED'));

alter table public.profiles
  add constraint profiles_display_name_length_check
  check (display_name is null or char_length(display_name) <= 80);

-- Trigger function: server defaults only; signup metadata is display data only.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_display_name text;
begin
  v_display_name := nullif(btrim(coalesce(new.raw_user_meta_data ->> 'display_name', '')), '');
  if v_display_name is null then
    v_display_name := nullif(split_part(coalesce(new.email, ''), '@', 1), '');
  end if;

  insert into public.profiles (id, display_name)
  values (new.id, left(v_display_name, 80))
  on conflict (id) do nothing;

  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- Backfill any auth users that predate the trigger reconciliation.
insert into public.profiles (id, display_name)
select
  u.id,
  left(
    coalesce(
      nullif(btrim(coalesce(u.raw_user_meta_data ->> 'display_name', '')), ''),
      nullif(split_part(coalesce(u.email, ''), '@', 1), '')
    ),
    80
  )
from auth.users u
on conflict (id) do nothing;

drop policy if exists "profiles are readable by everyone" on public.profiles;
drop policy if exists "users can insert their own profile" on public.profiles;
drop policy if exists "users can update their own profile" on public.profiles;

alter table public.profiles enable row level security;

create policy "profiles_select_own"
  on public.profiles for select
  to authenticated
  using ((select auth.uid()) = id);

create policy "profiles_update_own"
  on public.profiles for update
  to authenticated
  using ((select auth.uid()) = id)
  with check ((select auth.uid()) = id);

-- Column privileges are the protection for role, verified, status, and timestamps.
revoke all on table public.profiles from public, anon, authenticated;
grant select on table public.profiles to authenticated;
grant update (display_name, avatar_url, locale) on table public.profiles to authenticated;
grant all on table public.profiles to service_role;

revoke all on function public.set_updated_at() from public, anon, authenticated;
grant execute on function public.set_updated_at() to service_role;

revoke all on function public.handle_new_user() from public, anon, authenticated;
grant execute on function public.handle_new_user() to service_role;

-- ---------------------------------------------------------
-- Consent and privacy events (append-only, server-write)
-- ---------------------------------------------------------

do $$
begin
  if exists (
    select 1
    from public.consent
    where char_length(btrim(type)) not between 1 and 64
  ) then
    raise exception 'consent.type has blank or oversized values; reconcile before applying';
  end if;
end;
$$;

alter table public.consent
  add constraint consent_type_check
  check (char_length(btrim(type)) between 1 and 64);

alter table public.privacy_event
  drop constraint if exists privacy_event_type_check;

alter table public.privacy_event
  add constraint privacy_event_type_check
  check (type in ('VISIBILITY_CHANGE', 'ACTIVE_EXPIRY', 'POST_ACTIVATED', 'POST_EXPIRED', 'CONSENT_DECISION'));

drop policy if exists "users can read their own consent" on public.consent;
drop policy if exists "users can record their own consent" on public.consent;
drop policy if exists "users can read their own privacy events" on public.privacy_event;

alter table public.consent enable row level security;
alter table public.privacy_event enable row level security;

create policy "consent_select_own"
  on public.consent for select
  to authenticated
  using ((select auth.uid()) = user_id);

create policy "privacy_event_select_own"
  on public.privacy_event for select
  to authenticated
  using ((select auth.uid()) = account_id);

revoke all on table public.consent from public, anon, authenticated;
grant select on table public.consent to authenticated;
grant all on table public.consent to service_role;

revoke all on table public.privacy_event from public, anon, authenticated;
grant select on table public.privacy_event to authenticated;
grant all on table public.privacy_event to service_role;

create or replace function public.record_consent_decision(
  p_type text,
  p_granted boolean
)
returns public.consent
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_uid uuid := auth.uid();
  v_type text;
  v_row public.consent;
begin
  if v_uid is null then
    raise exception 'authentication required' using errcode = '28000';
  end if;

  v_type := btrim(coalesce(p_type, ''));
  if char_length(v_type) < 1 or char_length(v_type) > 64 then
    raise exception 'invalid consent type' using errcode = '22023';
  end if;

  if p_granted is null then
    raise exception 'consent decision required' using errcode = '22023';
  end if;

  insert into public.consent (user_id, type, granted, created_at)
  values (v_uid, v_type, p_granted, pg_catalog.clock_timestamp())
  returning * into v_row;

  insert into public.privacy_event (account_id, type, consent_action, occurred_at)
  values (
    v_uid,
    'CONSENT_DECISION',
    case when p_granted then 'OPT_IN' else 'OPT_OUT' end,
    pg_catalog.clock_timestamp()
  );

  return v_row;
end;
$$;

revoke all on function public.record_consent_decision(text, boolean) from public, anon;
grant execute on function public.record_consent_decision(text, boolean) to authenticated;
grant execute on function public.record_consent_decision(text, boolean) to service_role;

-- ---------------------------------------------------------
-- Shared account/business authorization helpers
-- ---------------------------------------------------------

create or replace function public.assert_active_account()
returns uuid
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_uid uuid := auth.uid();
  v_status text;
begin
  if v_uid is null then
    raise exception 'authentication required' using errcode = '28000';
  end if;

  select p.status into v_status
  from public.profiles p
  where p.id = v_uid;

  if v_status is distinct from 'ACTIVE' then
    raise exception 'account is not active' using errcode = '42501';
  end if;

  return v_uid;
end;
$$;

revoke all on function public.assert_active_account() from public, anon, authenticated;
grant execute on function public.assert_active_account() to service_role;

create or replace function public.is_business_member(p_business_id uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.business_members m
    where m.business_id = p_business_id
      and m.user_id = auth.uid()
  );
$$;

revoke all on function public.is_business_member(uuid) from public, anon;
grant execute on function public.is_business_member(uuid) to authenticated;
grant execute on function public.is_business_member(uuid) to service_role;

create or replace function public.is_business_owner(p_business_id uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.businesses b
    where b.id = p_business_id
      and b.owner_id = auth.uid()
  );
$$;

revoke all on function public.is_business_owner(uuid) from public, anon;
grant execute on function public.is_business_owner(uuid) to authenticated;
grant execute on function public.is_business_owner(uuid) to service_role;

-- ---------------------------------------------------------
-- Businesses and business members
-- ---------------------------------------------------------

-- Fail fast if legacy rows cannot satisfy authoritative constraints.
do $$
begin
  if exists (
    select 1
    from public.businesses
    where category not in ('C1','C2','C3','C4','C5','C6','C7','C8','C9','C10','C11')
  ) then
    raise exception 'businesses.category contains values outside C1-C11; reconcile before applying';
  end if;

  if exists (
    select 1
    from public.businesses
    where btrim(name) = '' or char_length(btrim(name)) > 120
  ) then
    raise exception 'businesses.name has blank or oversized values; reconcile before applying';
  end if;

  if exists (
    select 1
    from public.businesses
    where (hours is not null and jsonb_typeof(hours) <> 'object')
       or (contact is not null and jsonb_typeof(contact) <> 'object')
  ) then
    raise exception 'businesses.hours/contact must be JSON objects; reconcile before applying';
  end if;
end;
$$;

alter table public.businesses
  add column business_type text not null default 'PHYSICAL',
  add column status text not null default 'ACTIVE',
  add column creation_request_id uuid;

alter table public.businesses
  add constraint businesses_category_check
  check (category in ('C1','C2','C3','C4','C5','C6','C7','C8','C9','C10','C11'));

alter table public.businesses
  add constraint businesses_type_check
  check (business_type in ('PHYSICAL', 'VIRTUAL'));

alter table public.businesses
  add constraint businesses_status_check
  check (status in ('PENDING', 'ACTIVE', 'SUSPENDED', 'DEACTIVATED'));

alter table public.businesses
  add constraint businesses_name_check
  check (char_length(btrim(name)) between 1 and 120);

alter table public.businesses
  add constraint businesses_hours_contact_check
  check (
    (hours is null or jsonb_typeof(hours) = 'object')
    and (contact is null or jsonb_typeof(contact) = 'object')
  );

alter table public.businesses
  add constraint businesses_virtual_location_check
  check (business_type = 'PHYSICAL' or location is null);

alter table public.businesses
  add constraint businesses_owner_request_key
  unique (owner_id, creation_request_id);

drop policy if exists "businesses are readable by everyone" on public.businesses;
drop policy if exists "owners can insert businesses" on public.businesses;
drop policy if exists "owners can update their businesses" on public.businesses;
drop policy if exists "owners can delete their businesses" on public.businesses;

alter table public.businesses enable row level security;

create policy "businesses_select_owner_or_member"
  on public.businesses for select
  to authenticated
  using (
    owner_id = (select auth.uid())
    or public.is_business_member(id)
  );

create policy "businesses_update_owner"
  on public.businesses for update
  to authenticated
  using (owner_id = (select auth.uid()))
  with check (owner_id = (select auth.uid()));

create policy "businesses_delete_owner"
  on public.businesses for delete
  to authenticated
  using (owner_id = (select auth.uid()));

revoke all on table public.businesses from public, anon, authenticated;
grant select on table public.businesses to authenticated;
grant update (name, category, business_type, is_individual, location, hours, contact)
  on table public.businesses to authenticated;
grant delete on table public.businesses to authenticated;
grant all on table public.businesses to service_role;

-- Legacy 'admin' membership maps to IDT-008 'manager'. No 'owner' membership role:
-- ownership stays in businesses.owner_id.
update public.business_members
set role = 'manager'
where role = 'admin';

alter table public.business_members
  drop constraint if exists business_members_role_check;

alter table public.business_members
  add constraint business_members_role_check
  check (role in ('manager', 'staff'));

drop policy if exists "members can read their own memberships" on public.business_members;
drop policy if exists "owners can manage members" on public.business_members;

alter table public.business_members enable row level security;

create policy "business_members_select_self_or_owner"
  on public.business_members for select
  to authenticated
  using (
    user_id = (select auth.uid())
    or public.is_business_owner(business_id)
  );

create policy "business_members_insert_owner"
  on public.business_members for insert
  to authenticated
  with check (public.is_business_owner(business_id));

create policy "business_members_update_owner"
  on public.business_members for update
  to authenticated
  using (public.is_business_owner(business_id))
  with check (public.is_business_owner(business_id));

create policy "business_members_delete_owner"
  on public.business_members for delete
  to authenticated
  using (public.is_business_owner(business_id));

revoke all on table public.business_members from public, anon, authenticated;
grant select on table public.business_members to authenticated;
grant insert (business_id, user_id, role) on table public.business_members to authenticated;
grant update (role) on table public.business_members to authenticated;
grant delete on table public.business_members to authenticated;
grant all on table public.business_members to service_role;

-- ---------------------------------------------------------
-- Hardened business creation (server-set owner, idempotent)
-- ---------------------------------------------------------

create or replace function public.create_business_for_current_user(
  p_name text,
  p_category text,
  p_business_type text default 'PHYSICAL',
  p_is_individual boolean default false,
  p_latitude double precision default null,
  p_longitude double precision default null,
  p_hours jsonb default null,
  p_contact jsonb default null,
  p_request_id uuid default null
)
returns public.businesses
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_uid uuid;
  v_name text;
  v_location extensions.geography(Point, 4326);
  v_row public.businesses;
begin
  v_uid := public.assert_active_account();

  if p_request_id is null then
    raise exception 'request id is required' using errcode = '22023';
  end if;

  v_name := btrim(coalesce(p_name, ''));
  if char_length(v_name) < 1 or char_length(v_name) > 120 then
    raise exception 'invalid business name' using errcode = '22023';
  end if;

  if p_category is null
     or p_category not in ('C1','C2','C3','C4','C5','C6','C7','C8','C9','C10','C11') then
    raise exception 'invalid business category' using errcode = '22023';
  end if;

  if p_business_type is null
     or p_business_type not in ('PHYSICAL', 'VIRTUAL') then
    raise exception 'invalid business type' using errcode = '22023';
  end if;

  if p_hours is not null and jsonb_typeof(p_hours) <> 'object' then
    raise exception 'hours must be a JSON object' using errcode = '22023';
  end if;

  if p_contact is not null and jsonb_typeof(p_contact) <> 'object' then
    raise exception 'contact must be a JSON object' using errcode = '22023';
  end if;

  if (p_latitude is null) <> (p_longitude is null) then
    raise exception 'latitude and longitude must be provided together' using errcode = '22023';
  end if;

  if p_latitude is not null and (
    p_latitude < -90 or p_latitude > 90
    or p_longitude < -180 or p_longitude > 180
  ) then
    raise exception 'invalid coordinates' using errcode = '22023';
  end if;

  if p_business_type = 'VIRTUAL' and p_latitude is not null then
    raise exception 'virtual businesses cannot have map coordinates' using errcode = '22023';
  end if;

  if p_latitude is not null then
    v_location := extensions.st_setsrid(
      extensions.st_makepoint(p_longitude, p_latitude),
      4326
    )::extensions.geography;
  end if;

  insert into public.businesses (
    owner_id,
    name,
    category,
    business_type,
    is_individual,
    location,
    visible,
    verified,
    status,
    hours,
    contact,
    creation_request_id
  )
  values (
    v_uid,
    v_name,
    p_category,
    p_business_type,
    coalesce(p_is_individual, false),
    v_location,
    true,
    false,
    'ACTIVE',
    p_hours,
    p_contact,
    p_request_id
  )
  on conflict (owner_id, creation_request_id) do nothing
  returning * into v_row;

  if v_row.id is null then
    select *
    into v_row
    from public.businesses b
    where b.owner_id = v_uid
      and b.creation_request_id = p_request_id;
  end if;

  if v_row.id is null then
    raise exception 'business creation failed' using errcode = 'P0001';
  end if;

  return v_row;
end;
$$;

revoke all on function public.create_business_for_current_user(
  text, text, text, boolean, double precision, double precision, jsonb, jsonb, uuid
) from public, anon;
grant execute on function public.create_business_for_current_user(
  text, text, text, boolean, double precision, double precision, jsonb, jsonb, uuid
) to authenticated;
grant execute on function public.create_business_for_current_user(
  text, text, text, boolean, double precision, double precision, jsonb, jsonb, uuid
) to service_role;

-- ---------------------------------------------------------
-- Neutralize legacy catalog/activity client writes (deferred)
-- ---------------------------------------------------------

drop policy if exists "active catalog items are readable" on public.catalog_items;
drop policy if exists "business members manage catalog" on public.catalog_items;
drop policy if exists "published activities are readable" on public.activities;
drop policy if exists "business members manage activities" on public.activities;

revoke all on table public.catalog_items from public, anon, authenticated;
revoke all on table public.activities from public, anon, authenticated;
grant all on table public.catalog_items to service_role;
grant all on table public.activities to service_role;
```

### 6.4 Migration 2 — discovery and bounded viewport query

Reconcile business discovery for the map shell:

- Ensure the business location uses PostGIS `geography(Point, 4326)` with an approved partial GiST index for eligible rows. Add or correct discovery/visibility fields required by the approved model; do not expose private, unpublished, suspended, or otherwise ineligible records (`DSCT-001`, `DSCT-006`).
- Add bounded `discover_businesses_in_viewport` and `discover_businesses_nearby` RPCs that validate viewport bounds/coordinates/filters, apply visibility and eligibility on the server, return only a fixed public-safe projection, enforce a 200-row cap, and order deterministically. Nearby discovery applies server-side distance, defaults to a 5 km radius, and allows user expansion (`DSCT-002`–`DSCT-003`).
- Keep management fields (owner, contact data, status, visibility, creation request, hours) out of the discovery projection. A client must never receive the full business table and filter it locally; management rows remain readable only to the owner or members.
- Do not restore the legacy public `businesses` select policy. Anonymous callers cannot execute the discovery RPCs, and authenticated callers receive only eligible rows through the fixed projection.

Add tests for bounds, result caps, visibility/eligibility, and non-leakage; rebuild, regenerate types, and commit.

Reference forward migration SQL (`supabase/migrations/<timestamp>_consumer_discovery_foundation.sql`). The legacy `businesses` select policy is not restored; management rows remain owner/member-only, and both discovery RPCs are authenticated-only, pin `search_path`, exclude `visible = false`/non-`ACTIVE`/unlocated rows, and return fixed public-safe projections capped at 200 rows.

```sql
-- =========================================================
-- Forward reconciliation 2 of 3
-- consumer_discovery_foundation
-- Assumes consumer_auth_business_foundation is applied.
-- =========================================================

-- Discovery indexes. The partial GiST index only covers eligible rows.
create index if not exists businesses_discovery_location_gix
  on public.businesses using gist (location)
  where visible = true
    and status = 'ACTIVE'
    and location is not null;

create index if not exists businesses_discovery_category_idx
  on public.businesses (category)
  where visible = true
    and status = 'ACTIVE'
    and location is not null;

-- ---------------------------------------------------------
-- Bounded viewport discovery (public-safe business pins)
-- ---------------------------------------------------------

create or replace function public.discover_businesses_in_viewport(
  p_min_lng double precision,
  p_min_lat double precision,
  p_max_lng double precision,
  p_max_lat double precision,
  p_category text default null,
  p_business_type text default null,
  p_limit integer default 100
)
returns table (
  id uuid,
  name text,
  category text,
  business_type text,
  is_individual boolean,
  verified boolean,
  latitude double precision,
  longitude double precision
)
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_limit integer;
  v_envelope extensions.geography;
begin
  if auth.uid() is null then
    raise exception 'authentication required' using errcode = '28000';
  end if;

  if p_min_lng is null or p_min_lat is null
     or p_max_lng is null or p_max_lat is null then
    raise exception 'viewport bounds are required' using errcode = '22023';
  end if;

  if p_min_lng >= p_max_lng or p_min_lat >= p_max_lat then
    raise exception 'invalid viewport bounds' using errcode = '22023';
  end if;

  if p_min_lat < -90 or p_max_lat > 90
     or p_min_lng < -180 or p_max_lng > 180 then
    raise exception 'viewport bounds out of range' using errcode = '22023';
  end if;

  if p_category is not null
     and p_category not in ('C1','C2','C3','C4','C5','C6','C7','C8','C9','C10','C11') then
    raise exception 'invalid business category' using errcode = '22023';
  end if;

  if p_business_type is not null
     and p_business_type not in ('PHYSICAL', 'VIRTUAL') then
    raise exception 'invalid business type' using errcode = '22023';
  end if;

  if p_limit is null or p_limit < 1 then
    raise exception 'limit must be positive' using errcode = '22023';
  end if;

  v_limit := least(p_limit, 200);
  v_envelope := extensions.st_makeenvelope(
    p_min_lng, p_min_lat, p_max_lng, p_max_lat, 4326
  )::extensions.geography;

  return query
  select
    b.id,
    b.name,
    b.category,
    b.business_type,
    b.is_individual,
    b.verified,
    extensions.st_y(b.location::extensions.geometry) as latitude,
    extensions.st_x(b.location::extensions.geometry) as longitude
  from public.businesses b
  where b.visible = true
    and b.status = 'ACTIVE'
    and b.location is not null
    and extensions.st_intersects(b.location, v_envelope)
    and (p_category is null or b.category = p_category)
    and (p_business_type is null or b.business_type = p_business_type)
  order by b.verified desc, b.updated_at desc, b.id asc
  limit v_limit;
end;
$$;

revoke all on function public.discover_businesses_in_viewport(
  double precision, double precision, double precision, double precision, text, text, integer
) from public, anon;
grant execute on function public.discover_businesses_in_viewport(
  double precision, double precision, double precision, double precision, text, text, integer
) to authenticated;
grant execute on function public.discover_businesses_in_viewport(
  double precision, double precision, double precision, double precision, text, text, integer
) to service_role;

-- ---------------------------------------------------------
-- Bounded nearby discovery (server-side distance, 5 km default)
-- ---------------------------------------------------------

create or replace function public.discover_businesses_nearby(
  p_latitude double precision,
  p_longitude double precision,
  p_radius_m double precision default 5000,
  p_category text default null,
  p_business_type text default null,
  p_limit integer default 100
)
returns table (
  id uuid,
  name text,
  category text,
  business_type text,
  is_individual boolean,
  verified boolean,
  latitude double precision,
  longitude double precision,
  distance_m double precision
)
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_limit integer;
  v_radius double precision;
  v_center extensions.geography(Point, 4326);
begin
  if auth.uid() is null then
    raise exception 'authentication required' using errcode = '28000';
  end if;

  if p_latitude is null or p_longitude is null then
    raise exception 'coordinates are required' using errcode = '22023';
  end if;

  if p_latitude < -90 or p_latitude > 90
     or p_longitude < -180 or p_longitude > 180 then
    raise exception 'coordinates out of range' using errcode = '22023';
  end if;

  v_radius := coalesce(p_radius_m, 5000);
  if v_radius <= 0 or v_radius > 100000 then
    raise exception 'radius must be greater than 0 and at most 100000 meters' using errcode = '22023';
  end if;

  if p_category is not null
     and p_category not in ('C1','C2','C3','C4','C5','C6','C7','C8','C9','C10','C11') then
    raise exception 'invalid business category' using errcode = '22023';
  end if;

  if p_business_type is not null
     and p_business_type not in ('PHYSICAL', 'VIRTUAL') then
    raise exception 'invalid business type' using errcode = '22023';
  end if;

  if p_limit is null or p_limit < 1 then
    raise exception 'limit must be positive' using errcode = '22023';
  end if;

  v_limit := least(p_limit, 200);
  v_center := extensions.st_setsrid(
    extensions.st_makepoint(p_longitude, p_latitude),
    4326
  )::extensions.geography;

  return query
  select
    b.id,
    b.name,
    b.category,
    b.business_type,
    b.is_individual,
    b.verified,
    extensions.st_y(b.location::extensions.geometry) as latitude,
    extensions.st_x(b.location::extensions.geometry) as longitude,
    extensions.st_distance(b.location, v_center) as distance_m
  from public.businesses b
  where b.visible = true
    and b.status = 'ACTIVE'
    and b.location is not null
    and extensions.st_dwithin(b.location, v_center, v_radius)
    and (p_category is null or b.category = p_category)
    and (p_business_type is null or b.business_type = p_business_type)
  order by extensions.st_distance(b.location, v_center) asc,
    b.verified desc,
    b.id asc
  limit v_limit;
end;
$$;

revoke all on function public.discover_businesses_nearby(
  double precision, double precision, double precision, text, text, integer
) from public, anon;
grant execute on function public.discover_businesses_nearby(
  double precision, double precision, double precision, text, text, integer
) to authenticated;
grant execute on function public.discover_businesses_nearby(
  double precision, double precision, double precision, text, text, integer
) to service_role;
```

### 6.5 Migration 3 — people layer, privacy, and media

Reconcile the people-layer foundation without adding financial behavior:

- **Stories:** drop the legacy client-controlled `active` column and derive active state from server-set `expires_at` using database time. The insert trigger and `create_story` RPC stamp `created_at`/`active_at`/`expires_at` as a 24-hour window; clients cannot insert, update, or delete story rows directly. Serve active stories through bounded `get_active_stories_for_person`/`is_story_active` functions; never rely on a client clock or a broad public `active = true` read. `expire_stories()` is a service-role/scheduler function that records expiry privacy events once per story and is idempotent. Keep one-time content labeled as required.
- **Presence:** rebuild `person_presence` as ephemeral state with own-row select only. Live location updates only through `update_my_presence` while the app is open and visible, with valid coordinates and the latest `LIVE_LOCATION` consent granted; clients cannot forge `last_seen`, `app_open`, or `visible`. Discovery uses fresh live presence only when consented and app-open/visible, falls back to the latest active-story location, and otherwise uses a consented last visible point; stale or consent-withdrawn presence is excluded. Visibility changes and consent decisions append server-written privacy events.
- **Follows:** keep the unique follower/followed relationship table-backed with the existing two-person visibility policies plus explicit least-privilege grants. Block self-follow, scope insert/delete to the authenticated follower, make retries idempotent through the unique pair, derive follow-persistence from current active-story state, and never call PP, ledger, reward, or payout operations.
- **Likes and story views:** enforce unique `(story_id, user_id)` for likes; grant own insert/delete and own raw-row read only, gate likes to active stories of active profiles through `is_story_active`, and expose aggregate counters through `story_like_counts`/`get_story_like_count`. Scope story views to viewer/story-owner reads and own inserts only for active stories, granting insert only on `(story_id, user_id)` so timestamps stay server-controlled. Neither likes nor views are financial events, and social tables have no side-effect triggers.
- **Private media:** create/verify the private `story-media` bucket (10 MB limit; allowed image/video MIME types) and path-scoped Storage policies. Owners may upload/delete under their `auth.uid()/` prefix, and authenticated readers may read their own folder or media attached to an active story of an active profile via `is_media_of_active_story`; expired or unreferenced media is denied to other users. Do not expose originals through a public bucket by default.
- **Privacy events:** keep `privacy_event` append-only and server-write only, allow a user to read their own events, and cover `VISIBILITY_CHANGE`, `ACTIVE_EXPIRY`, `POST_ACTIVATED`, `POST_EXPIRED`, and `CONSENT_DECISION` as required by Phase 3 §24.5.
- **Derived map state:** `discover_people_in_viewport` and `get_active_stories_for_person` derive people-map eligibility from database time and approved consent/visibility rules, enforce bounds, filters, ordering, and row caps, and return only public-safe bounded fields. Do not calculate authoritative expiry or presence from the client clock.

Add the people/privacy tests from §6.7, rebuild, regenerate types, and commit.

Reference forward migration SQL (`supabase/migrations/<timestamp>_consumer_people_foundation.sql`). It drops the legacy `people_stories.active` write flag and its indexes, rebuilds the ephemeral presence table, adds server-time story/presence/consent/privacy RPCs, gates likes and views to active stories, and keeps story media in the private `story-media` bucket. `expire_stories()` is granted to `service_role` only and records expiry privacy events once per story; all new privacy events use `clock_timestamp()` so ordering inside one transaction is deterministic.

```sql
-- =========================================================
-- Forward reconciliation 3 of 3 (part A: stories, presence, privacy)
-- consumer_people_foundation
-- Assumes consumer_auth_business_foundation and
-- consumer_discovery_foundation are applied.
-- =========================================================

-- ---------------------------------------------------------
-- Stories: derive active from database time, never a client flag
-- ---------------------------------------------------------

drop policy if exists "active stories are readable" on public.people_stories;
drop policy if exists "people manage their own stories" on public.people_stories;

drop index if exists public.people_stories_active_idx;
drop index if exists public.people_stories_person_idx;

alter table public.people_stories
  drop column if exists active;

alter table public.people_stories
  add column expiry_recorded_at timestamptz;

do $$
begin
  if exists (
    select 1
    from public.people_stories
    where media is not null
      and (
        char_length(media) = 0
        or not starts_with(media, person_id::text || '/')
      )
  ) then
    raise exception 'people_stories.media contains paths outside the owner prefix; reconcile before applying';
  end if;

  if exists (
    select 1
    from public.people_stories
    where expires_at <= active_at
  ) then
    raise exception 'people_stories has expires_at <= active_at; reconcile before applying';
  end if;
end;
$$;

alter table public.people_stories
  add constraint people_stories_media_path_check
  check (
    media is null
    or (char_length(media) > 0 and starts_with(media, person_id::text || '/'))
  );

alter table public.people_stories
  add constraint people_stories_window_check
  check (expires_at > active_at);

create index if not exists people_stories_person_active_idx
  on public.people_stories (person_id, expires_at desc);

create index if not exists people_stories_expiry_idx
  on public.people_stories (expires_at);

create index if not exists people_stories_media_idx
  on public.people_stories (media)
  where media is not null;

-- Server stamps the 24-hour window on every insert, regardless of supplied values.
create or replace function public.enforce_story_window()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if auth.uid() is not null and new.person_id <> auth.uid() then
    raise exception 'story owner must match the authenticated user' using errcode = '42501';
  end if;

  new.created_at := pg_catalog.now();
  new.active_at := pg_catalog.now();
  new.expires_at := pg_catalog.now() + interval '24 hours';
  new.expiry_recorded_at := null;
  return new;
end;
$$;

drop trigger if exists people_stories_enforce_window on public.people_stories;
create trigger people_stories_enforce_window
  before insert on public.people_stories
  for each row execute function public.enforce_story_window();

alter table public.people_stories enable row level security;

create policy "people_stories_select_own"
  on public.people_stories for select
  to authenticated
  using ((select auth.uid()) = person_id);

revoke all on table public.people_stories from public, anon, authenticated;
grant select on table public.people_stories to authenticated;
grant all on table public.people_stories to service_role;

revoke all on function public.enforce_story_window() from public, anon, authenticated;
grant execute on function public.enforce_story_window() to service_role;

create or replace function public.is_story_active(p_story_id uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.people_stories s
    join public.profiles p on p.id = s.person_id
    where s.id = p_story_id
      and s.expires_at > pg_catalog.now()
      and p.status = 'ACTIVE'
  );
$$;

revoke all on function public.is_story_active(uuid) from public, anon;
grant execute on function public.is_story_active(uuid) to authenticated;
grant execute on function public.is_story_active(uuid) to service_role;

create or replace function public.is_media_of_active_story(p_object_name text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.people_stories s
    join public.profiles p on p.id = s.person_id
    where s.media = p_object_name
      and s.expires_at > pg_catalog.now()
      and p.status = 'ACTIVE'
  );
$$;

revoke all on function public.is_media_of_active_story(text) from public, anon;
grant execute on function public.is_media_of_active_story(text) to authenticated;
grant execute on function public.is_media_of_active_story(text) to service_role;

-- ---------------------------------------------------------
-- Story creation and expiry recording (server RPCs only)
-- ---------------------------------------------------------

create or replace function public.create_story(
  p_media_path text default null,
  p_caption text default null,
  p_one_time boolean default false,
  p_latitude double precision default null,
  p_longitude double precision default null
)
returns public.people_stories
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_uid uuid;
  v_media text;
  v_caption text;
  v_location extensions.geography(Point, 4326);
  v_row public.people_stories;
begin
  v_uid := public.assert_active_account();

  v_media := nullif(btrim(coalesce(p_media_path, '')), '');
  v_caption := nullif(btrim(coalesce(p_caption, '')), '');

  if v_media is null and v_caption is null then
    raise exception 'story requires media or caption' using errcode = '22023';
  end if;

  if v_media is not null then
    if char_length(v_media) > 512
       or not starts_with(v_media, v_uid::text || '/') then
      raise exception 'invalid media path' using errcode = '22023';
    end if;
  end if;

  if v_caption is not null and char_length(v_caption) > 500 then
    raise exception 'caption is too long' using errcode = '22023';
  end if;

  if (p_latitude is null) <> (p_longitude is null) then
    raise exception 'latitude and longitude must be provided together' using errcode = '22023';
  end if;

  if p_latitude is not null and (
    p_latitude < -90 or p_latitude > 90
    or p_longitude < -180 or p_longitude > 180
  ) then
    raise exception 'invalid coordinates' using errcode = '22023';
  end if;

  if p_latitude is not null then
    v_location := extensions.st_setsrid(
      extensions.st_makepoint(p_longitude, p_latitude),
      4326
    )::extensions.geography;
  end if;

  insert into public.people_stories (person_id, media, caption, one_time, location)
  values (v_uid, v_media, v_caption, coalesce(p_one_time, false), v_location)
  returning * into v_row;

  insert into public.privacy_event (account_id, type, point, occurred_at)
  values (
    v_uid,
    'POST_ACTIVATED',
    case
      when v_location is null then null
      else jsonb_build_object(
        'type', 'Point',
        'coordinates', jsonb_build_array(p_longitude, p_latitude)
      )
    end,
    pg_catalog.clock_timestamp()
  );

  return v_row;
end;
$$;

revoke all on function public.create_story(text, text, boolean, double precision, double precision)
  from public, anon;
grant execute on function public.create_story(text, text, boolean, double precision, double precision)
  to authenticated;
grant execute on function public.create_story(text, text, boolean, double precision, double precision)
  to service_role;

create or replace function public.expire_stories()
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_count integer;
begin
  with expired as (
    update public.people_stories s
    set expiry_recorded_at = pg_catalog.clock_timestamp()
    where s.expires_at <= pg_catalog.now()
      and s.expiry_recorded_at is null
    returning s.person_id, s.location
  )
  insert into public.privacy_event (account_id, type, point, occurred_at)
  select
    e.person_id,
    'POST_EXPIRED',
    case
      when e.location is null then null
      else jsonb_build_object(
        'type', 'Point',
        'coordinates', jsonb_build_array(
          extensions.st_x(e.location::extensions.geometry),
          extensions.st_y(e.location::extensions.geometry)
        )
      )
    end,
    pg_catalog.clock_timestamp()
  from expired e;

  get diagnostics v_count = row_count;
  return v_count;
end;
$$;

-- Called by a server scheduler (for example pg_cron/service_role), never by clients.
revoke all on function public.expire_stories() from public, anon, authenticated;
grant execute on function public.expire_stories() to service_role;

-- ---------------------------------------------------------
-- Presence: live only while app open + visible + consented
-- ---------------------------------------------------------

drop policy if exists "visible presence is readable" on public.person_presence;
drop policy if exists "people manage their own presence" on public.person_presence;

-- Presence rows are ephemeral legacy state; rebuild with server-authoritative fields.
drop table if exists public.person_presence;

create table public.person_presence (
  person_id uuid primary key references auth.users(id) on delete cascade,
  location extensions.geography(Point, 4326),
  app_open boolean not null default false,
  visible boolean not null default false,
  last_seen timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint person_presence_live_location_check
    check (not (app_open and visible) or location is not null)
);

create index person_presence_location_gix
  on public.person_presence using gist (location);

create trigger person_presence_set_updated_at
  before update on public.person_presence
  for each row execute function public.set_updated_at();

alter table public.person_presence enable row level security;

create policy "person_presence_select_own"
  on public.person_presence for select
  to authenticated
  using ((select auth.uid()) = person_id);

revoke all on table public.person_presence from public, anon, authenticated;
grant select on table public.person_presence to authenticated;
grant all on table public.person_presence to service_role;

create or replace function public.update_my_presence(
  p_app_open boolean,
  p_visible boolean,
  p_latitude double precision default null,
  p_longitude double precision default null
)
returns public.person_presence
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_uid uuid;
  v_consent boolean;
  v_was_visible boolean;
  v_location extensions.geography(Point, 4326);
  v_row public.person_presence;
begin
  v_uid := public.assert_active_account();

  if p_app_open is null or p_visible is null then
    raise exception 'app_open and visible are required' using errcode = '22023';
  end if;

  if p_visible then
    select c.granted
    into v_consent
    from public.consent c
    where c.user_id = v_uid
      and c.type = 'LIVE_LOCATION'
    order by c.created_at desc, c.id desc
    limit 1;

    if coalesce(v_consent, false) is not true then
      raise exception 'location sharing consent required' using errcode = '42501';
    end if;
  end if;

  if (not p_app_open or not p_visible)
     and (p_latitude is not null or p_longitude is not null) then
    raise exception 'location updates require the app open and visible' using errcode = '22023';
  end if;

  if p_app_open and p_visible then
    if p_latitude is null or p_longitude is null then
      raise exception 'coordinates are required for live presence' using errcode = '22023';
    end if;

    if p_latitude < -90 or p_latitude > 90
       or p_longitude < -180 or p_longitude > 180 then
      raise exception 'invalid coordinates' using errcode = '22023';
    end if;

    v_location := extensions.st_setsrid(
      extensions.st_makepoint(p_longitude, p_latitude),
      4326
    )::extensions.geography;
  end if;

  select coalesce(
    (select pp.visible from public.person_presence pp where pp.person_id = v_uid),
    false
  )
  into v_was_visible;

  insert into public.person_presence (person_id, location, app_open, visible, last_seen, updated_at)
  values (v_uid, v_location, p_app_open, p_visible, pg_catalog.now(), pg_catalog.now())
  on conflict (person_id) do update
    set location = coalesce(excluded.location, public.person_presence.location),
        app_open = excluded.app_open,
        visible = excluded.visible,
        last_seen = excluded.last_seen,
        updated_at = excluded.updated_at
  returning * into v_row;

  if v_was_visible is distinct from p_visible then
    insert into public.privacy_event (account_id, type, point, consent_action, occurred_at)
    values (
      v_uid,
      'VISIBILITY_CHANGE',
      case
        when v_row.location is null then null
        else jsonb_build_object(
          'type', 'Point',
          'coordinates', jsonb_build_array(
            extensions.st_x(v_row.location::extensions.geometry),
            extensions.st_y(v_row.location::extensions.geometry)
          )
        )
      end,
      case when p_visible then 'OPT_IN' else 'OPT_OUT' end,
      pg_catalog.clock_timestamp()
    );
  end if;

  return v_row;
end;
$$;

revoke all on function public.update_my_presence(boolean, boolean, double precision, double precision)
  from public, anon;
grant execute on function public.update_my_presence(boolean, boolean, double precision, double precision)
  to authenticated;
grant execute on function public.update_my_presence(boolean, boolean, double precision, double precision)
  to service_role;

-- =========================================================
-- Forward reconciliation 3 of 3 (part B: social, people RPCs, media)
-- continuity of consumer_people_foundation
-- =========================================================

-- ---------------------------------------------------------
-- Follows: table-backed, own mutation, unique pair, no rewards
-- ---------------------------------------------------------

alter table public.follows enable row level security;

revoke all on table public.follows from public, anon, authenticated;
grant select on table public.follows to authenticated;
grant insert (follower_id, followed_id) on table public.follows to authenticated;
grant delete on table public.follows to authenticated;
grant all on table public.follows to service_role;

-- ---------------------------------------------------------
-- Likes: own read/write, active-story gating, aggregate-only counts
-- ---------------------------------------------------------

drop policy if exists "likes are readable" on public.likes;
drop policy if exists "users can like" on public.likes;
drop policy if exists "users can remove their like" on public.likes;

alter table public.likes enable row level security;

create policy "likes_select_own"
  on public.likes for select
  to authenticated
  using (user_id = (select auth.uid()));

create policy "likes_insert_own_active_story"
  on public.likes for insert
  to authenticated
  with check (
    user_id = (select auth.uid())
    and public.is_story_active(story_id)
  );

create policy "likes_delete_own"
  on public.likes for delete
  to authenticated
  using (user_id = (select auth.uid()));

revoke all on table public.likes from public, anon, authenticated;
grant select on table public.likes to authenticated;
grant insert (story_id, user_id) on table public.likes to authenticated;
grant delete on table public.likes to authenticated;
grant all on table public.likes to service_role;

-- Aggregates only; raw like rows remain own-user-only under RLS.
create or replace view public.story_like_counts
with (security_invoker = false) as
select
  l.story_id,
  count(*)::bigint as like_count
from public.likes l
join public.people_stories s on s.id = l.story_id
join public.profiles p on p.id = s.person_id and p.status = 'ACTIVE'
where s.expires_at > pg_catalog.now()
group by l.story_id;

revoke all on public.story_like_counts from public, anon, authenticated;
grant select on public.story_like_counts to authenticated;
grant select on public.story_like_counts to service_role;

create or replace function public.get_story_like_count(p_story_id uuid)
returns bigint
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce((
    select count(*)::bigint
    from public.likes l
    join public.people_stories s on s.id = l.story_id
    join public.profiles p on p.id = s.person_id and p.status = 'ACTIVE'
    where l.story_id = p_story_id
      and s.expires_at > pg_catalog.now()
  ), 0::bigint);
$$;

revoke all on function public.get_story_like_count(uuid) from public, anon;
grant execute on function public.get_story_like_count(uuid) to authenticated;
grant execute on function public.get_story_like_count(uuid) to service_role;

-- ---------------------------------------------------------
-- Story views: own/story-owner read, own active-story insert
-- ---------------------------------------------------------

drop policy if exists "users can read their own views" on public.story_views;
drop policy if exists "users can record their own views" on public.story_views;

alter table public.story_views enable row level security;

create policy "story_views_select_own_or_story_owner"
  on public.story_views for select
  to authenticated
  using (
    user_id = (select auth.uid())
    or exists (
      select 1
      from public.people_stories s
      where s.id = story_id
        and s.person_id = (select auth.uid())
    )
  );

create policy "story_views_insert_own_active_story"
  on public.story_views for insert
  to authenticated
  with check (
    user_id = (select auth.uid())
    and public.is_story_active(story_id)
  );

revoke all on table public.story_views from public, anon, authenticated;
grant select on table public.story_views to authenticated;
grant insert (story_id, user_id) on table public.story_views to authenticated;
grant all on table public.story_views to service_role;

-- ---------------------------------------------------------
-- Bounded people viewport and active-story feed RPCs
-- ---------------------------------------------------------

create or replace function public.discover_people_in_viewport(
  p_min_lng double precision,
  p_min_lat double precision,
  p_max_lng double precision,
  p_max_lat double precision,
  p_min_likes integer default 0,
  p_limit integer default 100
)
returns table (
  person_id uuid,
  display_name text,
  avatar_url text,
  latitude double precision,
  longitude double precision,
  active_story_count integer,
  like_count bigint,
  is_followed boolean,
  last_active_at timestamptz
)
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_uid uuid := auth.uid();
  v_limit integer;
  v_envelope extensions.geography;
begin
  if v_uid is null then
    raise exception 'authentication required' using errcode = '28000';
  end if;

  if p_min_lng is null or p_min_lat is null
     or p_max_lng is null or p_max_lat is null then
    raise exception 'viewport bounds are required' using errcode = '22023';
  end if;

  if p_min_lng >= p_max_lng or p_min_lat >= p_max_lat then
    raise exception 'invalid viewport bounds' using errcode = '22023';
  end if;

  if p_min_lat < -90 or p_max_lat > 90
     or p_min_lng < -180 or p_max_lng > 180 then
    raise exception 'viewport bounds out of range' using errcode = '22023';
  end if;

  if p_min_likes is null or p_min_likes < 0 then
    raise exception 'min likes must be zero or greater' using errcode = '22023';
  end if;

  if p_limit is null or p_limit < 1 then
    raise exception 'limit must be positive' using errcode = '22023';
  end if;

  v_limit := least(p_limit, 200);
  v_envelope := extensions.st_makeenvelope(
    p_min_lng, p_min_lat, p_max_lng, p_max_lat, 4326
  )::extensions.geography;

  return query
  with active_stories as (
    select s.id, s.person_id, s.location, s.active_at
    from public.people_stories s
    join public.profiles sp on sp.id = s.person_id
    where s.expires_at > pg_catalog.now()
      and sp.status = 'ACTIVE'
  ),
  story_stats as (
    select
      a.person_id,
      count(*)::integer as active_story_count,
      max(a.active_at) as last_active_at
    from active_stories a
    group by a.person_id
  ),
  like_stats as (
    select
      a.person_id,
      count(l.id)::bigint as like_count
    from active_stories a
    left join public.likes l on l.story_id = a.id
    group by a.person_id
  ),
  followed_only as (
    select f.followed_id as person_id
    from public.follows f
    join public.profiles fp on fp.id = f.followed_id and fp.status = 'ACTIVE'
    where f.follower_id = v_uid
      and not exists (
        select 1 from story_stats ss where ss.person_id = f.followed_id
      )
  ),
  consent_state as (
    select distinct on (c.user_id)
      c.user_id,
      c.granted
    from public.consent c
    where c.type = 'LIVE_LOCATION'
    order by c.user_id, c.created_at desc, c.id desc
  ),
  candidates as (
    select
      ss.person_id,
      ss.active_story_count,
      ss.last_active_at,
      coalesce(ls.like_count, 0::bigint) as like_count
    from story_stats ss
    left join like_stats ls on ls.person_id = ss.person_id
    union all
    select
      fo.person_id,
      0,
      null::timestamptz,
      0::bigint
    from followed_only fo
  ),
  located as (
    select
      c.person_id,
      c.active_story_count,
      c.last_active_at,
      c.like_count,
      coalesce(live.location, latest_story.location, kept.location) as location
    from candidates c
    join public.profiles p on p.id = c.person_id and p.status = 'ACTIVE'
    left join consent_state cs on cs.user_id = c.person_id
    left join public.person_presence live
      on live.person_id = c.person_id
     and cs.granted = true
     and live.app_open = true
     and live.visible = true
     and live.location is not null
     and live.last_seen > pg_catalog.now() - interval '2 minutes'
    left join public.person_presence kept
      on kept.person_id = c.person_id
     and cs.granted = true
     and kept.visible = true
     and kept.location is not null
    left join lateral (
      select a.location
      from active_stories a
      where a.person_id = c.person_id
        and a.location is not null
      order by a.active_at desc
      limit 1
    ) latest_story on true
  )
  select
    l.person_id,
    p.display_name,
    p.avatar_url,
    extensions.st_y(l.location::extensions.geometry) as latitude,
    extensions.st_x(l.location::extensions.geometry) as longitude,
    l.active_story_count,
    l.like_count,
    exists (
      select 1
      from public.follows f
      where f.follower_id = v_uid
        and f.followed_id = l.person_id
    ) as is_followed,
    case
      when l.last_active_at is null then null
      else pg_catalog.date_trunc('minute', l.last_active_at)
    end as last_active_at
  from located l
  join public.profiles p on p.id = l.person_id
  where l.location is not null
    and extensions.st_intersects(l.location, v_envelope)
    and l.like_count >= p_min_likes
  order by l.like_count desc,
    l.active_story_count desc,
    l.last_active_at desc nulls last,
    l.person_id asc
  limit v_limit;
end;
$$;

revoke all on function public.discover_people_in_viewport(
  double precision, double precision, double precision, double precision, integer, integer
) from public, anon;
grant execute on function public.discover_people_in_viewport(
  double precision, double precision, double precision, double precision, integer, integer
) to authenticated;
grant execute on function public.discover_people_in_viewport(
  double precision, double precision, double precision, double precision, integer, integer
) to service_role;

create or replace function public.get_active_stories_for_person(
  p_person_id uuid,
  p_limit integer default 20
)
returns table (
  story_id uuid,
  person_id uuid,
  media_path text,
  caption text,
  one_time boolean,
  latitude double precision,
  longitude double precision,
  active_at timestamptz,
  expires_at timestamptz,
  like_count bigint,
  liked_by_me boolean
)
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_uid uuid := auth.uid();
  v_limit integer;
begin
  if v_uid is null then
    raise exception 'authentication required' using errcode = '28000';
  end if;

  if p_person_id is null then
    raise exception 'person id is required' using errcode = '22023';
  end if;

  if p_limit is null or p_limit < 1 then
    raise exception 'limit must be positive' using errcode = '22023';
  end if;

  v_limit := least(p_limit, 50);

  return query
  select
    s.id as story_id,
    s.person_id,
    s.media as media_path,
    s.caption,
    s.one_time,
    case when s.location is null then null
      else extensions.st_y(s.location::extensions.geometry) end as latitude,
    case when s.location is null then null
      else extensions.st_x(s.location::extensions.geometry) end as longitude,
    s.active_at,
    s.expires_at,
    (select count(*)::bigint from public.likes l where l.story_id = s.id) as like_count,
    exists (
      select 1 from public.likes l
      where l.story_id = s.id and l.user_id = v_uid
    ) as liked_by_me
  from public.people_stories s
  join public.profiles p on p.id = s.person_id and p.status = 'ACTIVE'
  where s.person_id = p_person_id
    and s.expires_at > pg_catalog.now()
  order by s.active_at desc, s.id asc
  limit v_limit;
end;
$$;

revoke all on function public.get_active_stories_for_person(uuid, integer)
  from public, anon;
grant execute on function public.get_active_stories_for_person(uuid, integer)
  to authenticated;
grant execute on function public.get_active_stories_for_person(uuid, integer)
  to service_role;

-- ---------------------------------------------------------
-- Private story media bucket and path-scoped Storage policies
-- ---------------------------------------------------------

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'story-media',
  'story-media',
  false,
  10485760,
  array['image/jpeg', 'image/png', 'image/webp', 'video/mp4']
)
on conflict (id) do update
  set public = false,
      file_size_limit = excluded.file_size_limit,
      allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "story_media_insert_own_folder" on storage.objects;
create policy "story_media_insert_own_folder"
  on storage.objects for insert
  to authenticated
  with check (
    bucket_id = 'story-media'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

drop policy if exists "story_media_select_own_or_active_story" on storage.objects;
create policy "story_media_select_own_or_active_story"
  on storage.objects for select
  to authenticated
  using (
    bucket_id = 'story-media'
    and (
      (storage.foldername(name))[1] = (select auth.uid())::text
      or public.is_media_of_active_story(name)
    )
  );

drop policy if exists "story_media_delete_own_folder" on storage.objects;
create policy "story_media_delete_own_folder"
  on storage.objects for delete
  to authenticated
  using (
    bucket_id = 'story-media'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );
```

### 6.6 Harden functions, triggers, grants, and storage

Before declaring the baseline ready:

- Enable RLS on every table in `public` reachable by clients. Add explicit policies for each operation; avoid broad `for all` policies where separate `select`/`insert`/`update`/`delete` rules are clearer, and do not leave legacy `using (true)` policies in place.
- Revoke unneeded table/function privileges from `public`, `anon`, and `authenticated`; grant only the required operations (use column grants where protected columns share a table, such as `profiles` and `businesses`). Confirm `service_role` is never referenced in a client bundle or public environment file.
- Restrict `SECURITY DEFINER` functions: pin `search_path`, schema-qualify objects, validate inputs, revoke execute from `public`/`anon`, and grant execute only to the intended role(s). Keep `expire_stories()` service-role-only.
- Remove or neutralize legacy policies that permit client writes to protected fields (`profiles.role`, `profiles.verified`, `profiles.status`, `businesses.owner_id`, `businesses.verified`, `businesses.status`, `businesses.visible`, story `active`/expiry fields, and presence timestamps/visibility). Revoke direct writes to `people_stories` and `person_presence`; drop `catalog_items`/`activities` client policies and grants until those tables are reconciled.
- Verify no retired objects exist in the reconciled schema: no `referrer` role, `prepaid_accounts`, referral tables/functions/ledger, wallet balances, 20K-cap logic, old fee rules, Active Merchant Month, or MVP withdrawal/Purchased PP/POS behavior.
- Confirm the reconciled schema does not add Stage-2 flags or financial ledger tables ahead of their approved phase, and that social tables have no side-effect triggers.

### 6.7 SQL authorization and behavior tests

Add repeatable SQL/pgTAP tests (in `supabase/tests/` or the repository's existing test setup) covering at least:

| Area | Required test cases |
|---|---|
| Profiles/auth | Auth trigger creates exactly one profile; default role is `consumer`; signup metadata cannot set `role`/`verified`; anonymous access is denied; User A cannot read another user's profile row or update User B's profile; User A cannot change their own `role`, `verified`, status, or ownership; `referrer` is rejected or normalized away. |
| Businesses | Authenticated creation sets `owner_id = auth.uid()`; there is no client-supplied owner parameter and direct insert is denied; anonymous creation is denied; new business is unverified with server-controlled defaults; invalid name/category/location/virtual-with-coordinates is rejected; retry with the same request ID returns the same row without duplicates. |
| Membership/ownership | Owner can manage allowed `manager`/`staff` members; legacy `admin` and invented `owner` membership roles are rejected; a member cannot manage other members or escalate roles; User B cannot update/delete User A's business or claim membership in it; global profile role stays unchanged; cross-business access is denied. |
| Discovery | Both `discover_businesses_in_viewport` and `discover_businesses_nearby` return only eligible/visible records within bounds/radius, default nearby radius to 5 km, respect cap and approved filters, exclude hidden/suspended/unlocated/out-of-bounds rows, and do not expose management/private fields; invalid bounds and anonymous calls are rejected. |
| Stories | Legacy client-controlled `active` column is gone; only database time determines active/expired state; `create_story` stamps the 24-hour window and clients cannot directly insert/update/delete rows, set expiry/timestamps, or use another user's media prefix; expired stories are excluded from feed/likes; cross-user mutation is denied; private media is not readable by an unrelated user. |
| Presence/consent | Live presence requires current `LIVE_LOCATION` consent and app-open/visible valid coordinates; client cannot forge `last_seen`/`app_open` or write presence directly; stale and consent-withdrawn presence is excluded; visibility/consent events are appended server-side and readable only by the owner. |
| Social | Follow is unique/idempotent and cannot self-follow or be updated; unfollow removes the relationship and follow-persistence; like is unique/idempotent, owner-scoped, and gated to active stories; story views are active-story gated with server timestamps and viewer/story-owner reads; cross-user mutation is denied; no reward, PP, ledger, or payout write or side-effect trigger results from follow/like/view actions. |
| Grants/retirement | RLS is enabled on every public table; `anon` has no public table grants or execute on reconciled RPCs; client roles cannot update protected profile/business columns or append-only events; legacy catalog/activity access is revoked; `SECURITY DEFINER` functions pin `search_path`; no retired referral/prepaid/wallet objects or Stage-2 financial behavior is present. |

Reference pgTAP file (`supabase/tests/consumer_foundation.test.sql`). It runs inside one transaction and rolls back, seeds four deterministic auth users through the real `auth.users` trigger, switches between `anon` and `authenticated` roles with JWT claims, and creates helper lookups only in the rolled-back `tests` schema.

```sql
begin;

create extension if not exists pgtap;

select no_plan();

-- Deterministic auth users. auth.users trigger creates public.profiles.
insert into auth.users (
  instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
  raw_app_meta_data, raw_user_meta_data, created_at, updated_at
)
values
  (
    '00000000-0000-0000-0000-000000000000',
    '11111111-1111-1111-1111-111111111111',
    'authenticated', 'authenticated', 'alice@example.test', '', now(),
    '{"provider":"email","providers":["email"]}', '{"display_name":"Alice"}', now(), now()
  ),
  (
    '00000000-0000-0000-0000-000000000000',
    '22222222-2222-2222-2222-222222222222',
    'authenticated', 'authenticated', 'bob@example.test', '', now(),
    '{"provider":"email","providers":["email"]}', '{"display_name":"Bob"}', now(), now()
  ),
  (
    '00000000-0000-0000-0000-000000000000',
    '33333333-3333-3333-3333-333333333333',
    'authenticated', 'authenticated', 'carol@example.test', '', now(),
    '{"provider":"email","providers":["email"]}', '{"display_name":"Carol"}', now(), now()
  ),
  (
    '00000000-0000-0000-0000-000000000000',
    '44444444-4444-4444-4444-444444444444',
    'authenticated', 'authenticated', 'mallory@example.test', '', now(),
    '{"provider":"email","providers":["email"]}',
    '{"display_name":"Mallory","role":"admin","verified":true}', now(), now()
  );

-- =========================================================
-- Profiles and auth
-- =========================================================

select is(
  (select count(*) from public.profiles where id = '11111111-1111-1111-1111-111111111111'),
  1::bigint,
  'auth trigger creates exactly one profile per auth user'
);

select ok(
  (select role = 'consumer' and verified = false and status = 'ACTIVE'
   from public.profiles where id = '11111111-1111-1111-1111-111111111111'),
  'new profiles default to consumer, unverified, ACTIVE'
);

select ok(
  (select role = 'consumer' and verified = false and display_name = 'Mallory'
   from public.profiles where id = '44444444-4444-4444-4444-444444444444'),
  'signup metadata cannot set role or verified; display_name is non-authoritative display data'
);

set local role anon;
select throws_ok(
  'select count(*) from public.profiles',
  '42501', null,
  'anonymous caller cannot read profiles'
);
reset role;

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"11111111-1111-1111-1111-111111111111","role":"authenticated"}',
  true
);

select is(
  (select count(*) from public.profiles where id = '11111111-1111-1111-1111-111111111111'),
  1::bigint,
  'user can read own profile'
);
select is(
  (select count(*) from public.profiles where id = '22222222-2222-2222-2222-222222222222'),
  0::bigint,
  'user cannot read another user profile row'
);

select lives_ok(
  $$ update public.profiles set display_name = 'Alice Updated'
     where id = '11111111-1111-1111-1111-111111111111' $$,
  'user can update own allowed display field'
);
select is(
  (select display_name from public.profiles where id = '11111111-1111-1111-1111-111111111111'),
  'Alice Updated',
  'allowed profile update persisted'
);

select throws_ok(
  $$ update public.profiles set role = 'admin'
     where id = '11111111-1111-1111-1111-111111111111' $$,
  '42501', null,
  'user cannot change own role'
);
select throws_ok(
  $$ update public.profiles set verified = true
     where id = '11111111-1111-1111-1111-111111111111' $$,
  '42501', null,
  'user cannot change own verified flag'
);
select throws_ok(
  $$ update public.profiles set status = 'SUSPENDED'
     where id = '11111111-1111-1111-1111-111111111111' $$,
  '42501', null,
  'user cannot change own account status'
);
select throws_ok(
  $$ insert into public.profiles (id) values ('55555555-5555-5555-5555-555555555555') $$,
  '42501', null,
  'user cannot insert a profile directly'
);
with changed as (
  update public.profiles set display_name = 'Hacked'
  where id = '22222222-2222-2222-2222-222222222222'
  returning 1
)
select is(
  (select count(*) from changed),
  0::bigint,
  'user cannot update another user profile'
);
reset role;

select is(
  (select display_name from public.profiles where id = '22222222-2222-2222-2222-222222222222'),
  'Bob',
  'other user profile remained unchanged'
);
select throws_ok(
  $$ update public.profiles set role = 'referrer'
     where id = '11111111-1111-1111-1111-111111111111' $$,
  '23514', null,
  'retired referrer role is rejected'
);

-- =========================================================
-- Business creation and ownership
-- =========================================================

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"11111111-1111-1111-1111-111111111111","role":"authenticated"}',
  true
);

select lives_ok(
  $$ select * from public.create_business_for_current_user(
       'Cafe A', 'C1', 'PHYSICAL', false, 30.0444, 31.2357,
       null, null, 'aaaaaaaa-0000-4000-8000-000000000001'
     ) $$,
  'authenticated user can create a business'
);
select is(
  (select owner_id from public.businesses
   where creation_request_id = 'aaaaaaaa-0000-4000-8000-000000000001'),
  '11111111-1111-1111-1111-111111111111'::uuid,
  'creation sets owner_id to auth.uid()'
);
select ok(
  (select verified = false and status = 'ACTIVE' and visible = true
   from public.businesses
   where creation_request_id = 'aaaaaaaa-0000-4000-8000-000000000001'),
  'new business is unverified with server-controlled defaults'
);
select is(
  (select id from public.create_business_for_current_user(
     'Cafe A', 'C1', 'PHYSICAL', false, 30.0444, 31.2357,
     null, null, 'aaaaaaaa-0000-4000-8000-000000000001'
   )),
  (select id from public.businesses
   where creation_request_id = 'aaaaaaaa-0000-4000-8000-000000000001'),
  'retry with the same request id returns the same business'
);
select is(
  (select count(*) from public.businesses
   where owner_id = '11111111-1111-1111-1111-111111111111'
     and creation_request_id = 'aaaaaaaa-0000-4000-8000-000000000001'),
  1::bigint,
  'retry does not create a duplicate business'
);
select throws_ok(
  $$ update public.businesses set verified = true
     where creation_request_id = 'aaaaaaaa-0000-4000-8000-000000000001' $$,
  '42501', null,
  'owner cannot set verified directly'
);
select lives_ok(
  $$ update public.businesses set name = 'Cafe A Updated'
     where creation_request_id = 'aaaaaaaa-0000-4000-8000-000000000001' $$,
  'owner can update allowed own business fields'
);
select throws_ok(
  $$ insert into public.businesses (owner_id, name, category)
     values ('22222222-2222-2222-2222-222222222222', 'Injected', 'C1') $$,
  '42501', null,
  'direct business insert is denied'
);
select throws_ok(
  $$ select * from public.create_business_for_current_user(
       '   ', 'C1', 'PHYSICAL', false, null, null, null, null,
       'aaaaaaaa-0000-4000-8000-000000000002'
     ) $$,
  '22023', null,
  'blank business name is rejected'
);
select throws_ok(
  $$ select * from public.create_business_for_current_user(
       'Bad Category', 'C99', 'PHYSICAL', false, null, null, null, null,
       'aaaaaaaa-0000-4000-8000-000000000003'
     ) $$,
  '22023', null,
  'category outside C1-C11 is rejected'
);
select throws_ok(
  $$ select * from public.create_business_for_current_user(
       'Bad Location', 'C1', 'PHYSICAL', false, 120, 31, null, null,
       'aaaaaaaa-0000-4000-8000-000000000004'
     ) $$,
  '22023', null,
  'out-of-range latitude is rejected'
);
select throws_ok(
  $$ select * from public.create_business_for_current_user(
       'Virtual With Pin', 'C1', 'VIRTUAL', false, 30, 31, null, null,
       'aaaaaaaa-0000-4000-8000-000000000005'
     ) $$,
  '22023', null,
  'virtual business cannot be assigned map coordinates'
);
select is(
  (select count(*) from public.businesses
   where owner_id = '11111111-1111-1111-1111-111111111111'),
  1::bigint,
  'rejected creation attempts leave no partial business rows'
);
reset role;

set local role anon;
select throws_ok(
  $$ select * from public.create_business_for_current_user(
       'Anon Cafe', 'C1', 'PHYSICAL', false, null, null, null, null,
       'aaaaaaaa-0000-4000-8000-000000000006'
     ) $$,
  '42501', null,
  'anonymous caller cannot create a business'
);
reset role;

select ok(
  not exists (
    select 1
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'public'
      and p.proname = 'create_business_for_current_user'
      and 'p_owner_id' = any(coalesce(p.proargnames, array[]::text[]))
  ),
  'business creation RPC has no client-supplied owner parameter'
);

-- =========================================================
-- Membership and ownership
-- =========================================================

create schema if not exists tests;
grant usage on schema tests to authenticated;

create or replace function tests.recon_business_id(p_request uuid)
returns uuid
language sql
stable
security definer
set search_path = ''
as $$
  select b.id from public.businesses b where b.creation_request_id = p_request;
$$;
revoke all on function tests.recon_business_id(uuid) from public, anon;
grant execute on function tests.recon_business_id(uuid) to authenticated;

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"11111111-1111-1111-1111-111111111111","role":"authenticated"}',
  true
);

select lives_ok(
  $$ insert into public.business_members (business_id, user_id, role)
     values (
       tests.recon_business_id('aaaaaaaa-0000-4000-8000-000000000001'),
       '22222222-2222-2222-2222-222222222222',
       'manager'
     ) $$,
  'owner can add an allowed manager membership'
);
select is(
  (select count(*) from public.business_members
   where business_id = tests.recon_business_id('aaaaaaaa-0000-4000-8000-000000000001')),
  1::bigint,
  'owner can read memberships of own business'
);
select throws_ok(
  $$ insert into public.business_members (business_id, user_id, role)
     values (
       tests.recon_business_id('aaaaaaaa-0000-4000-8000-000000000001'),
       '33333333-3333-3333-3333-333333333333',
       'owner'
     ) $$,
  '23514', null,
  'owner membership role is not invented'
);
select throws_ok(
  $$ insert into public.business_members (business_id, user_id, role)
     values (
       tests.recon_business_id('aaaaaaaa-0000-4000-8000-000000000001'),
       '33333333-3333-3333-3333-333333333333',
       'admin'
     ) $$,
  '23514', null,
  'legacy admin membership role is not accepted after reconciliation'
);
select lives_ok(
  $$ update public.business_members
     set role = 'staff'
     where business_id = tests.recon_business_id('aaaaaaaa-0000-4000-8000-000000000001')
       and user_id = '22222222-2222-2222-2222-222222222222' $$,
  'owner can manage allowed member roles'
);
reset role;

select is(
  (select role from public.profiles where id = '22222222-2222-2222-2222-222222222222'),
  'consumer',
  'business membership does not promote the global profile role'
);

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"22222222-2222-2222-2222-222222222222","role":"authenticated"}',
  true
);

select lives_ok(
  $$ select * from public.create_business_for_current_user(
       'Shop B', 'C2', 'PHYSICAL', false, 30.05, 31.24, null, null,
       'bbbbbbbb-0000-4000-8000-000000000001'
     ) $$,
  'second user can create own business'
);
select is(
  (select count(*) from public.business_members
   where business_id = tests.recon_business_id('aaaaaaaa-0000-4000-8000-000000000001')
     and user_id = '22222222-2222-2222-2222-222222222222'),
  1::bigint,
  'member can read own membership'
);
select throws_ok(
  $$ insert into public.business_members (business_id, user_id, role)
     values (
       tests.recon_business_id('aaaaaaaa-0000-4000-8000-000000000001'),
       '33333333-3333-3333-3333-333333333333',
       'manager'
     ) $$,
  '42501', null,
  'member cannot add another member'
);
with changed as (
  update public.business_members set role = 'manager'
  where business_id = tests.recon_business_id('aaaaaaaa-0000-4000-8000-000000000001')
    and user_id = '22222222-2222-2222-2222-222222222222'
  returning 1
)
select is(
  (select count(*) from changed),
  0::bigint,
  'member cannot escalate own membership role'
);
with changed as (
  update public.businesses set name = 'Hacked A'
  where creation_request_id = 'aaaaaaaa-0000-4000-8000-000000000001'
  returning 1
)
select is(
  (select count(*) from changed),
  0::bigint,
  'member cannot update a business owned by another user'
);
with removed as (
  delete from public.businesses
  where creation_request_id = 'aaaaaaaa-0000-4000-8000-000000000001'
  returning 1
)
select is(
  (select count(*) from removed),
  0::bigint,
  'member cannot delete a business owned by another user'
);
reset role;

select is(
  (select name from public.businesses
   where creation_request_id = 'aaaaaaaa-0000-4000-8000-000000000001'),
  'Cafe A Updated',
  'business survived cross-account update and delete attempts'
);

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"11111111-1111-1111-1111-111111111111","role":"authenticated"}',
  true
);
select throws_ok(
  $$ insert into public.business_members (business_id, user_id, role)
     values (
       tests.recon_business_id('bbbbbbbb-0000-4000-8000-000000000001'),
       '33333333-3333-3333-3333-333333333333',
       'staff'
     ) $$,
  '42501', null,
  'owner cannot manage membership in another user business'
);
with changed as (
  update public.businesses set name = 'Hacked B'
  where creation_request_id = 'bbbbbbbb-0000-4000-8000-000000000001'
  returning 1
)
select is(
  (select count(*) from changed),
  0::bigint,
  'owner cannot update another user business'
);
reset role;

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"33333333-3333-3333-3333-333333333333","role":"authenticated"}',
  true
);
select is(
  (select count(*) from public.businesses
   where creation_request_id = 'aaaaaaaa-0000-4000-8000-000000000001'),
  0::bigint,
  'unrelated user cannot read another business management row'
);
select throws_ok(
  $$ insert into public.business_members (business_id, user_id, role)
     values (
       tests.recon_business_id('aaaaaaaa-0000-4000-8000-000000000001'),
       '33333333-3333-3333-3333-333333333333',
       'staff'
     ) $$,
  '42501', null,
  'unrelated user cannot claim membership in another business'
);
reset role;

-- =========================================================
-- Discovery and bounded viewport queries
-- =========================================================

insert into public.businesses (
  owner_id, name, category, business_type, location, visible, verified, status, creation_request_id
)
values
  (
    '22222222-2222-2222-2222-222222222222', 'Eligible Near', 'C2', 'PHYSICAL',
    extensions.st_setsrid(extensions.st_makepoint(31.0, 30.0), 4326)::extensions.geography,
    true, false, 'ACTIVE', 'cccccccc-0000-4000-8000-000000000001'
  ),
  (
    '22222222-2222-2222-2222-222222222222', 'Eligible Far', 'C2', 'PHYSICAL',
    extensions.st_setsrid(extensions.st_makepoint(31.0, 30.1), 4326)::extensions.geography,
    true, true, 'ACTIVE', 'cccccccc-0000-4000-8000-000000000002'
  ),
  (
    '22222222-2222-2222-2222-222222222222', 'Hidden Near', 'C2', 'PHYSICAL',
    extensions.st_setsrid(extensions.st_makepoint(31.0, 30.0), 4326)::extensions.geography,
    false, false, 'ACTIVE', 'cccccccc-0000-4000-8000-000000000003'
  ),
  (
    '22222222-2222-2222-2222-222222222222', 'Suspended Near', 'C2', 'PHYSICAL',
    extensions.st_setsrid(extensions.st_makepoint(31.0, 30.0), 4326)::extensions.geography,
    true, true, 'SUSPENDED', 'cccccccc-0000-4000-8000-000000000004'
  ),
  (
    '22222222-2222-2222-2222-222222222222', 'No Location', 'C2', 'PHYSICAL',
    null, true, false, 'ACTIVE', 'cccccccc-0000-4000-8000-000000000005'
  ),
  (
    '22222222-2222-2222-2222-222222222222', 'Outside Bounds', 'C2', 'PHYSICAL',
    extensions.st_setsrid(extensions.st_makepoint(32.0, 30.0), 4326)::extensions.geography,
    true, true, 'ACTIVE', 'cccccccc-0000-4000-8000-000000000006'
  );

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"11111111-1111-1111-1111-111111111111","role":"authenticated"}',
  true
);

select is(
  (select count(*) from public.discover_businesses_in_viewport(30.9, 29.9, 31.1, 30.2)),
  2::bigint,
  'viewport query returns only eligible visible active businesses inside bounds'
);
select ok(
  not exists (
    select 1
    from public.discover_businesses_in_viewport(30.9, 29.9, 31.1, 30.2)
    where name in ('Hidden Near', 'Suspended Near', 'No Location', 'Outside Bounds')
  ),
  'viewport query excludes hidden, suspended, unlocated, and out-of-bounds rows'
);
select is(
  (select count(*) from public.discover_businesses_in_viewport(30.9, 29.9, 31.1, 30.2, null, null, 1)),
  1::bigint,
  'viewport query enforces the row cap'
);
select is(
  (select count(*) from public.discover_businesses_in_viewport(30.9, 29.9, 31.1, 30.2, 'C1', null, 100)),
  0::bigint,
  'viewport category filter excludes nonmatching rows'
);
select is(
  (select count(*) from public.discover_businesses_in_viewport(30.9, 29.9, 31.1, 30.2, 'C2', null, 100)),
  2::bigint,
  'viewport category filter includes matching rows'
);
select throws_ok(
  $$ select * from public.discover_businesses_in_viewport(31.1, 29.9, 30.9, 30.2) $$,
  '22023', null,
  'reversed viewport bounds are rejected'
);
select is(
  (select count(*) from public.discover_businesses_nearby(30, 31)),
  1::bigint,
  'nearby discovery defaults to the 5 km radius'
);
select is(
  (select name from public.discover_businesses_nearby(30, 31, 5000, null, null, 10) limit 1),
  'Eligible Near',
  'nearby discovery orders nearest first'
);
select is(
  (select count(*) from public.discover_businesses_nearby(30, 31, 20000, null, null, 10)),
  2::bigint,
  'nearby discovery can expand the radius'
);
select throws_ok(
  $$ select * from public.discover_businesses_nearby(30, 31, 0) $$,
  '22023', null,
  'non-positive radius is rejected'
);
reset role;

select is(
  (select count(*)
   from pg_proc p
   join pg_namespace n on n.oid = p.pronamespace
   where n.nspname = 'public'
     and p.proname in ('discover_businesses_in_viewport', 'discover_businesses_nearby')
     and pg_get_function_result(p.oid) ~* '(owner_id|contact|hours|status|creation_request_id|visible)'),
  0::bigint,
  'discovery RPC projections omit management and private fields'
);

set local role anon;
select throws_ok(
  $$ select * from public.discover_businesses_in_viewport(30.9, 29.9, 31.1, 30.2) $$,
  '42501', null,
  'anonymous caller cannot run viewport discovery'
);
select throws_ok(
  $$ select * from public.discover_businesses_nearby(30, 31) $$,
  '42501', null,
  'anonymous caller cannot run nearby discovery'
);
reset role;

-- =========================================================
-- Stories and database-time expiry inputs
-- =========================================================

create or replace function tests.recon_story_id(p_person uuid, p_media text)
returns uuid
language sql
stable
security definer
set search_path = ''
as $$
  select s.id
  from public.people_stories s
  where s.person_id = p_person
    and s.media = p_media
  order by s.created_at desc
  limit 1;
$$;
revoke all on function tests.recon_story_id(uuid, text) from public, anon;
grant execute on function tests.recon_story_id(uuid, text) to authenticated;

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"11111111-1111-1111-1111-111111111111","role":"authenticated"}',
  true
);

select lives_ok(
  $$ select * from public.create_story(
       '11111111-1111-1111-1111-111111111111/active.jpg',
       'Hello from Alice',
       true,
       30.0444,
       31.2357
     ) $$,
  'authenticated user can create a story through the server RPC'
);
select ok(
  (select expires_at - active_at = interval '24 hours'
      and created_at <= now()
      and expires_at > now()
   from public.people_stories
   where person_id = '11111111-1111-1111-1111-111111111111'
     and media = '11111111-1111-1111-1111-111111111111/active.jpg'),
  'story window is server-set to 24 hours from database time'
);
select ok(
  (select one_time
   from public.people_stories
   where person_id = '11111111-1111-1111-1111-111111111111'
     and media = '11111111-1111-1111-1111-111111111111/active.jpg'),
  'one-time label flag is stored for the story'
);
select is(
  (select count(*) from public.privacy_event
   where account_id = '11111111-1111-1111-1111-111111111111'
     and type = 'POST_ACTIVATED'),
  1::bigint,
  'story activation appends a server-written privacy event'
);
select throws_ok(
  $$ insert into public.people_stories (person_id, media)
     values (
       '11111111-1111-1111-1111-111111111111',
       '11111111-1111-1111-1111-111111111111/active.jpg'
     ) $$,
  '42501', null,
  'client cannot insert story rows directly'
);
select throws_ok(
  $$ update public.people_stories
     set expires_at = now() + interval '30 days'
     where person_id = '11111111-1111-1111-1111-111111111111' $$,
  '42501', null,
  'client cannot extend story expiry directly'
);
select throws_ok(
  $$ delete from public.people_stories
     where person_id = '11111111-1111-1111-1111-111111111111' $$,
  '42501', null,
  'client cannot delete story rows directly'
);
select throws_ok(
  $$ select * from public.create_story(
       '22222222-2222-2222-2222-222222222222/stolen.jpg',
       'Spoofed',
       false,
       null,
       null
     ) $$,
  '22023', null,
  'client cannot create a story with another user media prefix'
);
reset role;

select ok(
  not exists (
    select 1
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'public'
      and p.proname = 'create_story'
      and 'p_person_id' = any(coalesce(p.proargnames, array[]::text[]))
  ),
  'story creation RPC has no client-supplied owner parameter'
);

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"22222222-2222-2222-2222-222222222222","role":"authenticated"}',
  true
);

select is(
  (select count(*) from public.people_stories
   where person_id = '11111111-1111-1111-1111-111111111111'),
  0::bigint,
  'unrelated user cannot read another user story row directly'
);
select throws_ok(
  $$ update public.people_stories set caption = 'hacked'
     where person_id = '11111111-1111-1111-1111-111111111111' $$,
  '42501', null,
  'unrelated user cannot update another user story'
);
select throws_ok(
  $$ delete from public.people_stories
     where person_id = '11111111-1111-1111-1111-111111111111' $$,
  '42501', null,
  'unrelated user cannot delete another user story'
);
select is(
  (select count(*) from public.get_active_stories_for_person(
     '11111111-1111-1111-1111-111111111111'
   )),
  1::bigint,
  'active story is available through the bounded feed RPC'
);
select ok(
  (select media_path = '11111111-1111-1111-1111-111111111111/active.jpg'
      and like_count = 0
      and liked_by_me = false
   from public.get_active_stories_for_person(
     '11111111-1111-1111-1111-111111111111'
   )),
  'story feed returns safe story fields and server-derived counts'
);
select is(
  (select count(*) from public.get_active_stories_for_person(
     '11111111-1111-1111-1111-111111111111', 1
   )),
  1::bigint,
  'story feed limit is applied'
);

-- =========================================================
-- Presence, consent, and privacy events
-- =========================================================

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"11111111-1111-1111-1111-111111111111","role":"authenticated"}',
  true
);

select throws_ok(
  $$ select * from public.update_my_presence(true, true, 30.0, 31.0) $$,
  '42501', null,
  'live presence requires location consent'
);
select lives_ok(
  $$ select * from public.record_consent_decision('LIVE_LOCATION', true) $$,
  'user can record a consent decision through the server RPC'
);
select is(
  (select count(*) from public.consent
   where user_id = '11111111-1111-1111-1111-111111111111'
     and type = 'LIVE_LOCATION'
     and granted = true),
  1::bigint,
  'consent decision is stored for the authenticated user'
);
select is(
  (select consent_action from public.privacy_event
   where account_id = '11111111-1111-1111-1111-111111111111'
     and type = 'CONSENT_DECISION'
   order by occurred_at desc
   limit 1),
  'OPT_IN',
  'consent decision appends a privacy event with opt-in action'
);
select throws_ok(
  $$ insert into public.consent (user_id, type, granted)
     values ('11111111-1111-1111-1111-111111111111', 'LIVE_LOCATION', true) $$,
  '42501', null,
  'client cannot insert consent rows directly'
);
select throws_ok(
  $$ insert into public.privacy_event (account_id, type)
     values ('11111111-1111-1111-1111-111111111111', 'POST_ACTIVATED') $$,
  '42501', null,
  'client cannot append privacy events directly'
);
select throws_ok(
  $$ update public.privacy_event set type = 'POST_EXPIRED'
     where account_id = '11111111-1111-1111-1111-111111111111' $$,
  '42501', null,
  'privacy events are append-only for clients'
);
select throws_ok(
  $$ delete from public.privacy_event
     where account_id = '11111111-1111-1111-1111-111111111111' $$,
  '42501', null,
  'privacy events cannot be deleted by clients'
);

select lives_ok(
  $$ select * from public.update_my_presence(true, true, 30.0, 31.0) $$,
  'consented user can publish live presence while app is open and visible'
);
select ok(
  (select app_open = true
      and visible = true
      and location is not null
      and last_seen <= now()
   from public.person_presence
   where person_id = '11111111-1111-1111-1111-111111111111'),
  'presence stores server timestamps and live location'
);
select is(
  (select consent_action from public.privacy_event
   where account_id = '11111111-1111-1111-1111-111111111111'
     and type = 'VISIBILITY_CHANGE'
   order by occurred_at desc
   limit 1),
  'OPT_IN',
  'visibility change appends a privacy event'
);
select throws_ok(
  $$ insert into public.person_presence (person_id, app_open, visible)
     values ('11111111-1111-1111-1111-111111111111', true, true) $$,
  '42501', null,
  'client cannot insert presence rows directly'
);
select throws_ok(
  $$ update public.person_presence
     set last_seen = now() + interval '1 day', app_open = true
     where person_id = '11111111-1111-1111-1111-111111111111' $$,
  '42501', null,
  'client cannot forge presence timestamps or app-open state directly'
);
select throws_ok(
  $$ select * from public.update_my_presence(false, true, 30.1, 31.1) $$,
  '22023', null,
  'location streaming is rejected while app is closed'
);
select throws_ok(
  $$ select * from public.update_my_presence(true, true, null, null) $$,
  '22023', null,
  'live visible presence requires coordinates'
);
select lives_ok(
  $$ select * from public.record_consent_decision('LIVE_LOCATION', false) $$,
  'user can withdraw consent'
);
select throws_ok(
  $$ select * from public.update_my_presence(true, true, 30.0, 31.0) $$,
  '42501', null,
  'withdrawn consent blocks further live presence updates'
);
select lives_ok(
  $$ select * from public.update_my_presence(false, false) $$,
  'user can hide presence without sharing coordinates'
);
select is(
  (select consent_action from public.privacy_event
   where account_id = '11111111-1111-1111-1111-111111111111'
     and type = 'VISIBILITY_CHANGE'
   order by occurred_at desc
   limit 1),
  'OPT_OUT',
  'hiding presence appends an opt-out visibility privacy event'
);
select lives_ok(
  $$ select * from public.record_consent_decision('LIVE_LOCATION', true) $$,
  'user can re-grant location consent'
);
select lives_ok(
  $$ select * from public.update_my_presence(true, true, 30.0, 31.0) $$,
  'presence can resume after consent is re-granted'
);
reset role;

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"22222222-2222-2222-2222-222222222222","role":"authenticated"}',
  true
);
select is(
  (select count(*) from public.privacy_event
   where account_id = '11111111-1111-1111-1111-111111111111'),
  0::bigint,
  'privacy events are readable only by their owner'
);
select is(
  (select count(*) from public.consent
   where user_id = '11111111-1111-1111-1111-111111111111'),
  0::bigint,
  'consent rows are readable only by their owner'
);
select throws_ok(
  $$ select * from public.update_my_presence(true, true, 30.0, 31.0) $$,
  '42501', null,
  'another user cannot use presence RPC without own consent'
);
reset role;

-- =========================================================
-- Follows, likes, story views, and no financial side effects
-- =========================================================

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"22222222-2222-2222-2222-222222222222","role":"authenticated"}',
  true
);

select lives_ok(
  $$ insert into public.follows (follower_id, followed_id)
     values (
       '22222222-2222-2222-2222-222222222222',
       '11111111-1111-1111-1111-111111111111'
     ) $$,
  'authenticated user can follow another person'
);
select lives_ok(
  $$ insert into public.follows (follower_id, followed_id)
     values (
       '22222222-2222-2222-2222-222222222222',
       '11111111-1111-1111-1111-111111111111'
     )
     on conflict (follower_id, followed_id) do nothing $$,
  'duplicate follow is idempotent through the unique pair'
);
select is(
  (select count(*) from public.follows
   where follower_id = '22222222-2222-2222-2222-222222222222'
     and followed_id = '11111111-1111-1111-1111-111111111111'),
  1::bigint,
  'follow relationship is stored once'
);
select throws_ok(
  $$ insert into public.follows (follower_id, followed_id)
     values (
       '22222222-2222-2222-2222-222222222222',
       '22222222-2222-2222-2222-222222222222'
     ) $$,
  '23514', null,
  'self-follow is rejected'
);
select throws_ok(
  $$ insert into public.follows (follower_id, followed_id)
     values (
       '11111111-1111-1111-1111-111111111111',
       '33333333-3333-3333-3333-333333333333'
     ) $$,
  '42501', null,
  'user cannot follow as another user'
);
select throws_ok(
  $$ update public.follows set followed_id = '33333333-3333-3333-3333-333333333333'
     where follower_id = '22222222-2222-2222-2222-222222222222' $$,
  '42501', null,
  'follows cannot be updated'
);

select lives_ok(
  $$ insert into public.likes (story_id, user_id)
     values (
       tests.recon_story_id(
         '11111111-1111-1111-1111-111111111111',
         '11111111-1111-1111-1111-111111111111/active.jpg'
       ),
       '22222222-2222-2222-2222-222222222222'
     ) $$,
  'user can like an active story'
);
select lives_ok(
  $$ insert into public.likes (story_id, user_id)
     values (
       tests.recon_story_id(
         '11111111-1111-1111-1111-111111111111',
         '11111111-1111-1111-1111-111111111111/active.jpg'
       ),
       '22222222-2222-2222-2222-222222222222'
     )
     on conflict (story_id, user_id) do nothing $$,
  'duplicate like is idempotent through the unique pair'
);
select is(
  (select count(*) from public.likes
   where story_id = tests.recon_story_id(
       '11111111-1111-1111-1111-111111111111',
       '11111111-1111-1111-1111-111111111111/active.jpg'
     )
     and user_id = '22222222-2222-2222-2222-222222222222'),
  1::bigint,
  'like relationship is stored once'
);
select throws_ok(
  $$ insert into public.likes (story_id, user_id)
     values (
       tests.recon_story_id(
         '11111111-1111-1111-1111-111111111111',
         '11111111-1111-1111-1111-111111111111/active.jpg'
       ),
       '11111111-1111-1111-1111-111111111111'
     ) $$,
  '42501', null,
  'user cannot like as another user'
);
select is(
  public.get_story_like_count(
    tests.recon_story_id(
      '11111111-1111-1111-1111-111111111111',
      '11111111-1111-1111-1111-111111111111/active.jpg'
    )
  ),
  1::bigint,
  'aggregate like count is exposed through the safe RPC'
);
select is(
  (select like_count from public.story_like_counts
   where story_id = tests.recon_story_id(
       '11111111-1111-1111-1111-111111111111',
       '11111111-1111-1111-1111-111111111111/active.jpg'
     )),
  1::bigint,
  'aggregate like count view reports active-story likes'
);
select throws_ok(
  $$ update public.likes set user_id = '33333333-3333-3333-3333-333333333333'
     where user_id = '22222222-2222-2222-2222-222222222222' $$,
  '42501', null,
  'likes cannot be updated'
);

select lives_ok(
  $$ insert into public.story_views (story_id, user_id)
     values (
       tests.recon_story_id(
         '11111111-1111-1111-1111-111111111111',
         '11111111-1111-1111-1111-111111111111/active.jpg'
       ),
       '22222222-2222-2222-2222-222222222222'
     )
     on conflict (story_id, user_id) do nothing $$,
  'user can record a story view on an active story'
);
select is(
  (select count(*) from public.story_views
   where story_id = tests.recon_story_id(
       '11111111-1111-1111-1111-111111111111',
       '11111111-1111-1111-1111-111111111111/active.jpg'
     )
     and user_id = '22222222-2222-2222-2222-222222222222'),
  1::bigint,
  'story view is stored once'
);
select throws_ok(
  $$ insert into public.story_views (story_id, user_id, created_at)
     values (
       tests.recon_story_id(
         '11111111-1111-1111-1111-111111111111',
         '11111111-1111-1111-1111-111111111111/active.jpg'
       ),
       '33333333-3333-3333-3333-333333333333',
       now() - interval '5 days'
     ) $$,
  '42501', null,
  'client cannot set story view timestamp'
);
reset role;

select is(
  (select count(*) from public.likes
   where story_id = tests.recon_story_id(
       '11111111-1111-1111-1111-111111111111',
       '11111111-1111-1111-1111-111111111111/active.jpg'
     )),
  1::bigint,
  'seeded like exists before cross-user checks'
);

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"11111111-1111-1111-1111-111111111111","role":"authenticated"}',
  true
);
select is(
  (select count(*) from public.likes
   where story_id = tests.recon_story_id(
       '11111111-1111-1111-1111-111111111111',
       '11111111-1111-1111-1111-111111111111/active.jpg'
     )),
  0::bigint,
  'raw like rows are not public to other users'
);
select is(
  (select count(*) from public.follows
   where follower_id = '22222222-2222-2222-2222-222222222222'
     and followed_id = '11111111-1111-1111-1111-111111111111'),
  1::bigint,
  'followed person can see the follow relationship'
);
select is(
  (select count(*) from public.story_views
   where story_id = tests.recon_story_id(
       '11111111-1111-1111-1111-111111111111',
       '11111111-1111-1111-1111-111111111111/active.jpg'
     )),
  1::bigint,
  'story owner can see views of own story'
);
reset role;

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"33333333-3333-3333-3333-333333333333","role":"authenticated"}',
  true
);
select is(
  (select count(*) from public.follows
   where follower_id = '22222222-2222-2222-2222-222222222222'
     and followed_id = '11111111-1111-1111-1111-111111111111'),
  0::bigint,
  'follows are visible only to the two people'
);
select is(
  (select count(*) from public.story_views
   where story_id = tests.recon_story_id(
       '11111111-1111-1111-1111-111111111111',
       '11111111-1111-1111-1111-111111111111/active.jpg'
     )),
  0::bigint,
  'story views are not readable by an unrelated user'
);
with removed as (
  delete from public.likes
  where story_id = tests.recon_story_id(
      '11111111-1111-1111-1111-111111111111',
      '11111111-1111-1111-1111-111111111111/active.jpg'
    )
    and user_id = '22222222-2222-2222-2222-222222222222'
  returning 1
)
select is(
  (select count(*) from removed),
  0::bigint,
  'unrelated user cannot remove another user like'
);
with removed as (
  delete from public.follows
  where follower_id = '22222222-2222-2222-2222-222222222222'
    and followed_id = '11111111-1111-1111-1111-111111111111'
  returning 1
)
select is(
  (select count(*) from removed),
  0::bigint,
  'unrelated user cannot remove another user follow'
);
reset role;

-- =========================================================
-- Private story media storage
-- =========================================================

insert into storage.objects (bucket_id, name)
values
  (
    'story-media',
    '11111111-1111-1111-1111-111111111111/active.jpg'
  ),
  (
    'story-media',
    '11111111-1111-1111-1111-111111111111/private-unreferenced.jpg'
  );

select ok(
  (select public = false from storage.buckets where id = 'story-media'),
  'story media bucket is private'
);
select is(
  (select file_size_limit from storage.buckets where id = 'story-media'),
  10485760::bigint,
  'story media bucket enforces the upload size limit'
);
select ok(
  (select 'image/jpeg' = any(allowed_mime_types)
   from storage.buckets where id = 'story-media'),
  'story media bucket restricts allowed MIME types'
);

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"22222222-2222-2222-2222-222222222222","role":"authenticated"}',
  true
);
select is(
  (select count(*) from storage.objects
   where bucket_id = 'story-media'
     and name = '11111111-1111-1111-1111-111111111111/active.jpg'),
  1::bigint,
  'active story media is readable through Storage policy'
);
select is(
  (select count(*) from storage.objects
   where bucket_id = 'story-media'
     and name = '11111111-1111-1111-1111-111111111111/private-unreferenced.jpg'),
  0::bigint,
  'unrelated user cannot read private media not attached to an active story'
);
select throws_ok(
  $$ insert into storage.objects (bucket_id, name)
     values (
       'story-media',
       '11111111-1111-1111-1111-111111111111/evil.jpg'
     ) $$,
  '42501', null,
  'user cannot upload into another user story media folder'
);
reset role;

-- =========================================================
-- Database-time expiry and private media exclusion
-- =========================================================

update public.people_stories
set created_at = now() - interval '25 hours',
    active_at = now() - interval '25 hours',
    expires_at = now() - interval '1 second'
where person_id = '11111111-1111-1111-1111-111111111111'
  and media = '11111111-1111-1111-1111-111111111111/active.jpg';

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"33333333-3333-3333-3333-333333333333","role":"authenticated"}',
  true
);
select is(
  (select count(*) from public.get_active_stories_for_person(
     '11111111-1111-1111-1111-111111111111'
   )),
  0::bigint,
  'expired story is excluded from the active story feed by database time'
);
select is(
  public.get_story_like_count(
    tests.recon_story_id(
      '11111111-1111-1111-1111-111111111111',
      '11111111-1111-1111-1111-111111111111/active.jpg'
    )
  ),
  0::bigint,
  'like count is zero for expired story'
);
select is(
  (select count(*) from public.story_like_counts
   where story_id = tests.recon_story_id(
       '11111111-1111-1111-1111-111111111111',
       '11111111-1111-1111-1111-111111111111/active.jpg'
     )),
  0::bigint,
  'aggregate like count view excludes expired story'
);
select is(
  (select count(*) from storage.objects
   where bucket_id = 'story-media'
     and name = '11111111-1111-1111-1111-111111111111/active.jpg'),
  0::bigint,
  'expired story media is not readable by an unrelated user'
);
select throws_ok(
  $$ insert into public.likes (story_id, user_id)
     values (
       tests.recon_story_id(
         '11111111-1111-1111-1111-111111111111',
         '11111111-1111-1111-1111-111111111111/active.jpg'
       ),
       '33333333-3333-3333-3333-333333333333'
     ) $$,
  '42501', null,
  'liking an expired story is rejected'
);
reset role;

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"11111111-1111-1111-1111-111111111111","role":"authenticated"}',
  true
);
select is(
  (select count(*) from storage.objects
   where bucket_id = 'story-media'
     and name = '11111111-1111-1111-1111-111111111111/active.jpg'),
  1::bigint,
  'story owner can still read own media object'
);
reset role;

select is(
  public.expire_stories(),
  1,
  'expire_stories records one privacy event for the expired story'
);
select is(
  (select count(*) from public.privacy_event
   where account_id = '11111111-1111-1111-1111-111111111111'
     and type = 'POST_EXPIRED'),
  1::bigint,
  'POST_EXPIRED privacy event is appended for the owner'
);
select is(
  public.expire_stories(),
  0,
  'expire_stories is idempotent after recording expiry'
);

-- =========================================================
-- People viewport, follow persistence, and stale presence
-- =========================================================

update public.person_presence
set location = extensions.st_setsrid(extensions.st_makepoint(31.0, 30.0), 4326)::extensions.geography,
    app_open = true,
    visible = true,
    last_seen = now(),
    updated_at = now()
where person_id = '11111111-1111-1111-1111-111111111111';

insert into public.consent (user_id, type, granted, created_at)
values (
  '33333333-3333-3333-3333-333333333333',
  'LIVE_LOCATION',
  true,
  now()
);

insert into public.person_presence (person_id, location, app_open, visible, last_seen, updated_at)
values (
  '33333333-3333-3333-3333-333333333333',
  extensions.st_setsrid(extensions.st_makepoint(31.01, 30.01), 4326)::extensions.geography,
  true,
  true,
  now() - interval '10 minutes',
  now() - interval '10 minutes'
);

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"33333333-3333-3333-3333-333333333333","role":"authenticated"}',
  true
);
select lives_ok(
  $$ select * from public.create_story(
       '33333333-3333-3333-3333-333333333333/c.jpg',
       'C story',
       false,
       30.02,
       31.02
     ) $$,
  'user can create a located story through the server RPC'
);
select is(
  (select count(*) from public.privacy_event
   where account_id = '33333333-3333-3333-3333-333333333333'
     and type = 'POST_ACTIVATED'),
  1::bigint,
  'located story activation appends a privacy event'
);
reset role;

set local role authenticated;
select set_config(
  'request.jwt.claims',
  '{"sub":"22222222-2222-2222-2222-222222222222","role":"authenticated"}',
  true
);

select is(
  (select count(*) from public.discover_people_in_viewport(30.995, 29.995, 31.005, 30.005)),
  1::bigint,
  'follow persistence keeps a followed person visible without active stories'
);
select ok(
  (select active_story_count = 0
      and is_followed = true
      and abs(latitude - 30.0) < 0.001
      and abs(longitude - 31.0) < 0.001
   from public.discover_people_in_viewport(30.995, 29.995, 31.005, 30.005)),
  'follow persistence uses the last known visible presence with zero active stories'
);
select is(
  (select count(*) from public.discover_people_in_viewport(31.005, 30.005, 31.015, 30.015)),
  0::bigint,
  'stale live presence does not override the active story location or place unrelated people'
);

update public.person_presence
set last_seen = now(), updated_at = now()
where person_id = '33333333-3333-3333-3333-333333333333';

select is(
  (select count(*) from public.discover_people_in_viewport(31.005, 30.005, 31.015, 30.015)),
  1::bigint,
  'fresh consented live presence places a person at the streamed point'
);
select ok(
  (select active_story_count = 1
      and is_followed = false
      and abs(latitude - 30.01) < 0.001
      and abs(longitude - 31.01) < 0.001
   from public.discover_people_in_viewport(31.005, 30.005, 31.015, 30.015)),
  'live presence overrides the story pin with only public-safe bounded fields'
);
select is(
  (select count(*) from public.discover_people_in_viewport(30.9, 29.9, 31.1, 30.2)),
  2::bigint,
  'people viewport returns bounded active-story and followed candidates'
);
select is(
  (select count(*) from public.discover_people_in_viewport(30.9, 29.9, 31.1, 30.2, 0, 1)),
  1::bigint,
  'people viewport enforces the result cap'
);
select is(
  (select count(*) from public.discover_people_in_viewport(30.9, 29.9, 31.1, 30.2, 1, 100)),
  0::bigint,
  'people viewport applies the minimum-likes zoom filter'
);
select throws_ok(
  $$ select * from public.discover_people_in_viewport(31.1, 29.9, 30.9, 30.2) $$,
  '22023', null,
  'people viewport rejects reversed bounds'
);

select set_config(
  'request.jwt.claims',
  '{"sub":"11111111-1111-1111-1111-111111111111","role":"authenticated"}',
  true
);
select lives_ok(
  $$ select * from public.record_consent_decision('LIVE_LOCATION', false) $$,
  'user can withdraw location consent while a persisted presence row exists'
);
select set_config(
  'request.jwt.claims',
  '{"sub":"22222222-2222-2222-2222-222222222222","role":"authenticated"}',
  true
);
select is(
  (select count(*) from public.discover_people_in_viewport(30.995, 29.995, 31.005, 30.005)),
  0::bigint,
  'withdrawn live-location consent hides persisted follow-persistence presence'
);
select set_config(
  'request.jwt.claims',
  '{"sub":"11111111-1111-1111-1111-111111111111","role":"authenticated"}',
  true
);
select lives_ok(
  $$ select * from public.record_consent_decision('LIVE_LOCATION', true) $$,
  'user can re-grant location consent'
);
select set_config(
  'request.jwt.claims',
  '{"sub":"22222222-2222-2222-2222-222222222222","role":"authenticated"}',
  true
);
select is(
  (select count(*) from public.discover_people_in_viewport(30.995, 29.995, 31.005, 30.005)),
  1::bigint,
  're-granted live-location consent restores follow-persistence presence'
);

with removed as (
  delete from public.follows
  where follower_id = '22222222-2222-2222-2222-222222222222'
    and followed_id = '11111111-1111-1111-1111-111111111111'
  returning 1
)
select is(
  (select count(*) from removed),
  1::bigint,
  'follower can unfollow'
);
select is(
  (select count(*) from public.discover_people_in_viewport(30.9, 29.9, 31.1, 30.2)),
  1::bigint,
  'unfollow removes follow-based persistent presence'
);
select ok(
  not exists (
    select 1
    from public.discover_people_in_viewport(30.9, 29.9, 31.1, 30.2)
    where person_id = '11111111-1111-1111-1111-111111111111'
  ),
  'unfollowed person without active stories is no longer visible'
);
reset role;

set local role anon;
select throws_ok(
  $$ select * from public.discover_people_in_viewport(30.9, 29.9, 31.1, 30.2) $$,
  '42501', null,
  'anonymous caller cannot run people viewport discovery'
);
reset role;

-- =========================================================
-- Grants, hardening, and retired-object checks
-- =========================================================

select is(
  (select count(*) from information_schema.columns
   where table_schema = 'public'
     and table_name = 'people_stories'
     and column_name = 'active'),
  0::bigint,
  'legacy client-controlled story active flag is removed'
);

select is(
  (select count(*) from pg_tables
   where schemaname = 'public' and not rowsecurity),
  0::bigint,
  'RLS is enabled on every public table'
);

select is(
  (select count(*) from information_schema.role_table_grants
   where grantee = 'anon' and table_schema = 'public'),
  0::bigint,
  'anonymous role has no table privileges in public'
);

select ok(
  not has_table_privilege('authenticated', 'public.privacy_event', 'insert')
  and not has_table_privilege('authenticated', 'public.privacy_event', 'update')
  and not has_table_privilege('authenticated', 'public.privacy_event', 'delete'),
  'authenticated cannot insert, update, or delete privacy events'
);
select ok(
  not has_table_privilege('authenticated', 'public.consent', 'insert')
  and not has_table_privilege('authenticated', 'public.consent', 'update')
  and not has_table_privilege('authenticated', 'public.consent', 'delete'),
  'authenticated cannot write consent rows directly'
);
select ok(
  not has_column_privilege('authenticated', 'public.profiles', 'role', 'update')
  and not has_column_privilege('authenticated', 'public.profiles', 'verified', 'update')
  and not has_column_privilege('authenticated', 'public.profiles', 'status', 'update'),
  'authenticated cannot update protected profile columns'
);
select ok(
  not has_column_privilege('authenticated', 'public.businesses', 'owner_id', 'update')
  and not has_column_privilege('authenticated', 'public.businesses', 'verified', 'update')
  and not has_column_privilege('authenticated', 'public.businesses', 'status', 'update')
  and not has_column_privilege('authenticated', 'public.businesses', 'visible', 'update'),
  'authenticated cannot update protected business columns'
);
select ok(
  not has_table_privilege('authenticated', 'public.people_stories', 'insert')
  and not has_table_privilege('authenticated', 'public.people_stories', 'update')
  and not has_table_privilege('authenticated', 'public.people_stories', 'delete')
  and not has_table_privilege('authenticated', 'public.person_presence', 'insert')
  and not has_table_privilege('authenticated', 'public.person_presence', 'update')
  and not has_table_privilege('authenticated', 'public.person_presence', 'delete'),
  'client writes to story and presence tables are revoked'
);
select ok(
  not has_table_privilege('authenticated', 'public.catalog_items', 'select')
  and not has_table_privilege('authenticated', 'public.catalog_items', 'insert')
  and not has_table_privilege('authenticated', 'public.catalog_items', 'update')
  and not has_table_privilege('authenticated', 'public.catalog_items', 'delete')
  and not has_table_privilege('authenticated', 'public.activities', 'select')
  and not has_table_privilege('authenticated', 'public.activities', 'insert')
  and not has_table_privilege('authenticated', 'public.activities', 'update')
  and not has_table_privilege('authenticated', 'public.activities', 'delete'),
  'legacy catalog and activity client access is neutralized until reconciled'
);
select is(
  (select count(*) from pg_proc p
   join pg_namespace n on n.oid = p.pronamespace
   where n.nspname = 'public'
     and p.prosecdef
     and not exists (
       select 1
       from unnest(coalesce(p.proconfig, array[]::text[])) cfg
       where cfg like 'search_path=%'
     )),
  0::bigint,
  'all security definer functions pin search_path'
);
select is(
  (select count(*) from pg_proc p
   join pg_namespace n on n.oid = p.pronamespace
   where n.nspname = 'public'
     and p.proname in (
       'create_business_for_current_user',
       'record_consent_decision',
       'discover_businesses_in_viewport',
       'discover_businesses_nearby',
       'create_story',
       'update_my_presence',
       'get_active_stories_for_person',
       'discover_people_in_viewport',
       'get_story_like_count',
       'expire_stories',
       'is_story_active',
       'is_media_of_active_story',
       'is_business_member',
       'is_business_owner',
       'assert_active_account'
     )
     and has_function_privilege('anon', p.oid, 'execute')),
  0::bigint,
  'anonymous role cannot execute reconciled RPCs'
);
select ok(
  has_function_privilege(
    'authenticated',
    'public.create_business_for_current_user(text,text,text,boolean,double precision,double precision,jsonb,jsonb,uuid)',
    'execute'
  )
  and has_function_privilege(
    'authenticated',
    'public.discover_people_in_viewport(double precision,double precision,double precision,double precision,integer,integer)',
    'execute'
  ),
  'authenticated role has execute grants on intended RPCs'
);
select ok(
  not has_function_privilege(
    'authenticated',
    'public.expire_stories()',
    'execute'
  ),
  'story expiry recording is service-role only'
);
select is(
  (select count(*) from pg_tables
   where schemaname = 'public'
     and tablename ~* '(referral|referrer|prepaid|wallet|ledger|payout|withdrawal)'),
  0::bigint,
  'no retired referral, prepaid, wallet, or financial ledger tables exist'
);
select is(
  (select count(*) from pg_proc p
   join pg_namespace n on n.oid = p.pronamespace
   where n.nspname = 'public'
     and p.proname ~* '(referral|referrer|prepaid|wallet|ledger|payout|withdrawal)'),
  0::bigint,
  'no retired referral, prepaid, wallet, or financial ledger functions exist'
);
select is(
  (select count(*) from pg_trigger
   where tgrelid in (
     'public.follows'::regclass,
     'public.likes'::regclass,
     'public.story_views'::regclass
   )
   and not tgisinternal),
  0::bigint,
  'social tables have no side-effect triggers that could write financial state'
);

select * from finish();
rollback;
```

Run the repository's SQL test command (for example, `supabase test db` when pgTAP is configured). If it is not configured yet, establish the smallest working test runner before continuing; do not rely on manual Studio clicks as proof.

### 6.8 Rebuild, regenerate types, verify, and commit

From the `aura` root, with local Supabase running:

```powershell
supabase db reset
pnpm db:types
supabase test db
pnpm check
```

(`supabase test db` is the example command when pgTAP/SQL tests are configured; use the repository's equivalent if different.)

Confirm that:

- the local database rebuilds from the reviewed migrations with no manual edits;
- generated types match the reconciled schema;
- all SQL/RLS tests pass;
- the consumer app still starts with `pnpm dev:consumer`;
- no secret, service-role key, or privileged function credential is present in client files or generated types;
- `git diff` contains only intended migration, test, type, and decision-record changes.

Commit each migration/checkpoint separately with a focused message. If a test fails, add a forward migration or test fix; do not rely on manual local database state.

## 7. Exit criteria

This phase is complete only when all of the following are true:

- The existing migration baseline is inventoried; the Phase 7.4 starter is classified as historical/non-deployable and is not extended as a feature schema.
- The reconciliation ADR records the authoritative mapping, migration split, deferred financial scope, and disposition of legacy objects.
- Reviewed forward migrations provide the reconciled profile/auth, business/ownership, bounded discovery, and people/privacy foundation needed by Phase 7.5.
- RLS is enabled for every client-accessible table, explicit grants are least-privilege, and protected fields cannot be changed by clients.
- SQL/pgTAP-style tests pass for anonymous access, two unrelated users, cross-business access, ownership, role/verification protection, database-time story expiry, private media, presence/consent, social idempotency, and non-financial behavior.
- No retired referrer/prepaid/wallet/referral object or Stage-2 feature exists in the reconciled baseline.
- No Decision #214 expansion table (games, events, Date, C2C, jobs, entitlements) exists in this baseline; expansion schema arrives only via later forward migrations under Phase 5.1 §14A.
- `supabase db reset`, `pnpm db:types`, SQL tests, and `pnpm check` pass; the consumer app starts; no privileged key is exposed to a client.
- The baseline is committed before Phase 7.5 feature queries begin.

## 8. Handoff to Phase 7.5

Phase 7.5 Checkpoint 0 is the handoff verification for this phase. After this phase passes, run the Checkpoint 0 commands in Phase 7.5, confirm the same baseline, and proceed to Slice 1. If Phase 7.5 discovers a missing schema or authorization rule, add a new forward migration with tests under the rules in this phase; never patch around it in the client and never return to the historical Phase 7.4 starter as the feature schema.
