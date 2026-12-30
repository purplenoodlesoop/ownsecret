import { useState } from "preact/hooks";
import { specification } from "../links.ts";
import * as c from "./cards.css.ts";
import * as s from "./landing.css.ts";

const command = `nix run github:purplenoodlesoop/ownsecret#ownsecret-server -- serve \\
  --database ./ownsecret.db --allow-address you@example.org \\
  --page "$(nix build --no-link --print-out-paths \\
    github:purplenoodlesoop/ownsecret#ownsecret-web)"`;

export const Server = () => {
  const [isCopied, setCopied] = useState(false);
  const copy = async () => {
    await navigator.clipboard.writeText(command);
    setCopied(true);
    setTimeout(() => {
      setCopied(false);
    }, 1300);
  };
  return (
    <section class={s.server} id="server">
      <div class={s.lead}>
        <h2 class={s.leadTitle}>And this whole side is yours as well</h2>
        <p class={s.leadText}>
          The server is one program with one file, on a machine that belongs to you or to a friend.
          You say who may sign up on it. Before you trust it with anything, hear it out.
        </p>
      </div>
      <div class={s.speech}>
        <div class={s.bubble}>
          <h3 class={s.bubbleTitle}>What I get to know</h3>
          <p>
            Your email address, which is only your name here, since I never send mail. What your
            devices call themselves and when each of them joined.
          </p>
          <p>
            How many entries you have, how big each is and when it changes, with its earlier
            versions and what you’ve deleted. Whom you share an entry with, and how many links lead
            to it.
          </p>
          <p>
            What’s in an entry, what it’s called and what its fields are is sealed before I see it.
          </p>
        </div>
        <div class={s.bubble}>
          <h3 class={s.bubbleTitle}>What I could still do to you</h3>
          <p>I can hold back what I keep, or lose it, so make a copy of my file now and then.</p>
          <p>
            And when you use OwnSecret in a browser, that page comes from me. If somebody took me
            over, they could send you a page that reads what you open in it. The apps get no code
            from me, so prefer them wherever you can.
          </p>
          <p>
            <a href="/docs/security">The whole of it</a>, or byte by byte in the{" "}
            <a href={specification}>specification</a>.
          </p>
        </div>
        <div class={s.shell}>
          <div class={s.shellRow}>
            <span>On Linux or a Mac, with Nix</span>
            <button
              type="button"
              class={c.sealedPress}
              onClick={() => {
                copy().catch(() => undefined);
              }}
            >
              {isCopied ? "Copied" : "Copy"}
            </button>
          </div>
          <pre class={s.command} tabIndex={0}>
            <code>{command}</code>
          </pre>
          <p class={s.shellRow}>
            <span>
              The apps want https, so it needs something with a certificate in front. On NixOS it’s
              a module, and <a href="/docs/server">the guide</a> has both in full.
            </span>
          </p>
        </div>
      </div>
    </section>
  );
};
