import { c as createComponent, $ as $$Base } from './Base_rLcANDuf.mjs';
import 'piccolore';
import { r as renderComponent, a as renderTemplate, m as maybeRenderHead, b as renderSlot } from './prerender_DzIM8Ek2.mjs';
import { g as getCollection } from './_astro_content_BKvXoyGt.mjs';

const $$Post = createComponent(($$result, $$props, $$slots) => {
  const Astro2 = $$result.createAstro($$props, $$slots);
  Astro2.self = $$Post;
  const { title, date, tag, excerpt } = Astro2.props;
  function formatDate(d) {
    return d.toLocaleDateString("en-US", { year: "numeric", month: "long", day: "numeric" });
  }
  return renderTemplate`${renderComponent($$result, "Base", $$Base, { "title": title, "description": excerpt ?? `${title} — Curtis Apple`, "data-astro-cid-gvpn4u4b": true }, { "default": ($$result2) => renderTemplate` ${maybeRenderHead()}<article class="post-page" data-astro-cid-gvpn4u4b> <div class="post-inner" data-astro-cid-gvpn4u4b> <header class="post-header" data-astro-cid-gvpn4u4b> <div class="post-meta" data-astro-cid-gvpn4u4b> <span class="post-date" data-astro-cid-gvpn4u4b>${formatDate(date)}</span> ${tag && renderTemplate`<span class="post-tag" data-astro-cid-gvpn4u4b>${tag}</span>`} </div> <h1 class="post-title" data-astro-cid-gvpn4u4b>${title}</h1> ${excerpt && renderTemplate`<p class="post-excerpt" data-astro-cid-gvpn4u4b>${excerpt}</p>`} <div class="post-rule" data-astro-cid-gvpn4u4b></div> </header> <div class="post-body prose" data-astro-cid-gvpn4u4b> ${renderSlot($$result2, $$slots["default"])} </div> <footer class="post-footer" data-astro-cid-gvpn4u4b> <a href="/writing" class="back-link" data-astro-cid-gvpn4u4b>← Back to writing</a> </footer> </div> </article> ` })}`;
}, "/home/apple/Documents/curtisapple/src/layouts/Post.astro", void 0);

async function getStaticPaths() {
  const posts = await getCollection("blog");
  return posts.map((post) => ({
    params: { slug: post.slug },
    props: { post }
  }));
}
const $$slug = createComponent(async ($$result, $$props, $$slots) => {
  const Astro2 = $$result.createAstro($$props, $$slots);
  Astro2.self = $$slug;
  const { post } = Astro2.props;
  const { Content } = await post.render();
  return renderTemplate`${renderComponent($$result, "Post", $$Post, { "title": post.data.title, "date": post.data.date, "tag": post.data.tag, "excerpt": post.data.excerpt }, { "default": async ($$result2) => renderTemplate` ${renderComponent($$result2, "Content", Content, {})} ` })}`;
}, "/home/apple/Documents/curtisapple/src/pages/writing/[slug].astro", void 0);

const $$file = "/home/apple/Documents/curtisapple/src/pages/writing/[slug].astro";
const $$url = "/writing/[slug]";

const _page = /*#__PURE__*/Object.freeze(/*#__PURE__*/Object.defineProperty({
  __proto__: null,
  default: $$slug,
  file: $$file,
  getStaticPaths,
  url: $$url
}, Symbol.toStringTag, { value: 'Module' }));

const page = () => _page;

export { page };
