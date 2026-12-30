import { findPage } from "./content.ts";

const titles: { readonly [key: string]: string } = {
  "/": "OwnSecret: your passwords, on a server that can’t read them",
  "/404": "Nothing is kept here · OwnSecret",
};

const pathOf = (url: string): string => {
  const trimmed = url.replace(/[?#].*$/u, "").replace(/\/$/u, "");
  return trimmed === "" ? "/" : trimmed;
};

export const titleFor = (url: string): string => {
  const path = pathOf(url);
  const page = path.startsWith("/docs") ? findPage(path) : undefined;
  return page === undefined ? (titles[path] ?? "OwnSecret") : `${page.title} · OwnSecret`;
};
