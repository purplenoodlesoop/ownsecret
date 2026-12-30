import { hydrate, prerender as ssr } from "preact-iso";
import { App } from "./app/App.tsx";
import { titleFor } from "./titles.ts";

if ("document" in globalThis) {
  const root = globalThis.document.querySelector("#app");
  if (root !== null) {
    hydrate(<App />, root);
  }
}

export const prerender = async (data: { readonly url: string }) => {
  const { html, links } = await ssr(<App />);
  return { html, links, head: { title: titleFor(data.url), lang: "en" } };
};
