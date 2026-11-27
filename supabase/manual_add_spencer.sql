-- =====================================================================
-- Mo + Mileage  |  One-off: add Spencer's 80 km from the Movember app
-- Paste into Supabase > SQL Editor > New query > Run. Run it ONCE.
-- The organizer approves it in the same step, so it counts right away.
-- =====================================================================

-- 1. Check this returns exactly one row (Spencer). If not, stop and tell Claude.
select id, display_name from public.profiles where display_name ilike 'Spencer%';

-- 2. Add the entry. The site's guard trigger only allows logging as yourself,
--    so it is switched off for this one insert and straight back on.
alter table public.activities disable trigger activities_guard;

insert into public.activities
  (user_id, activity_date, kind, distance_km, duration_min, proof_url, note, cleared)
select id, date '2026-11-18', 'run', 80, 480,
       'https://ca.movember.com/team/2508769',
       '80 km total from the Movember app, added by the organizer',
       true
  from public.profiles
 where display_name ilike 'Spencer%';

alter table public.activities enable trigger activities_guard;

-- 3. Confirm: should show Spencer with 80 km.
select display_name, km_points from public.leaderboard where display_name ilike 'Spencer%';
