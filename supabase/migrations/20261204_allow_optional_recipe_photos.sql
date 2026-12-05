-- Allow recipes and pending submissions to omit a photo.
-- Run in the Supabase SQL Editor if either column currently has NOT NULL.

alter table public.recipes
    alter column photo drop not null;

alter table public.recipe_submissions
    alter column photo_url drop not null;
