import { c as createComponent, $ as $$Base } from './Base_rLcANDuf.mjs';
import 'piccolore';
import { r as renderComponent, a as renderTemplate, m as maybeRenderHead, c as addAttribute } from './prerender_DzIM8Ek2.mjs';
import { g as getCollection } from './_astro_content_BKvXoyGt.mjs';

const $$Index = createComponent(async ($$result, $$props, $$slots) => {
  const posts = (await getCollection("blog")).sort((a, b) => b.data.date.valueOf() - a.data.date.valueOf()).slice(0, 3);
  function formatDate(date) {
    return date.toLocaleDateString("en-US", { year: "numeric", month: "long", day: "numeric" });
  }
  return renderTemplate`${renderComponent($$result, "Base", $$Base, { "title": "Curtis Apple", "description": "Writing by Curtis Apple.", "data-astro-cid-j7pv25f6": true }, { "default": async ($$result2) => renderTemplate` ${maybeRenderHead()}<section class="hero" data-astro-cid-j7pv25f6> <div class="hero-inner" data-astro-cid-j7pv25f6> <div class="hero-eyebrow" data-astro-cid-j7pv25f6> <span class="eyebrow-line" data-astro-cid-j7pv25f6></span> <span class="eyebrow-text" data-astro-cid-j7pv25f6>Essays &amp; Writing</span> </div> <h1 class="hero-title" data-astro-cid-j7pv25f6>
Words on<br data-astro-cid-j7pv25f6> <em data-astro-cid-j7pv25f6>the edge of things</em> </h1> <p class="hero-sub" data-astro-cid-j7pv25f6>
Curtis Apple writes across fiction, essays, and whatever falls between.
        This is where those things live.
</p> <a href="/writing" class="hero-cta" data-astro-cid-j7pv25f6> <span data-astro-cid-j7pv25f6>Read the archive</span> <span class="cta-arrow" data-astro-cid-j7pv25f6>→</span> </a> </div> <div class="hero-ornament" aria-hidden="true" data-astro-cid-j7pv25f6> <svg viewBox="0 0 400 400" fill="none" xmlns="http://www.w3.org/2000/svg" data-astro-cid-j7pv25f6> <circle cx="200" cy="200" r="180" stroke="currentColor" stroke-width="0.5" opacity="0.15" data-astro-cid-j7pv25f6></circle> <circle cx="200" cy="200" r="120" stroke="currentColor" stroke-width="0.5" opacity="0.1" data-astro-cid-j7pv25f6></circle> <circle cx="200" cy="200" r="60" stroke="currentColor" stroke-width="0.5" opacity="0.08" data-astro-cid-j7pv25f6></circle> <line x1="20" y1="200" x2="380" y2="200" stroke="currentColor" stroke-width="0.5" opacity="0.1" data-astro-cid-j7pv25f6></line> <line x1="200" y1="20" x2="200" y2="380" stroke="currentColor" stroke-width="0.5" opacity="0.1" data-astro-cid-j7pv25f6></line> <line x1="73" y1="73" x2="327" y2="327" stroke="currentColor" stroke-width="0.5" opacity="0.06" data-astro-cid-j7pv25f6></line> <line x1="327" y1="73" x2="73" y2="327" stroke="currentColor" stroke-width="0.5" opacity="0.06" data-astro-cid-j7pv25f6></line> </svg> </div> </section> ${posts.length > 0 && renderTemplate`<section class="recent" data-astro-cid-j7pv25f6> <div class="recent-inner" data-astro-cid-j7pv25f6> <div class="section-label" data-astro-cid-j7pv25f6> <span class="label-line" data-astro-cid-j7pv25f6></span> <span class="label-text" data-astro-cid-j7pv25f6>Recent</span> </div> <div class="post-list" data-astro-cid-j7pv25f6> ${posts.map((post) => renderTemplate`<a${addAttribute(`/writing/${post.slug}`, "href")} class="post-item" data-astro-cid-j7pv25f6> <div class="post-meta" data-astro-cid-j7pv25f6> <span class="post-date" data-astro-cid-j7pv25f6>${formatDate(post.data.date)}</span> ${post.data.tag && renderTemplate`<span class="post-tag" data-astro-cid-j7pv25f6>${post.data.tag}</span>`} </div> <h2 class="post-title" data-astro-cid-j7pv25f6>${post.data.title}</h2> ${post.data.excerpt && renderTemplate`<p class="post-excerpt" data-astro-cid-j7pv25f6>${post.data.excerpt}</p>`} <span class="post-read" data-astro-cid-j7pv25f6>Read →</span> </a>`)} </div> <a href="/writing" class="all-link" data-astro-cid-j7pv25f6>View all writing →</a> </div> </section>`}` })}`;
}, "/home/apple/Documents/curtisapple/src/pages/index.astro", void 0);

const $$file = "/home/apple/Documents/curtisapple/src/pages/index.astro";
const $$url = "";

const _page = /*#__PURE__*/Object.freeze(/*#__PURE__*/Object.defineProperty({
  __proto__: null,
  default: $$Index,
  file: $$file,
  url: $$url
}, Symbol.toStringTag, { value: 'Module' }));

const page = () => _page;

export { page };
