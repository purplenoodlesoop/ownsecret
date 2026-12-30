import { useMemo, useState } from "preact/hooks";
import { Mark } from "../sides/Mark.tsx";
import { Sides } from "../sides/Sides.tsx";
import { sealed as paint, seed } from "../app/theme.css.ts";
import * as c from "./cards.css.ts";
import * as s from "./landing.css.ts";
import { hue, SealedCard, Tile, timeOf } from "./pieces.tsx";
import { useSealed } from "./seal.ts";
import { repository } from "../links.ts";

const start = { name: "Moss Bakery", user: "olive", password: "crumb-violet-77" } as const;

type Field = keyof typeof start;

const Tries = ({ tryKey }: { readonly tryKey: () => Promise<boolean> }) => {
  const [tries, setTries] = useState(0);
  const attempt = async () => {
    if (!(await tryKey())) {
      setTries((before) => before + 1);
    }
  };
  return (
    <>
      <span class={c.said} role="status">
        {tries > 0 && `${tries} ${tries === 1 ? "key" : "keys"} tried, still shut`}
      </span>
      <button
        key={tries}
        type="button"
        class={tries > 0 ? `${c.sealedPress} ${c.refused}` : c.sealedPress}
        onClick={() => {
          attempt().catch(() => undefined);
        }}
      >
        Try a key on it
      </button>
    </>
  );
};

export const Secret = () => {
  const [entry, setEntry] = useState<{ readonly [key in Field]: string }>(start);
  const content = useMemo(
    () => ({ name: entry.name, fields: { user: entry.user, password: entry.password } }),
    [entry],
  );
  const { sealed, tryKey } = useSealed(content);
  const typed = (field: Field) => ({
    value: entry[field],
    maxLength: 28,
    autocomplete: "off",
    autocapitalize: "off" as const,
    spellcheck: false,
    "data-1p-ignore": true,
    "data-lpignore": "true",
    onInput: (event: { readonly currentTarget: HTMLInputElement }) => {
      const { value } = event.currentTarget;
      setEntry((before) => ({ ...before, [field]: value }));
    },
  });
  return (
    <Sides
      isFirst
      words={
        <>
          <header class={s.header}>
            <a class={s.home} href="/">
              <Mark ring={seed} heart={seed} size={34} />
              OwnSecret
            </a>
            <nav class={s.nav} aria-label="Main">
              <a href="/docs">Docs</a>
              <a href={repository}>GitHub</a>
            </nav>
          </header>
          <h1 class={s.title}>Your passwords, on a server that can’t read them</h1>
        </>
      }
      tall="23.25rem"
      after={
        <>
          <p>
            OwnSecret is a password manager with a server you run yourself. Your devices seal every
            entry before it leaves them, and nobody can read it on the server, not even you.
          </p>
          <div class={s.actions}>
            <a class={c.press} href="#get">
              Get OwnSecret
            </a>
            <a class={s.quiet} href="/docs/server">
              Run the server
            </a>
          </div>
          <p class={s.aside}>
            The card here is really sealed, by your browser, with AES-GCM and a key that never
            leaves this tab. The app does it with XChaCha20-Poly1305 and{" "}
            <a href="/docs/security">post-quantum keys</a>.
          </p>
        </>
      }
      yours={
        <>
          <label class={c.headEdit} style={hue(entry.name)}>
            <Tile name={entry.name} isBig />
            <span>
              <input class={c.headName} type="text" aria-label="Name" {...typed("name")} />
              <span class={c.headUnder}>Change it, it’s yours</span>
            </span>
          </label>
          <label class={c.field}>
            <span class={c.label}>User name</span>
            <input class={c.value} type="text" {...typed("user")} />
          </label>
          <label class={c.field}>
            <span class={c.label}>Password</span>
            <input class={c.value} type="text" {...typed("password")} />
          </label>
        </>
      }
      said={
        <>
          <span class={s.serverHome}>
            <Mark ring={paint.ink} heart={paint.ink} size={34} />
            Your server
          </span>
          <p class={s.title}>Your server keeps them all and can’t read a single one</p>
          <p>
            What reaches your server is already sealed. It can see that this is yours, how big it is
            and when it changed, while even the name is under the seal.
          </p>
        </>
      }
      kept={
        <SealedCard sealed={sealed}>
          <dl class={c.facts}>
            <div>
              <dt>whose</dt>
              <dd>olive@tidepool.example</dd>
            </div>
            <div>
              <dt>size</dt>
              <dd>{sealed?.size ?? 0} bytes</dd>
            </div>
            <div>
              <dt>version</dt>
              <dd>{sealed?.version ?? 0}</dd>
            </div>
            <div>
              <dt>changed</dt>
              <dd>{sealed === undefined ? "" : timeOf(sealed.at)}</dd>
            </div>
          </dl>
          <Tries tryKey={tryKey} />
        </SealedCard>
      }
    />
  );
};
