#!/usr/bin/env bash
# curtisapple.com site setup script
# Run from ~/Documents/curtisapple: bash setup-curtisapple.sh

set -e

BASE="$(cd "$(dirname "$0")" && pwd)"
echo "→ Installing files into: $BASE"

mkdir -p "$BASE/src/styles"
mkdir -p "$BASE/src/layouts"
mkdir -p "$BASE/src/components"
mkdir -p "$BASE/src/pages/writing"
mkdir -p "$BASE/src/content/blog"
mkdir -p "$BASE/public"

# ── global.css ──────────────────────────────────────────────────────────────
cat > "$BASE/src/styles/global.css" << 'EOF'
@import url('https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;0,600;1,300;1,400;1,600&family=Courier+Prime:ital,wght@0,400;0,700;1,400&display=swap');

:root {
  --bg: #0d0c0b;
  --bg2: #131210;
  --surface: #1a1815;
  --border: #2e2b27;
  --text: #e8e0d4;
  --text-muted: #7a7168;
  --text-faint: #3d3930;
  --accent: #c8a96e;
  --accent-dim: #8a6e3e;
  --red: #c45c4a;
  --font-display: 'Cormorant Garamond', Georgia, serif;
  --font-mono: 'Courier Prime', 'Courier New', monospace;
  --max-w: 720px;
  --max-w-wide: 1100px;
}

*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

html {
  background: var(--bg);
  color: var(--text);
  font-family: var(--font-display);
  font-size: 18px;
  line-height: 1.7;
  scroll-behavior: smooth;
}

body {
  min-height: 100vh;
  background: var(--bg);
  background-image:
    radial-gradient(ellipse 80% 40% at 50% -10%, rgba(200,169,110,0.06) 0%, transparent 70%);
  -webkit-font-smoothing: antialiased;
}

/* noise overlay */
body::before {
  content: '';
  position: fixed;
  inset: 0;
  background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 256 256' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='noise'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23noise)' opacity='0.04'/%3E%3C/svg%3E");
  pointer-events: none;
  z-index: 9999;
  opacity: 0.4;
}

a { color: inherit; text-decoration: none; }
img { max-width: 100%; display: block; }

h1, h2, h3, h4 {
  font-family: var(--font-display);
  font-weight: 300;
  line-height: 1.2;
  letter-spacing: 0.01em;
}

p { margin-bottom: 1.4em; }
p:last-child { margin-bottom: 0; }

::selection {
  background: var(--accent);
  color: var(--bg);
}

/* scrollbar */
::-webkit-scrollbar { width: 4px; }
::-webkit-scrollbar-track { background: var(--bg); }
::-webkit-scrollbar-thumb { background: var(--border); border-radius: 2px; }

EOF

# ── Base.astro ───────────────────────────────────────────────────────────────
cat > "$BASE/src/layouts/Base.astro" << 'EOF'
---
import '../styles/global.css';
import Nav from '../components/Nav.astro';
import Footer from '../components/Footer.astro';

interface Props {
  title?: string;
  description?: string;
}

const { title = 'Curtis Apple', description = 'Writing by Curtis Apple.' } = Astro.props;
const fullTitle = title === 'Curtis Apple' ? title : `${title} — Curtis Apple`;
---

<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="description" content={description} />
    <title>{fullTitle}</title>
    <link rel="icon" type="image/svg+xml" href="/favicon.svg" />
  </head>
  <body>
    <Nav />
    <main>
      <slot />
    </main>
    <Footer />
  </body>
</html>

EOF

# ── Post.astro ───────────────────────────────────────────────────────────────
cat > "$BASE/src/layouts/Post.astro" << 'EOF'
---
import Base from './Base.astro';

interface Props {
  title: string;
  date: Date;
  tag?: string;
  excerpt?: string;
}

const { title, date, tag, excerpt } = Astro.props;

function formatDate(d: Date) {
  return d.toLocaleDateString('en-US', { year: 'numeric', month: 'long', day: 'numeric' });
}
---

<Base title={title} description={excerpt ?? `${title} — Curtis Apple`}>
  <article class="post-page">
    <div class="post-inner">
      <header class="post-header">
        <div class="post-meta">
          <span class="post-date">{formatDate(date)}</span>
          {tag && <span class="post-tag">{tag}</span>}
        </div>
        <h1 class="post-title">{title}</h1>
        {excerpt && <p class="post-excerpt">{excerpt}</p>}
        <div class="post-rule"></div>
      </header>

      <div class="post-body prose">
        <slot />
      </div>

      <footer class="post-footer">
        <a href="/writing" class="back-link">← Back to writing</a>
      </footer>
    </div>
  </article>
</Base>

<style>
  .post-page { padding: 5rem 2rem 4rem; }

  .post-inner {
    max-width: var(--max-w);
    margin: 0 auto;
    animation: fadeUp 0.8s ease both;
  }

  .post-header { margin-bottom: 3rem; }

  .post-meta {
    display: flex;
    align-items: center;
    gap: 1rem;
    margin-bottom: 1.5rem;
  }

  .post-date {
    font-family: var(--font-mono);
    font-size: 0.68rem;
    letter-spacing: 0.08em;
    color: var(--text-muted);
  }

  .post-tag {
    font-family: var(--font-mono);
    font-size: 0.6rem;
    letter-spacing: 0.12em;
    text-transform: uppercase;
    color: var(--accent-dim);
    border: 1px solid var(--accent-dim);
    padding: 0.15em 0.5em;
  }

  .post-title {
    font-size: clamp(2rem, 5vw, 3.5rem);
    font-weight: 300;
    color: var(--text);
    line-height: 1.1;
    margin-bottom: 1.2rem;
  }

  .post-excerpt {
    font-size: 1.1rem;
    color: var(--text-muted);
    font-style: italic;
    line-height: 1.65;
    max-width: 520px;
  }

  .post-rule {
    width: 48px;
    height: 1px;
    background: var(--accent);
    margin-top: 2rem;
  }

  /* Prose styles */
  .prose {
    font-size: 1.1rem;
    line-height: 1.85;
    color: var(--text-muted);
  }

  .prose :global(h2) {
    font-size: 1.7rem;
    font-weight: 300;
    color: var(--text);
    margin: 3rem 0 1rem;
  }

  .prose :global(h3) {
    font-size: 1.3rem;
    font-weight: 400;
    color: var(--text);
    margin: 2.5rem 0 0.75rem;
  }

  .prose :global(p) {
    margin-bottom: 1.6em;
  }

  .prose :global(a) {
    color: var(--accent);
    border-bottom: 1px solid var(--accent-dim);
    transition: border-color 0.2s;
  }

  .prose :global(a:hover) {
    border-color: var(--accent);
  }

  .prose :global(blockquote) {
    border-left: 2px solid var(--accent);
    margin: 2.5rem 0;
    padding: 0.5rem 0 0.5rem 2rem;
    font-style: italic;
    color: var(--text);
  }

  .prose :global(hr) {
    border: none;
    border-top: 1px solid var(--border);
    margin: 3rem 0;
  }

  .prose :global(code) {
    font-family: var(--font-mono);
    font-size: 0.85em;
    background: var(--surface);
    border: 1px solid var(--border);
    padding: 0.1em 0.4em;
    border-radius: 2px;
  }

  .prose :global(pre) {
    background: var(--surface);
    border: 1px solid var(--border);
    padding: 1.5rem;
    overflow-x: auto;
    margin: 2rem 0;
  }

  .prose :global(pre code) {
    background: none;
    border: none;
    padding: 0;
    font-size: 0.85rem;
  }

  .prose :global(ul),
  .prose :global(ol) {
    margin: 0 0 1.6em 1.5rem;
  }

  .prose :global(li) {
    margin-bottom: 0.4em;
  }

  /* footer */
  .post-footer {
    margin-top: 5rem;
    padding-top: 2rem;
    border-top: 1px solid var(--border);
  }

  .back-link {
    font-family: var(--font-mono);
    font-size: 0.72rem;
    letter-spacing: 0.1em;
    text-transform: uppercase;
    color: var(--text-muted);
    transition: color 0.2s;
  }

  .back-link:hover { color: var(--accent); }

  @keyframes fadeUp {
    from { opacity: 0; transform: translateY(16px); }
    to   { opacity: 1; transform: translateY(0); }
  }
</style>

EOF

# ── Nav.astro ────────────────────────────────────────────────────────────────
cat > "$BASE/src/components/Nav.astro" << 'EOF'
---
const nav = [
  { href: '/', label: 'Home' },
  { href: '/writing', label: 'Writing' },
  { href: '/about', label: 'About' },
];

const current = Astro.url.pathname;
---

<header class="site-header">
  <div class="header-inner">
    <a href="/" class="wordmark">Curtis Apple</a>
    <nav class="site-nav">
      {nav.map(({ href, label }) => (
        <a
          href={href}
          class:list={['nav-link', { active: current === href || (href !== '/' && current.startsWith(href)) }]}
        >
          {label}
        </a>
      ))}
    </nav>
  </div>
</header>

<style>
  .site-header {
    position: sticky;
    top: 0;
    z-index: 100;
    background: rgba(13,12,11,0.88);
    backdrop-filter: blur(12px);
    border-bottom: 1px solid var(--border);
  }

  .header-inner {
    max-width: var(--max-w-wide);
    margin: 0 auto;
    padding: 0 2rem;
    height: 60px;
    display: flex;
    align-items: center;
    justify-content: space-between;
  }

  .wordmark {
    font-family: var(--font-display);
    font-size: 1.15rem;
    font-weight: 300;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    color: var(--text);
    transition: color 0.2s;
  }
  .wordmark:hover { color: var(--accent); }

  .site-nav {
    display: flex;
    gap: 2.5rem;
  }

  .nav-link {
    font-family: var(--font-mono);
    font-size: 0.72rem;
    letter-spacing: 0.12em;
    text-transform: uppercase;
    color: var(--text-muted);
    transition: color 0.2s;
    position: relative;
  }

  .nav-link::after {
    content: '';
    position: absolute;
    bottom: -4px;
    left: 0;
    width: 0;
    height: 1px;
    background: var(--accent);
    transition: width 0.2s;
  }

  .nav-link:hover,
  .nav-link.active {
    color: var(--text);
  }

  .nav-link:hover::after,
  .nav-link.active::after {
    width: 100%;
  }

  @media (max-width: 480px) {
    .wordmark { font-size: 0.9rem; }
    .site-nav { gap: 1.5rem; }
  }
</style>

EOF

# ── Footer.astro ─────────────────────────────────────────────────────────────
cat > "$BASE/src/components/Footer.astro" << 'EOF'
---
const year = new Date().getFullYear();
---

<footer class="site-footer">
  <div class="footer-inner">
    <span class="footer-name">Curtis Apple</span>
    <span class="footer-sep">—</span>
    <span class="footer-copy">&copy; {year}</span>
  </div>
</footer>

<style>
  .site-footer {
    border-top: 1px solid var(--border);
    margin-top: 8rem;
    padding: 2.5rem 2rem;
  }

  .footer-inner {
    max-width: var(--max-w-wide);
    margin: 0 auto;
    display: flex;
    align-items: center;
    gap: 0.75rem;
  }

  .footer-name {
    font-family: var(--font-display);
    font-weight: 300;
    font-size: 0.95rem;
    letter-spacing: 0.05em;
    color: var(--text-muted);
  }

  .footer-sep,
  .footer-copy {
    font-family: var(--font-mono);
    font-size: 0.7rem;
    color: var(--text-faint);
  }
</style>

EOF

# ── index.astro ──────────────────────────────────────────────────────────────
cat > "$BASE/src/pages/index.astro" << 'EOF'
---
import Base from '../layouts/Base.astro';
import { getCollection } from 'astro:content';

const posts = (await getCollection('blog'))
  .sort((a, b) => b.data.date.valueOf() - a.data.date.valueOf())
  .slice(0, 3);

function formatDate(date: Date) {
  return date.toLocaleDateString('en-US', { year: 'numeric', month: 'long', day: 'numeric' });
}
---

<Base title="Curtis Apple" description="Writing by Curtis Apple.">
  <section class="hero">
    <div class="hero-inner">
      <div class="hero-eyebrow">
        <span class="eyebrow-line"></span>
        <span class="eyebrow-text">Essays &amp; Writing</span>
      </div>
      <h1 class="hero-title">
        Words on<br />
        <em>the edge of things</em>
      </h1>
      <p class="hero-sub">
        Curtis Apple writes across fiction, essays, and whatever falls between.
        This is where those things live.
      </p>
      <a href="/writing" class="hero-cta">
        <span>Read the archive</span>
        <span class="cta-arrow">→</span>
      </a>
    </div>
    <div class="hero-ornament" aria-hidden="true">
      <svg viewBox="0 0 400 400" fill="none" xmlns="http://www.w3.org/2000/svg">
        <circle cx="200" cy="200" r="180" stroke="currentColor" stroke-width="0.5" opacity="0.15"/>
        <circle cx="200" cy="200" r="120" stroke="currentColor" stroke-width="0.5" opacity="0.1"/>
        <circle cx="200" cy="200" r="60" stroke="currentColor" stroke-width="0.5" opacity="0.08"/>
        <line x1="20" y1="200" x2="380" y2="200" stroke="currentColor" stroke-width="0.5" opacity="0.1"/>
        <line x1="200" y1="20" x2="200" y2="380" stroke="currentColor" stroke-width="0.5" opacity="0.1"/>
        <line x1="73" y1="73" x2="327" y2="327" stroke="currentColor" stroke-width="0.5" opacity="0.06"/>
        <line x1="327" y1="73" x2="73" y2="327" stroke="currentColor" stroke-width="0.5" opacity="0.06"/>
      </svg>
    </div>
  </section>

  {posts.length > 0 && (
    <section class="recent">
      <div class="recent-inner">
        <div class="section-label">
          <span class="label-line"></span>
          <span class="label-text">Recent</span>
        </div>
        <div class="post-list">
          {posts.map((post) => (
            <a href={`/writing/${post.slug}`} class="post-item">
              <div class="post-meta">
                <span class="post-date">{formatDate(post.data.date)}</span>
                {post.data.tag && <span class="post-tag">{post.data.tag}</span>}
              </div>
              <h2 class="post-title">{post.data.title}</h2>
              {post.data.excerpt && (
                <p class="post-excerpt">{post.data.excerpt}</p>
              )}
              <span class="post-read">Read →</span>
            </a>
          ))}
        </div>
        <a href="/writing" class="all-link">View all writing →</a>
      </div>
    </section>
  )}
</Base>

<style>
  /* ── Hero ── */
  .hero {
    min-height: 80vh;
    display: flex;
    align-items: center;
    position: relative;
    overflow: hidden;
    padding: 6rem 2rem 4rem;
  }

  .hero-inner {
    max-width: var(--max-w-wide);
    margin: 0 auto;
    width: 100%;
    position: relative;
    z-index: 1;
    animation: fadeUp 0.9s ease both;
  }

  .hero-ornament {
    position: absolute;
    right: -80px;
    top: 50%;
    transform: translateY(-50%);
    width: 500px;
    height: 500px;
    color: var(--accent);
    pointer-events: none;
    opacity: 0.6;
    animation: slowSpin 90s linear infinite;
  }

  @keyframes slowSpin {
    from { transform: translateY(-50%) rotate(0deg); }
    to { transform: translateY(-50%) rotate(360deg); }
  }

  .hero-eyebrow {
    display: flex;
    align-items: center;
    gap: 1rem;
    margin-bottom: 2rem;
    animation: fadeUp 0.9s 0.1s ease both;
  }

  .eyebrow-line {
    display: block;
    width: 40px;
    height: 1px;
    background: var(--accent);
  }

  .eyebrow-text {
    font-family: var(--font-mono);
    font-size: 0.7rem;
    letter-spacing: 0.2em;
    text-transform: uppercase;
    color: var(--accent);
  }

  .hero-title {
    font-size: clamp(3rem, 8vw, 6.5rem);
    font-weight: 300;
    line-height: 1.05;
    letter-spacing: -0.01em;
    color: var(--text);
    margin-bottom: 1.5rem;
    animation: fadeUp 0.9s 0.2s ease both;
  }

  .hero-title em {
    font-style: italic;
    color: var(--accent);
  }

  .hero-sub {
    max-width: 480px;
    font-size: 1.1rem;
    color: var(--text-muted);
    line-height: 1.7;
    margin-bottom: 2.5rem;
    animation: fadeUp 0.9s 0.3s ease both;
  }

  .hero-cta {
    display: inline-flex;
    align-items: center;
    gap: 0.75rem;
    font-family: var(--font-mono);
    font-size: 0.78rem;
    letter-spacing: 0.1em;
    text-transform: uppercase;
    color: var(--text);
    border: 1px solid var(--border);
    padding: 0.8rem 1.5rem;
    transition: border-color 0.2s, color 0.2s, background 0.2s;
    animation: fadeUp 0.9s 0.4s ease both;
  }

  .hero-cta:hover {
    border-color: var(--accent);
    color: var(--accent);
    background: rgba(200,169,110,0.04);
  }

  .cta-arrow {
    transition: transform 0.2s;
  }
  .hero-cta:hover .cta-arrow { transform: translateX(4px); }

  /* ── Recent posts ── */
  .recent { padding: 0 2rem 4rem; }

  .recent-inner {
    max-width: var(--max-w-wide);
    margin: 0 auto;
  }

  .section-label {
    display: flex;
    align-items: center;
    gap: 1rem;
    margin-bottom: 3rem;
  }

  .label-line {
    display: block;
    width: 40px;
    height: 1px;
    background: var(--border);
  }

  .label-text {
    font-family: var(--font-mono);
    font-size: 0.68rem;
    letter-spacing: 0.2em;
    text-transform: uppercase;
    color: var(--text-faint);
  }

  .post-list {
    display: flex;
    flex-direction: column;
    gap: 0;
  }

  .post-item {
    display: block;
    padding: 2.5rem 0;
    border-top: 1px solid var(--border);
    transition: padding-left 0.2s;
    cursor: pointer;
  }

  .post-item:last-child { border-bottom: 1px solid var(--border); }

  .post-item:hover { padding-left: 1rem; }

  .post-meta {
    display: flex;
    align-items: center;
    gap: 1rem;
    margin-bottom: 0.75rem;
  }

  .post-date {
    font-family: var(--font-mono);
    font-size: 0.68rem;
    letter-spacing: 0.08em;
    color: var(--text-muted);
  }

  .post-tag {
    font-family: var(--font-mono);
    font-size: 0.62rem;
    letter-spacing: 0.1em;
    text-transform: uppercase;
    color: var(--accent-dim);
    border: 1px solid var(--accent-dim);
    padding: 0.15em 0.5em;
  }

  .post-title {
    font-size: 1.8rem;
    font-weight: 300;
    color: var(--text);
    margin-bottom: 0.6rem;
    transition: color 0.2s;
  }

  .post-item:hover .post-title { color: var(--accent); }

  .post-excerpt {
    font-size: 0.95rem;
    color: var(--text-muted);
    max-width: 560px;
    margin-bottom: 1rem;
    line-height: 1.65;
  }

  .post-read {
    font-family: var(--font-mono);
    font-size: 0.68rem;
    letter-spacing: 0.1em;
    color: var(--text-faint);
    text-transform: uppercase;
    transition: color 0.2s;
  }

  .post-item:hover .post-read { color: var(--accent); }

  .all-link {
    display: inline-block;
    margin-top: 2.5rem;
    font-family: var(--font-mono);
    font-size: 0.72rem;
    letter-spacing: 0.1em;
    text-transform: uppercase;
    color: var(--text-muted);
    transition: color 0.2s;
  }

  .all-link:hover { color: var(--accent); }

  @keyframes fadeUp {
    from { opacity: 0; transform: translateY(20px); }
    to   { opacity: 1; transform: translateY(0); }
  }

  @media (max-width: 640px) {
    .hero { min-height: 70vh; }
    .hero-ornament { display: none; }
    .post-item:hover { padding-left: 0; }
  }
</style>

EOF

# ── writing.astro ────────────────────────────────────────────────────────────
cat > "$BASE/src/pages/writing.astro" << 'EOF'
---
import Base from '../layouts/Base.astro';
import { getCollection } from 'astro:content';

const posts = (await getCollection('blog'))
  .sort((a, b) => b.data.date.valueOf() - a.data.date.valueOf());

function formatDate(date: Date) {
  return date.toLocaleDateString('en-US', { year: 'numeric', month: 'long', day: 'numeric' });
}

// group by year
const byYear: Record<string, typeof posts> = {};
for (const post of posts) {
  const y = post.data.date.getFullYear().toString();
  if (!byYear[y]) byYear[y] = [];
  byYear[y].push(post);
}
const years = Object.keys(byYear).sort((a, b) => Number(b) - Number(a));
---

<Base title="Writing" description="All essays and writing by Curtis Apple.">
  <section class="writing-page">
    <div class="page-inner">
      <header class="page-header">
        <div class="page-eyebrow">
          <span class="eyebrow-line"></span>
          <span class="eyebrow-text">Archive</span>
        </div>
        <h1 class="page-title">Writing</h1>
        <p class="page-sub">Essays, fiction, and thinking out loud.</p>
      </header>

      {posts.length === 0 ? (
        <div class="empty">
          <p>Nothing here yet. Check back soon.</p>
        </div>
      ) : (
        <div class="years">
          {years.map((year) => (
            <div class="year-group">
              <div class="year-label">{year}</div>
              <div class="year-posts">
                {byYear[year].map((post) => (
                  <a href={`/writing/${post.slug}`} class="post-row">
                    <span class="post-row-date">{formatDate(post.data.date)}</span>
                    <span class="post-row-title">{post.data.title}</span>
                    {post.data.tag && <span class="post-row-tag">{post.data.tag}</span>}
                  </a>
                ))}
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  </section>
</Base>

<style>
  .writing-page { padding: 5rem 2rem 4rem; }

  .page-inner {
    max-width: var(--max-w-wide);
    margin: 0 auto;
  }

  .page-header {
    margin-bottom: 5rem;
    animation: fadeUp 0.8s ease both;
  }

  .page-eyebrow {
    display: flex;
    align-items: center;
    gap: 1rem;
    margin-bottom: 1.5rem;
  }

  .eyebrow-line {
    display: block;
    width: 32px;
    height: 1px;
    background: var(--accent);
  }

  .eyebrow-text {
    font-family: var(--font-mono);
    font-size: 0.68rem;
    letter-spacing: 0.2em;
    text-transform: uppercase;
    color: var(--accent);
  }

  .page-title {
    font-size: clamp(2.5rem, 6vw, 4.5rem);
    font-weight: 300;
    color: var(--text);
    margin-bottom: 1rem;
  }

  .page-sub {
    font-size: 1rem;
    color: var(--text-muted);
    max-width: 400px;
  }

  .years { display: flex; flex-direction: column; gap: 4rem; }

  .year-group {
    display: grid;
    grid-template-columns: 80px 1fr;
    gap: 0 3rem;
    animation: fadeUp 0.8s ease both;
  }

  .year-label {
    font-family: var(--font-mono);
    font-size: 0.7rem;
    letter-spacing: 0.1em;
    color: var(--text-faint);
    padding-top: 1.6rem;
    text-align: right;
  }

  .year-posts { display: flex; flex-direction: column; }

  .post-row {
    display: grid;
    grid-template-columns: 180px 1fr auto;
    align-items: baseline;
    gap: 0 2rem;
    padding: 1.4rem 0;
    border-top: 1px solid var(--border);
    transition: padding-left 0.2s;
    cursor: pointer;
  }

  .post-row:last-child { border-bottom: 1px solid var(--border); }
  .post-row:hover { padding-left: 0.75rem; }

  .post-row-date {
    font-family: var(--font-mono);
    font-size: 0.68rem;
    color: var(--text-muted);
    letter-spacing: 0.04em;
    white-space: nowrap;
  }

  .post-row-title {
    font-family: var(--font-display);
    font-size: 1.25rem;
    font-weight: 300;
    color: var(--text);
    transition: color 0.2s;
  }

  .post-row:hover .post-row-title { color: var(--accent); }

  .post-row-tag {
    font-family: var(--font-mono);
    font-size: 0.6rem;
    letter-spacing: 0.1em;
    text-transform: uppercase;
    color: var(--accent-dim);
    border: 1px solid var(--accent-dim);
    padding: 0.15em 0.5em;
    white-space: nowrap;
  }

  .empty {
    padding: 5rem 0;
    font-family: var(--font-mono);
    font-size: 0.8rem;
    color: var(--text-faint);
    letter-spacing: 0.05em;
  }

  @keyframes fadeUp {
    from { opacity: 0; transform: translateY(16px); }
    to   { opacity: 1; transform: translateY(0); }
  }

  @media (max-width: 700px) {
    .year-group {
      grid-template-columns: 1fr;
      gap: 1rem;
    }
    .year-label { text-align: left; padding-top: 0; }

    .post-row {
      grid-template-columns: 1fr;
      gap: 0.3rem;
    }
    .post-row-tag { align-self: flex-start; }
    .post-row:hover { padding-left: 0; }
  }
</style>

EOF

# ── about.astro ──────────────────────────────────────────────────────────────
cat > "$BASE/src/pages/about.astro" << 'EOF'
---
import Base from '../layouts/Base.astro';
---

<Base title="About" description="About Curtis Apple — writer.">
  <section class="about-page">
    <div class="page-inner">
      <aside class="about-sidebar">
        <div class="sidebar-label">
          <span class="label-line"></span>
          <span class="label-text">About</span>
        </div>
        <div class="sidebar-ornament" aria-hidden="true">
          <svg viewBox="0 0 200 200" fill="none" xmlns="http://www.w3.org/2000/svg">
            <rect x="10" y="10" width="180" height="180" stroke="currentColor" stroke-width="0.5" opacity="0.2"/>
            <rect x="30" y="30" width="140" height="140" stroke="currentColor" stroke-width="0.5" opacity="0.15"/>
            <rect x="50" y="50" width="100" height="100" stroke="currentColor" stroke-width="0.5" opacity="0.1"/>
            <circle cx="100" cy="100" r="30" stroke="currentColor" stroke-width="0.5" opacity="0.15"/>
            <line x1="10" y1="100" x2="190" y2="100" stroke="currentColor" stroke-width="0.5" opacity="0.1"/>
            <line x1="100" y1="10" x2="100" y2="190" stroke="currentColor" stroke-width="0.5" opacity="0.1"/>
          </svg>
        </div>
      </aside>

      <div class="about-body">
        <h1 class="about-title">Curtis Apple</h1>
        <div class="about-prose">
          <p>
            Curtis Apple is a writer interested in the edges of things —
            the threshold moments, the in-between places, the thoughts that
            resist easy categorization.
          </p>
          <p>
            This site collects essays, fiction, and occasional
            thinking-out-loud. Topics range from the personal to the
            philosophical, with stops in between.
          </p>
          <p>
            When not writing, he can probably be found reading, wandering,
            or staring at something for too long.
          </p>
        </div>

        <div class="about-rule"></div>

        <div class="about-contact">
          <span class="contact-label">Contact</span>
          <a href="mailto:hello@curtisapple.com" class="contact-link">
            hello@curtisapple.com
          </a>
        </div>
      </div>
    </div>
  </section>
</Base>

<style>
  .about-page { padding: 5rem 2rem 4rem; }

  .page-inner {
    max-width: var(--max-w-wide);
    margin: 0 auto;
    display: grid;
    grid-template-columns: 200px 1fr;
    gap: 4rem;
    align-items: start;
    animation: fadeUp 0.8s ease both;
  }

  /* sidebar */
  .about-sidebar {
    position: sticky;
    top: 90px;
  }

  .sidebar-label {
    display: flex;
    align-items: center;
    gap: 0.75rem;
    margin-bottom: 2rem;
  }

  .label-line {
    display: block;
    width: 24px;
    height: 1px;
    background: var(--accent);
  }

  .label-text {
    font-family: var(--font-mono);
    font-size: 0.65rem;
    letter-spacing: 0.2em;
    text-transform: uppercase;
    color: var(--accent);
  }

  .sidebar-ornament {
    width: 140px;
    height: 140px;
    color: var(--accent);
    opacity: 0.5;
  }

  /* body */
  .about-title {
    font-size: clamp(2.5rem, 5vw, 4rem);
    font-weight: 300;
    color: var(--text);
    margin-bottom: 2.5rem;
    letter-spacing: 0.01em;
  }

  .about-prose {
    max-width: 580px;
    font-size: 1.15rem;
    color: var(--text-muted);
    line-height: 1.8;
  }

  .about-prose p { margin-bottom: 1.4em; }
  .about-prose p:last-child { margin-bottom: 0; }

  .about-rule {
    width: 40px;
    height: 1px;
    background: var(--border);
    margin: 3rem 0;
  }

  .about-contact {
    display: flex;
    align-items: center;
    gap: 1.5rem;
  }

  .contact-label {
    font-family: var(--font-mono);
    font-size: 0.65rem;
    letter-spacing: 0.15em;
    text-transform: uppercase;
    color: var(--text-faint);
  }

  .contact-link {
    font-family: var(--font-mono);
    font-size: 0.82rem;
    color: var(--text-muted);
    border-bottom: 1px solid var(--border);
    padding-bottom: 1px;
    transition: color 0.2s, border-color 0.2s;
  }

  .contact-link:hover {
    color: var(--accent);
    border-color: var(--accent);
  }

  @keyframes fadeUp {
    from { opacity: 0; transform: translateY(16px); }
    to   { opacity: 1; transform: translateY(0); }
  }

  @media (max-width: 700px) {
    .page-inner {
      grid-template-columns: 1fr;
      gap: 2rem;
    }
    .about-sidebar { position: static; }
    .sidebar-ornament { display: none; }
  }
</style>

EOF

# ── [slug].astro ─────────────────────────────────────────────────────────────
cat > "$BASE/src/pages/writing/[slug].astro" << 'EOF'
---
import { getCollection } from 'astro:content';
import Post from '../../layouts/Post.astro';

export async function getStaticPaths() {
  const posts = await getCollection('blog');
  return posts.map((post) => ({
    params: { slug: post.slug },
    props: { post },
  }));
}

const { post } = Astro.props;
const { Content } = await post.render();
---

<Post
  title={post.data.title}
  date={post.data.date}
  tag={post.data.tag}
  excerpt={post.data.excerpt}
>
  <Content />
</Post>

EOF

# ── content/config.ts ────────────────────────────────────────────────────────
cat > "$BASE/src/content/config.ts" << 'EOF'
import { defineCollection, z } from 'astro:content';

const blog = defineCollection({
  type: 'content',
  schema: z.object({
    title: z.string(),
    date: z.date(),
    tag: z.string().optional(),
    excerpt: z.string().optional(),
    draft: z.boolean().optional().default(false),
  }),
});

export const collections = { blog };

EOF

# ── sample posts (only written if file doesn't already exist) ────────────────
if [ ! -f "$BASE/src/content/blog/on-noticing-things.md" ]; then
cat > "$BASE/src/content/blog/on-noticing-things.md" << 'EOF'
---
title: On Noticing Things
date: 2025-11-12
tag: Essay
excerpt: There is a particular quality of attention that precedes writing. A kind of soft readiness, an openness to being struck.
---

There is a particular quality of attention that precedes writing. Not quite focus — focus implies a target — but something more like *receptivity*. A soft readiness. An openness to being struck.

I've been thinking about this lately, about the difference between looking and noticing. Looking is directed: you look *for* something. Noticing is more passive, more accidental. You notice because something insists on itself, refuses to let you pass without acknowledgment.

The best writing, I think, begins in noticing.

---

A walk I took last October. The light was doing that particular autumn thing where it angles low and hits everything sideways, turns ordinary objects briefly luminous. I noticed a fire hydrant casting a shadow three times its height. I noticed a woman on a bench reading a book without looking at the pages. I noticed a child walking slightly behind his mother, carefully stepping only in her footprints.

I didn't plan to notice any of this. But once noticed, none of it could be un-noticed.

This is what I mean by soft readiness. You can't manufacture the noticing, but you can cultivate the conditions for it. You can slow down. You can keep your phone in your pocket. You can resist the urge to interpret immediately — to decide what a thing *means* before you've really let it land.

---

The writer Marilynne Robinson talks about "the grace of attention" — the idea that paying close attention to the world is itself a kind of reverence. I think she's right, though I'd add that this kind of attention is also simply useful.

When you notice well, you accumulate. Not in a deliberate, filing-cabinet way, but in the way a sponge accumulates — passively, thoroughly, until the moment you need it and you find you're full of exactly the right thing.

The essay you couldn't write last year, you can write this year, because of that fire hydrant shadow. Because of the woman not looking at her book. Because you noticed something and let it sit.

EOF
fi

if [ ! -f "$BASE/src/content/blog/the-problem-with-endings.md" ]; then
cat > "$BASE/src/content/blog/the-problem-with-endings.md" << 'EOF'
---
title: The Problem with Endings
date: 2025-08-04
tag: Fiction
excerpt: Every story is a negotiation with its ending. The question is never whether to end, only where — and where is a moral choice.
---

Every story is a negotiation with its ending. This is true of novels, films, friendships, and decades. The question is never whether to end — everything ends — only *where*. And where, I've come to believe, is a moral choice.

A story ended too early feels withheld. A story ended too late exhausts its welcome and retroactively undermines what came before. The ending doesn't just finish a thing; it reframes the whole.

---

Consider two possible endings for the same story:

A man has spent twenty years estranged from his father. At the climax, they reconcile — tearful, genuine, earned. 

**Ending A**: The scene ends here. Reunion. Fade out.

**Ending B**: The scene continues a beat too long. The father asks what the man has been up to. The man starts to answer and mentions he's been painting again — something he gave up after a fight with his father decades ago. The father nods slowly. Says: *I always did think you were wasting your time with that.*

Same story. Different moral universe.

The first ending says: people can change; love endures; reconciliation is possible. The second says: people are themselves to the end; love endures *and* coexists with profound limitation; reconciliation is real but it isn't transformation.

---

I'm not arguing one is better. I'm arguing that the choice between them is not aesthetic but ethical. It's the writer deciding: *what do I actually believe to be true?*

This is why ending a story well is so hard. It requires the writer to know what they think — not what they hope, not what would be satisfying, but what they genuinely believe about the way things are.

Most of the time, I find I don't know what I think until I've written to the end and then looked back. The ending tells me what the story was about. Often I have to go back and rewrite the beginning in light of it.

The ending, it turns out, is where you find out what you've been writing.

EOF
fi

# ── favicon ──────────────────────────────────────────────────────────────────
cat > "$BASE/public/favicon.svg" << 'EOF'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32">
  <rect width="32" height="32" fill="#0d0c0b"/>
  <text x="16" y="22" text-anchor="middle" font-family="Georgia, serif" font-size="18" font-style="italic" fill="#c8a96e">c</text>
</svg>

EOF

echo "✓ All files installed."
echo ""
echo "Next steps:"
echo "  npm install   (if you haven't already)"
echo "  npm run dev   (preview at localhost:4321)"
echo "  npm run build (then git add/commit/push to deploy)"
