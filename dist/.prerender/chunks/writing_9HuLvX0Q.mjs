import { c as createComponent, $ as $$Base } from './Base_rLcANDuf.mjs';
import 'piccolore';
import { r as renderComponent, a as renderTemplate, m as maybeRenderHead, c as addAttribute } from './prerender_DzIM8Ek2.mjs';
import { g as getCollection } from './_astro_content_BKvXoyGt.mjs';

const $$Writing = createComponent(async ($$result, $$props, $$slots) => {
  const posts = (await getCollection("blog")).sort((a, b) => b.data.date.valueOf() - a.data.date.valueOf());
  function formatDate(date) {
    return date.toLocaleDateString("en-US", { year: "numeric", month: "long", day: "numeric" });
  }
  const byYear = {};
  for (const post of posts) {
    const y = post.data.date.getFullYear().toString();
    if (!byYear[y]) byYear[y] = [];
    byYear[y].push(post);
  }
  const years = Object.keys(byYear).sort((a, b) => Number(b) - Number(a));
  return renderTemplate`${renderComponent($$result, "Base", $$Base, { "title": "Writing", "description": "All essays and writing by Curtis Apple.", "data-astro-cid-fiz4ill5": true }, { "default": async ($$result2) => renderTemplate` ${maybeRenderHead()}<section class="writing-page" data-astro-cid-fiz4ill5> <div class="page-inner" data-astro-cid-fiz4ill5> <header class="page-header" data-astro-cid-fiz4ill5> <div class="page-eyebrow" data-astro-cid-fiz4ill5> <span class="eyebrow-line" data-astro-cid-fiz4ill5></span> <span class="eyebrow-text" data-astro-cid-fiz4ill5>Archive</span> </div> <h1 class="page-title" data-astro-cid-fiz4ill5>Writing</h1> <p class="page-sub" data-astro-cid-fiz4ill5>Essays, fiction, and thinking out loud.</p> </header> ${posts.length === 0 ? renderTemplate`<div class="empty" data-astro-cid-fiz4ill5> <p data-astro-cid-fiz4ill5>Nothing here yet. Check back soon.</p> </div>` : renderTemplate`<div class="years" data-astro-cid-fiz4ill5> ${years.map((year) => renderTemplate`<div class="year-group" data-astro-cid-fiz4ill5> <div class="year-label" data-astro-cid-fiz4ill5>${year}</div> <div class="year-posts" data-astro-cid-fiz4ill5> ${byYear[year].map((post) => renderTemplate`<a${addAttribute(`/writing/${post.slug}`, "href")} class="post-row" data-astro-cid-fiz4ill5> <span class="post-row-date" data-astro-cid-fiz4ill5>${formatDate(post.data.date)}</span> <span class="post-row-title" data-astro-cid-fiz4ill5>${post.data.title}</span> ${post.data.tag && renderTemplate`<span class="post-row-tag" data-astro-cid-fiz4ill5>${post.data.tag}</span>`} </a>`)} </div> </div>`)} </div>`} </div> </section> ` })}`;
}, "/home/apple/Documents/curtisapple/src/pages/writing.astro", void 0);

const $$file = "/home/apple/Documents/curtisapple/src/pages/writing.astro";
const $$url = "/writing";

const _page = /*#__PURE__*/Object.freeze(/*#__PURE__*/Object.defineProperty({
  __proto__: null,
  default: $$Writing,
  file: $$file,
  url: $$url
}, Symbol.toStringTag, { value: 'Module' }));

const page = () => _page;

export { page };
