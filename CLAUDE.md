# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

The Astro source for curtisapple.com — a personal writing site (essays/fiction blog + guestbook). Fully static (`output: 'static'`) and deployed to GitHub Pages at curtisapple.com. The guestbook uses Giscus (GitHub Discussions) plus a static archive of old entries.

## Commands

```sh
npm run dev       # dev server at localhost:4321
npm run build     # production build to ./dist/
npm run preview   # preview the production build locally
npm run astro ...  # raw Astro CLI, e.g. `npm run astro check` for type-checking
```

There is no test suite or lint script configured. `playwright` is a devDependency but there are no specs using it yet.

## Architecture

**Rendering mode**: fully static. `astro.config.mjs` sets `output: 'static'` and `site`. Deploys via `.github/workflows/deploy.yml` on push to `main`; `public/CNAME` holds the custom domain.

**Content collections**: blog posts are Markdown files in `src/content/blog/`, loaded via the `glob` loader and validated by the zod schema in `src/content.config.ts` (`title`, `date`, `tag?`, `excerpt?`, `draft?`). `src/pages/writing/[slug].astro` generates one static route per post via `getStaticPaths`/`getCollection('blog')`; `src/pages/writing.astro` lists them grouped by year. Post rendering goes through `src/layouts/Post.astro`, which owns the `.prose` typography styles applied to rendered Markdown content — most Markdown styling should be added there, not duplicated per-page. `src/content/blog/template` is a frontmatter-only template file for starting new posts, not a real post.

**Guestbook**: `src/pages/guestbook.astro` embeds `src/components/Giscus.astro`, configured in `src/data/giscus.ts` (repo/category IDs). Old entries live in `src/data/guestbook-archive.json` (name, message, date, website only) and render as "Earlier entries".

**Layout hierarchy**: `src/layouts/Base.astro` is the real shared shell (imports `global.css`, renders `Nav` + `Footer`, sets page title/description, and inlines a pre-hydration script that reads `localStorage.theme` to avoid a dark/light flash). `src/layouts/Layout.astro` is the original unmodified Astro starter-kit layout and is unused by any page — don't extend it. `src/layouts/Post.astro` wraps `Base` and adds the article header/prose/footer chrome specifically for blog posts.

**Theming**: CSS custom properties are defined in `src/styles/global.css` under `:root` (dark, default) and overridden under `[data-theme="light"]`. `Nav.astro` has the toggle button and a small inline script that flips `data-theme` and persists the choice to `localStorage`; `Base.astro`'s inline `<script>` in `<head>` reads that value before paint. When touching colors, edit the CSS variables rather than hardcoding values in component `<style>` blocks.

## Notes on repo quirks

- `setup-curtisapple.sh` is a one-time provisioning script (originally used to scaffold this repo) that is **out of date** with the current source — e.g. it targets `src/content/config.ts` with `type: 'content'` and `post.slug`/`post.render()`, while the live code uses `src/content.config.ts` (glob loader) and `post.id`/`render(post)` (current Astro content-layer API). Treat `src/` as the source of truth, not the script.
- `src/content/blog/` has a couple of accidental near-duplicate filenames (`Trip-to-FL.md` and `Trip- to-FL.md`) — check before adding a new "Trip to FL" style post.
- `guestbook.db` is gitignored and created on first run; there's no seed data or migration tooling beyond the `CREATE TABLE IF NOT EXISTS` in `src/lib/db.ts`.
