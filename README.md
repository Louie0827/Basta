# BASTA — A Pixel Adventure

A browser-based pixel adventure game. The original single-file game has been prepared as a Vite project so it can be deployed to Vercel and optionally use Supabase Google authentication and cloud world saves.

## Included improvements

- A visible placement/mining target with a highlighted outline around trees as well as blocks.
- A minimap showing the player's current position and both guardian shrine locations.
- A Creative Mode option when creating a world: flight, invulnerability, and a large supply of the starting inventory.
- A first pass at an underground aquifer visual and safer tree anchoring to the surface tile.
- Responsive layout and the existing canvas scaling retained.
- Optional Google sign-in through Supabase; worlds continue to save locally when cloud credentials are not configured.

## Run locally

1. Install Node.js 20.19+ or 22.12+.
2. In this folder run `npm install`.
3. Run `npm run dev` and open the local URL printed by Vite.
4. To test only local saves, no Supabase setup is required.

## Enable Google sign-in and cloud saves

1. Create a project at [Supabase](https://supabase.com/).
2. In the Supabase SQL Editor, run `supabase/schema.sql`.
3. In Supabase Authentication → Providers, enable Google and enter the Google OAuth Client ID and Client Secret from Google Cloud Console.
4. In Google Cloud Console, add the Supabase callback URL shown in the Supabase Google provider settings as an authorized redirect URI.
5. In Supabase Authentication → URL Configuration, add your local Vite URL (for example `http://localhost:5173`) and your deployed Vercel URL to the allowed redirect URLs.
6. Copy `.env.example` to `.env.local`, then fill in your Supabase Project URL and publishable/anon key. Never put a Supabase service-role key in frontend environment variables.
7. Restart Vite after changing `.env.local`.
8. In Vercel → Project → Settings → Environment Variables, add `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`, then redeploy.

Google OAuth setup is not complete until you create the Google OAuth credentials and enter the Supabase project values. Those credentials belong to your own Google/Supabase projects and cannot be generated inside this codebase.

## Deploy to Vercel

1. Push this folder to a GitHub repository.
2. Import the repository in Vercel.
3. Keep the build command as `npm run build` and output directory as `dist` (also configured in `vercel.json`).
4. Add the two Vite Supabase environment variables if cloud accounts are enabled.
5. Deploy, then add the final Vercel domain to Supabase's allowed redirect URLs.

## Save behavior

- Signed-out players use browser local storage and can still export/import `.basta.json` backups.
- Signed-in players additionally sync worlds to the `world_saves` table in Supabase.
- Row Level Security ensures each account can only read or change its own rows.

## Current scope / next development pass

The game still uses its original generated world dimensions and original guardian encounters. The minimap and aquifer are visual additions; the aquifer is not yet a swim-capable water simulation. The requested Marvel-inspired bosses, their complete power/weapon systems, expanded food recipes, teleport-shrine fast travel, and a larger procedural world need a dedicated content/gameplay pass rather than being represented as finished features here.
