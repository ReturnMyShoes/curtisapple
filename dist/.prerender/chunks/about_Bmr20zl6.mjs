import { c as createComponent, $ as $$Base } from './Base_rLcANDuf.mjs';
import 'piccolore';
import { r as renderComponent, a as renderTemplate, m as maybeRenderHead } from './prerender_DzIM8Ek2.mjs';

const $$About = createComponent(($$result, $$props, $$slots) => {
  return renderTemplate`${renderComponent($$result, "Base", $$Base, { "title": "About", "description": "About Curtis Apple — writer.", "data-astro-cid-kh7btl4r": true }, { "default": ($$result2) => renderTemplate` ${maybeRenderHead()}<section class="about-page" data-astro-cid-kh7btl4r> <div class="page-inner" data-astro-cid-kh7btl4r> <aside class="about-sidebar" data-astro-cid-kh7btl4r> <div class="sidebar-label" data-astro-cid-kh7btl4r> <span class="label-line" data-astro-cid-kh7btl4r></span> <span class="label-text" data-astro-cid-kh7btl4r>About</span> </div> <div class="sidebar-ornament" aria-hidden="true" data-astro-cid-kh7btl4r> <svg viewBox="0 0 200 200" fill="none" xmlns="http://www.w3.org/2000/svg" data-astro-cid-kh7btl4r> <rect x="10" y="10" width="180" height="180" stroke="currentColor" stroke-width="0.5" opacity="0.2" data-astro-cid-kh7btl4r></rect> <rect x="30" y="30" width="140" height="140" stroke="currentColor" stroke-width="0.5" opacity="0.15" data-astro-cid-kh7btl4r></rect> <rect x="50" y="50" width="100" height="100" stroke="currentColor" stroke-width="0.5" opacity="0.1" data-astro-cid-kh7btl4r></rect> <circle cx="100" cy="100" r="30" stroke="currentColor" stroke-width="0.5" opacity="0.15" data-astro-cid-kh7btl4r></circle> <line x1="10" y1="100" x2="190" y2="100" stroke="currentColor" stroke-width="0.5" opacity="0.1" data-astro-cid-kh7btl4r></line> <line x1="100" y1="10" x2="100" y2="190" stroke="currentColor" stroke-width="0.5" opacity="0.1" data-astro-cid-kh7btl4r></line> </svg> </div> </aside> <div class="about-body" data-astro-cid-kh7btl4r> <h1 class="about-title" data-astro-cid-kh7btl4r>Curtis Apple</h1> <div class="about-prose" data-astro-cid-kh7btl4r> <p data-astro-cid-kh7btl4r>
Curtis Apple is a writer interested in the edges of things —
            the threshold moments, the in-between places, the thoughts that
            resist easy categorization.
</p> <p data-astro-cid-kh7btl4r>
This site collects essays, fiction, and occasional
            thinking-out-loud. Topics range from the personal to the
            philosophical, with stops in between.
</p> <p data-astro-cid-kh7btl4r>
When not writing, he can probably be found reading, wandering,
            or staring at something for too long.
</p> </div> <div class="about-rule" data-astro-cid-kh7btl4r></div> <div class="about-contact" data-astro-cid-kh7btl4r> <span class="contact-label" data-astro-cid-kh7btl4r>Contact</span> <a href="mailto:hello@curtisapple.com" class="contact-link" data-astro-cid-kh7btl4r>
hello@curtisapple.com
</a> </div> </div> </div> </section> ` })}`;
}, "/home/apple/Documents/curtisapple/src/pages/about.astro", void 0);

const $$file = "/home/apple/Documents/curtisapple/src/pages/about.astro";
const $$url = "/about";

const _page = /*#__PURE__*/Object.freeze(/*#__PURE__*/Object.defineProperty({
  __proto__: null,
  default: $$About,
  file: $$file,
  url: $$url
}, Symbol.toStringTag, { value: 'Module' }));

const page = () => _page;

export { page };
