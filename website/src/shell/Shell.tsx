import type { ComponentChildren } from "preact";
import { useEffect } from "preact/hooks";
import { useLocation } from "preact-iso";
import { seed } from "../app/theme.css.ts";
import * as l from "../landing/landing.css.ts";
import { repository } from "../links.ts";
import { Mark } from "../sides/Mark.tsx";
import { titleFor } from "../titles.ts";
import * as s from "./shell.css.ts";

/** What a browser does by itself when it loads a page, for one that came without loading. */
const arrive = (path: string): void => {
  document.title = titleFor(path);
  if (location.hash !== "") {
    document.querySelector(location.hash)?.scrollIntoView();
  }
};

/** The first page has a header of its own, since it has two sides. */
export const Shell = ({ children }: { readonly children: ComponentChildren }) => {
  const { path } = useLocation();
  useEffect(() => {
    arrive(path);
  }, [path]);
  return (
    <>
      <a class={s.skip} href="#main">
        Skip to the text
      </a>
      {path !== "/" && (
        <header class={s.header}>
          <a class={l.home} href="/">
            <Mark ring={seed} heart={seed} size={34} />
            OwnSecret
          </a>
          <nav class={l.nav} aria-label="Main">
            <a href="/docs" aria-current={path.startsWith("/docs") ? "page" : undefined}>
              Docs
            </a>
            <a href={repository}>GitHub</a>
          </nav>
        </header>
      )}
      <main id="main">{children}</main>
    </>
  );
};
