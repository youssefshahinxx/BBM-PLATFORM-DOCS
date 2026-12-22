-- Phase 7.4.1 — Auth & Business Schema Foundation
-- Clean-baseline reference migration for the separate Aura application repo.
-- Do not apply unchanged over existing/legacy tables or shared data.
-- See Phase 7.4.1 for migration-history, RLS test, and rollout instructions.

create schema if not exists extensions;
create extension if not exists postgis with schema extensions;
grant usage on schema extensions to authenticated;

-- Keep profile fields separate from authorization roles.
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  avatar_path text,
  locale text not null default 'en'
    check (locale in ('en', 'ar')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint profiles_display_name_length
    check (
      display_name is null
      or (
        char_length(display_name) between 1 and 80
        and display_name = btrim(display_name)
      )
    ),
  constraint profiles_avatar_path_length
    check (avatar_path is null or char_length(avatar_path) <= 512)
);

alter table public.profiles enable row level security;

revoke all on table public.profiles from anon, authenticated;
grant select on table public.profiles to authenticated;
grant update (display_name, avatar_path, locale)
  on table public.profiles to authenticated;

create policy profiles_select_self
  on public.profiles
  for select
  to authenticated
  using (id = (select auth.uid()));

create policy profiles_update_self
  on public.profiles
  for update
  to authenticated
  using (id = (select auth.uid()))
  with check (id = (select auth.uid()));

create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at := pg_catalog.now();
  return new;
end;
$$;

create trigger profiles_set_updated_at
  before update on public.profiles
  for each row
  execute function public.set_updated_at();

-- Auth metadata is untrusted. Only copy a bounded display name; never copy
-- role, verification, ownership, or authorization values from user metadata.
create or replace function public.handle_new_auth_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_display_name text;
begin
  v_display_name :=
    nullif(pg_catalog.btrim(new.raw_user_meta_data ->> 'display_name'), '');

  if v_display_name is null and new.email is not null then
    v_display_name :=
      nullif(pg_catalog.split_part(new.email, '@', 1), '');
  end if;

  if v_display_name is not null then
    v_display_name := pg_catalog.left(v_display_name, 80);
  end if;

  insert into public.profiles (id, display_name)
  values (new.id, v_display_name)
  on conflict (id) do nothing;

  return new;
end;
$$;

revoke all on function public.handle_new_auth_user() from public, anon, authenticated;

create trigger on_auth_user_created
  after insert on auth.users
  for each row
  execute function public.handle_new_auth_user();

create table public.businesses (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete restrict,
  creation_request_id uuid not null,
  name text not null,
  category text not null
    check (category in (
      'C1', 'C2', 'C3', 'C4', 'C5', 'C6',
      'C7', 'C8', 'C9', 'C10', 'C11'
    )),
  location extensions.geography(point, 4326),
  visible boolean not null default false,
  verified boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint businesses_name_length
    check (
      char_length(name) between 1 and 120
      and name = btrim(name)
    ),
  constraint businesses_owner_request_unique
    unique (owner_id, creation_request_id)
);

create index businesses_location_gix
  on public.businesses using gist (location);

create index businesses_owner_created_idx
  on public.businesses (owner_id, created_at desc);

alter table public.businesses enable row level security;

-- The owner is businesses.owner_id. This table is only for staff/admin
-- memberships; client-side membership writes are intentionally not granted.
create table public.business_members (
  business_id uuid not null
    references public.businesses(id) on delete cascade,
  user_id uuid not null
    references auth.users(id) on delete cascade,
  role text not null
    check (role in ('staff', 'admin')),
  created_at timestamptz not null default now(),
  primary key (business_id, user_id)
);

create index business_members_user_idx
  on public.business_members (user_id, business_id);

alter table public.business_members enable row level security;

revoke all on table public.business_members from anon, authenticated;
grant select on table public.business_members to authenticated;

create policy business_members_select_self
  on public.business_members
  for select
  to authenticated
  using (user_id = (select auth.uid()));

revoke all on table public.businesses from anon, authenticated;
grant select on table public.businesses to authenticated;
grant update (name, category, location)
  on table public.businesses to authenticated;

create policy businesses_owner_or_member_select
  on public.businesses
  for select
  to authenticated
  using (
    owner_id = (select auth.uid())
    or exists (
      select 1
      from public.business_members as bm
      where bm.business_id = businesses.id
        and bm.user_id = (select auth.uid())
    )
  );

create policy businesses_owner_update
  on public.businesses
  for update
  to authenticated
  using (owner_id = (select auth.uid()))
  with check (owner_id = (select auth.uid()));

create trigger businesses_set_updated_at
  before update on public.businesses
  for each row
  execute function public.set_updated_at();

-- The create function derives ownership from the verified JWT, validates
-- inputs, sets the initial business to private/unverified, and is idempotent
-- for a given owner/request UUID.
create or replace function public.create_business_for_current_user(
  p_request_id uuid,
  p_name text,
  p_category text,
  p_latitude double precision default null,
  p_longitude double precision default null
)
returns public.businesses
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_owner_id uuid;
  v_name text;
  v_location extensions.geography(point, 4326);
  v_business public.businesses%rowtype;
begin
  v_owner_id := auth.uid();

  if v_owner_id is null then
    raise exception using
      errcode = '42501',
      message = 'Authentication is required';
  end if;

  if p_request_id is null then
    raise exception using
      errcode = '22023',
      message = 'A request UUID is required';
  end if;

  v_name := pg_catalog.btrim(p_name);
  if v_name is null or pg_catalog.char_length(v_name) not between 1 and 120 then
    raise exception using
      errcode = '22023',
      message = 'Business name must contain 1 to 120 characters';
  end if;

  if p_category is null or p_category not in (
    'C1', 'C2', 'C3', 'C4', 'C5', 'C6',
    'C7', 'C8', 'C9', 'C10', 'C11'
  ) then
    raise exception using
      errcode = '22023',
      message = 'Category must be one of C1 through C11';
  end if;

  if (p_latitude is null) <> (p_longitude is null) then
    raise exception using
      errcode = '22023',
      message = 'Latitude and longitude must both be supplied or both be null';
  end if;

  if p_latitude is not null
    and (p_latitude < -90 or p_latitude > 90
      or p_longitude < -180 or p_longitude > 180) then
    raise exception using
      errcode = '22023',
      message = 'Coordinates are outside valid latitude/longitude ranges';
  end if;

  if p_latitude is not null then
    v_location :=
      extensions.st_setsrid(
        extensions.st_makepoint(p_longitude, p_latitude),
        4326
      )::extensions.geography;
  end if;

  insert into public.businesses (
    owner_id,
    creation_request_id,
    name,
    category,
    location,
    visible,
    verified
  )
  values (
    v_owner_id,
    p_request_id,
    v_name,
    p_category,
    v_location,
    false,
    false
  )
  on conflict (owner_id, creation_request_id) do nothing
  returning * into v_business;

  if not found then
    select b.*
    into v_business
    from public.businesses as b
    where b.owner_id = v_owner_id
      and b.creation_request_id = p_request_id;

    if not found then
      raise exception using
        errcode = '40001',
        message = 'Business creation could not be resolved; retry with the same request UUID';
    end if;

    if v_business.name is distinct from v_name
      or v_business.category is distinct from p_category
      or (v_business.location is null) <> (v_location is null)
      or (
        v_location is not null
        and not extensions.st_equals(v_business.location, v_location)
      ) then
      raise exception using
        errcode = '22023',
        message = 'Request UUID was already used with different business details';
    end if;
  end if;

  return v_business;
end;
$$;

revoke all on function public.create_business_for_current_user(
  uuid, text, text, double precision, double precision
) from public, anon, authenticated;

grant execute on function public.create_business_for_current_user(
  uuid, text, text, double precision, double precision
) to authenticated;
