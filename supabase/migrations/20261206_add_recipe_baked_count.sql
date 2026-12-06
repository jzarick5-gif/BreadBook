-- Add a running "baked" counter for published recipes.
-- Run this migration once in the Supabase SQL Editor.

alter table public.recipes
    add column if not exists baked_count integer not null default 0
    constraint recipes_baked_count_nonnegative check (baked_count >= 0);

create or replace function public.mark_recipe_baked(p_recipe_id bigint)
returns integer
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
    updated_count integer;
begin
    update public.recipes
    set baked_count = baked_count + 1
    where id = p_recipe_id
    returning baked_count into updated_count;

    if updated_count is null then
        raise exception 'Recipe not found';
    end if;

    return updated_count;
end;
$$;

revoke all on function public.mark_recipe_baked(bigint) from public;
grant execute on function public.mark_recipe_baked(bigint) to anon, authenticated;
