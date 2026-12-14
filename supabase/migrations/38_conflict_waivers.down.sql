-- 38_conflict_waivers.down.sql — backout for 38_conflict_waivers.sql
-- (NOT APPLIED — standby; repo-side only like its up)
-- Clean inverse: drop the slice's RPCs first (so no definer function is
-- left pointing at a missing table), then the table. Indexes, inline
-- CHECKs, and the read policy die with the table. The consolidated
-- rpc/_down.sql drop list is maintained separately; the drops here are
-- idempotent, so running both orders is safe.

begin;

drop function if exists public.list_conflict_waivers(uuid, int, int);
drop function if exists public.create_conflict_waiver(uuid, text, text, text, text, boolean);
drop function if exists public.decide_conflict_waiver(uuid, boolean);

drop table if exists public.conflict_waivers;

commit;
