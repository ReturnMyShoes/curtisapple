import { A as AstroError, I as InvalidComponentArgs, m as maybeRenderHead, c as addAttribute, a as renderTemplate, d as renderHead, r as renderComponent, b as renderSlot } from './prerender_DzIM8Ek2.mjs';
import 'piccolore';
import 'clsx';

function validateArgs(args) {
  if (args.length !== 3) return false;
  if (!args[0] || typeof args[0] !== "object") return false;
  return true;
}
function baseCreateComponent(cb, moduleId, propagation) {
  const name = moduleId?.split("/").pop()?.replace(".astro", "") ?? "";
  const fn = (...args) => {
    if (!validateArgs(args)) {
      throw new AstroError({
        ...InvalidComponentArgs,
        message: InvalidComponentArgs.message(name)
      });
    }
    return cb(...args);
  };
  Object.defineProperty(fn, "name", { value: name, writable: false });
  fn.isAstroComponentFactory = true;
  fn.moduleId = moduleId;
  fn.propagation = propagation;
  return fn;
}
function createComponentWithOptions(opts) {
  const cb = baseCreateComponent(opts.factory, opts.moduleId, opts.propagation);
  return cb;
}
function createComponent(arg1, moduleId, propagation) {
  if (typeof arg1 === "function") {
    return baseCreateComponent(arg1, moduleId, propagation);
  } else {
    return createComponentWithOptions(arg1);
  }
}

const $$Nav = createComponent(($$result, $$props, $$slots) => {
  const Astro2 = $$result.createAstro($$props, $$slots);
  Astro2.self = $$Nav;
  const nav = [
    { href: "/", label: "Home" },
    { href: "/writing", label: "Writing" },
    { href: "/about", label: "About" }
  ];
  const current = Astro2.url.pathname;
  return renderTemplate`${maybeRenderHead()}<header class="site-header" data-astro-cid-dmqpwcec> <div class="header-inner" data-astro-cid-dmqpwcec> <a href="/" class="wordmark" data-astro-cid-dmqpwcec>Curtis Apple</a> <nav class="site-nav" data-astro-cid-dmqpwcec> ${nav.map(({ href, label }) => renderTemplate`<a${addAttribute(href, "href")}${addAttribute(["nav-link", { active: current === href || href !== "/" && current.startsWith(href) }], "class:list")} data-astro-cid-dmqpwcec> ${label} </a>`)} </nav> </div> </header>`;
}, "/home/apple/Documents/curtisapple/src/components/Nav.astro", void 0);

const $$Footer = createComponent(($$result, $$props, $$slots) => {
  const year = (/* @__PURE__ */ new Date()).getFullYear();
  return renderTemplate`${maybeRenderHead()}<footer class="site-footer" data-astro-cid-sz7xmlte> <div class="footer-inner" data-astro-cid-sz7xmlte> <span class="footer-name" data-astro-cid-sz7xmlte>Curtis Apple</span> <span class="footer-sep" data-astro-cid-sz7xmlte>—</span> <span class="footer-copy" data-astro-cid-sz7xmlte>&copy; ${year}</span> </div> </footer>`;
}, "/home/apple/Documents/curtisapple/src/components/Footer.astro", void 0);

const $$Base = createComponent(($$result, $$props, $$slots) => {
  const Astro2 = $$result.createAstro($$props, $$slots);
  Astro2.self = $$Base;
  const { title = "Curtis Apple", description = "Writing by Curtis Apple." } = Astro2.props;
  const fullTitle = title === "Curtis Apple" ? title : `${title} — Curtis Apple`;
  return renderTemplate`<html lang="en"> <head><meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0"><meta name="description"${addAttribute(description, "content")}><title>${fullTitle}</title><link rel="icon" type="image/svg+xml" href="/favicon.svg">${renderHead()}</head> <body> ${renderComponent($$result, "Nav", $$Nav, {})} <main> ${renderSlot($$result, $$slots["default"])} </main> ${renderComponent($$result, "Footer", $$Footer, {})} </body></html>`;
}, "/home/apple/Documents/curtisapple/src/layouts/Base.astro", void 0);

export { $$Base as $, createComponent as c };
