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
          You run the server yourself. It’s one program with one file, on a machine of yours or of a
          friend, and whoever runs it says who may sign up. The makers of OwnSecret run no server
          for you and never see what you keep. All that the apps hear from them is that there’s a
          newer version.
        </p>
      </div>
      <div class={s.speech}>
        <div class={s.bubble}>
          <h3 class={s.bubbleTitle}>What your server can see</h3>
          <p>
            The email address you sign up with, which is only a name to it, since it never sends
            mail, and what your devices call themselves and when each of them joined.
          </p>
          <p>
            It also sees how many entries you have, how big each one is and when it changes, earlier
            versions and deleted ones included, and whom you share an entry with and how many links
            lead to it.
          </p>
          <p>
            What’s in an entry, what it’s called and what its fields are never gets there unsealed.
          </p>
        </div>
        <div class={s.bubble}>
          <h3 class={s.bubbleTitle}>What could still go wrong</h3>
          <p>
            A server can hold back what it keeps, or lose it, so make a copy of its file now and
            then.
          </p>
          <p>
            When you use OwnSecret in a browser, the page comes from your server too. Somebody who
            broke into it could send you a page that reads what you open there. The apps take no
            code from the server, so prefer them wherever you can.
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
