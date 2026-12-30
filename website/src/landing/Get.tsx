import type { ComponentChildren } from "preact";
import { apps, licence, repository } from "../links.ts";
import * as c from "./cards.css.ts";
import * as s from "./landing.css.ts";
import { hue } from "./pieces.tsx";

const Way = ({
  href,
  name,
  under,
  children,
}: {
  readonly href: string;
  readonly name: string;
  readonly under: string;
  readonly children: ComponentChildren;
}) => (
  <a class={c.head} style={hue(name)} href={href}>
    <span class={c.row}>
      <span class={c.bigTile}>
        <svg
          width="26"
          height="26"
          viewBox="0 0 24 24"
          fill="none"
          stroke="currentColor"
          stroke-width="2.4"
          stroke-linecap="round"
          stroke-linejoin="round"
          aria-hidden="true"
        >
          {children}
        </svg>
      </span>
      <span class={c.grow}>
        <span class={c.headName}>{name}</span>
        <span class={c.headUnder}>{under}</span>
      </span>
    </span>
  </a>
);

export const Get = () => (
  <>
    <section class={s.get} id="get">
      <div class={s.getWords}>
        <h2 class={s.getTitle}>Take your side with you</h2>
        <p>
          Newer versions come by themselves on Android, and on a Mac from macOS 26 on. An iPhone app
          is on its way, and in a browser it’s enough to open your server’s address.
        </p>
        <p>
          If your passwords are in KeePass now, bring the file. OwnSecret{" "}
          <a href="/docs/import">reads it</a> and leaves it as it is.
        </p>
        <p>
          OwnSecret is young, and nobody but its authors has looked its security over. All of it is{" "}
          <a href={repository}>open to read</a>.
        </p>
      </div>
      <div class={s.getCards}>
        <Way href={apps.mac} name="Mac" under="Notarized by Apple">
          <rect x="4" y="5" width="16" height="11" rx="2.5" />
          <path d="M2.5 19.5h19" />
        </Way>
        <Way href={apps.android} name="Android" under="An APK to install by hand">
          <rect x="6.5" y="2.5" width="11" height="19" rx="3" />
          <path d="M11 18.2h2" />
        </Way>
        <Way href="/docs/server" name="Your server" under="On NixOS, or with Nix">
          <rect x="3.5" y="4" width="17" height="7" rx="2.5" />
          <rect x="3.5" y="13" width="17" height="7" rx="2.5" />
          <path d="M7.5 7.5h.01M7.5 16.5h.01" />
        </Way>
      </div>
    </section>
    <footer class={s.footer}>
      <span>OwnSecret</span>
      <a href="/docs">Docs</a>
      <a href={repository}>GitHub</a>
      <a href={licence}>MIT licence</a>
    </footer>
  </>
);
