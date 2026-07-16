# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

The Astro source for curtisapple.com — a personal writing site (essays/fiction blog + guestbook). Server-rendered via `@astrojs/node` in standalone mode (not static output), because the guestbook page needs POST handling and SQLite reads/writes at request time.

## Commands

```sh
npm run dev       # dev server at localhost:4321
npm run build     # production build to ./dist/
npm run preview   # preview the production build locally
npm run astro ...  # raw Astro CLI, e.g. `npm run astro check` for type-checking
```

There is no test suite or lint script configured. `playwright` is a devDependency but there are no specs using it yet.

## Architecture

**Rendering mode**: the site is *not* fully static. `astro.config.mjs` sets the `node` adapter in `standalone` mode, and `src/pages/guestbook.astro` sets `export const prerender = false` so it runs per-request (needed for form POST + live DB reads). Every other page prerenders normally.

**Content collections**: blog posts are Markdown files in `src/content/blog/`, loaded via the `glob` loader and validated by the zod schema in `src/content.config.ts` (`title`, `date`, `tag?`, `excerpt?`, `draft?`). `src/pages/writing/[slug].astro` generates one static route per post via `getStaticPaths`/`getCollection('blog')`; `src/pages/writing.astro` lists them grouped by year. Post rendering goes through `src/layouts/Post.astro`, which owns the `.prose` typography styles applied to rendered Markdown content — most Markdown styling should be added there, not duplicated per-page. `src/content/blog/template` is a frontmatter-only template file for starting new posts, not a real post.

**Guestbook**: `src/lib/db.ts` opens a `better-sqlite3` connection (`guestbook.db` at the repo root by default, override via `DB_PATH` env var) and creates the `guestbook` table on module load if missing. `src/lib/ratelimit.ts` is an in-memory (non-persistent) rate limiter keyed by IP, 3 submissions per 10-minute window — since it's in-memory, it resets on server restart and won't work correctly across multiple server instances. `src/pages/guestbook.astro` does form validation, rate-limiting, and DB writes inline in the frontmatter script, then redirects on success (`/guestbook?thanks=1`) to avoid re-POST on refresh.

**Layout hierarchy**: `src/layouts/Base.astro` is the real shared shell (imports `global.css`, renders `Nav` + `Footer`, sets page title/description, and inlines a pre-hydration script that reads `localStorage.theme` to avoid a dark/light flash). `src/layouts/Layout.astro` is the original unmodified Astro starter-kit layout and is unused by any page — don't extend it. `src/layouts/Post.astro` wraps `Base` and adds the article header/prose/footer chrome specifically for blog posts.

**Theming**: CSS custom properties are defined in `src/styles/global.css` under `:root` (dark, default) and overridden under `[data-theme="light"]`. `Nav.astro` has the toggle button and a small inline script that flips `data-theme` and persists the choice to `localStorage`; `Base.astro`'s inline `<script>` in `<head>` reads that value before paint. When touching colors, edit the CSS variables rather than hardcoding values in component `<style>` blocks.

**Security**: `astro.config.mjs` restricts `security.allowedDomains` to `curtisapple.com` — expect local dev/preview under a different host to be affected by this if it ever causes issues.

## Notes on repo quirks

- `setup-curtisapple.sh` is a one-time provisioning script (originally used to scaffold this repo) that is **out of date** with the current source — e.g. it targets `src/content/config.ts` with `type: 'content'` and `post.slug`/`post.render()`, while the live code uses `src/content.config.ts` (glob loader) and `post.id`/`render(post)` (current Astro content-layer API). Treat `src/` as the source of truth, not the script.
- `src/content/blog/` has a couple of accidental near-duplicate filenames (`Trip-to-FL.md` and `Trip- to-FL.md`) — check before adding a new "Trip to FL" style post.
- `guestbook.db` is gitignored and created on first run; there's no seed data or migration tooling beyond the `CREATE TABLE IF NOT EXISTS` in `src/lib/db.ts`.
