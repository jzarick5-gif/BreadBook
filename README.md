# BreadBook
A simple searchable and sortable bread recipe dashboard.

## Supabase keepalive

The GitHub Actions workflow `.github/workflows/supabase-keepalive.yml` sends one small, read-only request to the `recipes` table each Monday at 06:23 UTC. To enable it, add these repository variables under **Settings → Secrets and variables → Actions → Variables**:

- `SUPABASE_URL`: the project URL (for example, `https://your-project.supabase.co`)
- `SUPABASE_PUBLISHABLE_KEY`: the project's publishable/anon key. Do not use a `service_role` or secret key.

The workflow can also be run manually from the Actions tab. Scheduled GitHub Actions runs can be delayed or skipped, so a weekly schedule cannot guarantee that Supabase will never pause the project.

## Multiple recipe photos

The original recipe photo stays in `recipes.photo`. Additional bake photos are stored as separate rows in `recipe_photos`, each linked to a recipe. To enable them, run `supabase/migrations/20261213_add_recipe_photos.sql` once in the Supabase SQL Editor. Signed-in users can then open a recipe and upload one or more photos; each photo shows its contributor's name.
