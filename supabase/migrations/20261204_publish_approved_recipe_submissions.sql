-- Publish a recipe automatically when its submission is marked approved.
-- Run this migration once in the Supabase SQL Editor.
-- The photo is optional: recipe_submissions.photo_url is copied to
-- recipes.photo and may be NULL.

create or replace function public.publish_approved_recipe_submission()
returns trigger
language plpgsql
security definer
set search_path = public, pg_temp
as $$
begin
    if tg_op = 'INSERT' then
        if new.status = 'approved' then
            insert into public.recipes (
                author,
                name,
                category,
                proofing_time_hours,
                flour_g,
                water_g,
                yield,
                ingredients,
                notes,
                photo
            ) values (
                new.author,
                new.name,
                new.category,
                new.proofing_time_hours,
                new.flour_g,
                new.water_g,
                new.yield,
                new.ingredients,
                new.notes,
                new.photo_url
            );
        end if;
    elsif new.status = 'approved' and old.status is distinct from 'approved' then
        insert into public.recipes (
            author,
            name,
            category,
            proofing_time_hours,
            flour_g,
            water_g,
            yield,
            ingredients,
            notes,
            photo
        ) values (
            new.author,
            new.name,
            new.category,
            new.proofing_time_hours,
            new.flour_g,
            new.water_g,
            new.yield,
            new.ingredients,
            new.notes,
            new.photo_url
        );
    end if;

    return new;
end;
$$;

drop trigger if exists publish_approved_recipe_submission
on public.recipe_submissions;

create trigger publish_approved_recipe_submission
after insert or update of status on public.recipe_submissions
for each row
execute function public.publish_approved_recipe_submission();
