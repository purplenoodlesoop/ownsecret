import { useMemo, useState } from "preact/hooks";
import { Sides } from "../sides/Sides.tsx";
import * as c from "./cards.css.ts";
import { useCode } from "./code.ts";
import * as s from "./landing.css.ts";
import { dayAfter, Head, SealedCard, Tile, Voice } from "./pieces.tsx";
import { useSealed } from "./seal.ts";

export const Filling = () => {
  const [isFilled, setFilled] = useState(false);
  return (
    <Sides
      tall="25.5rem"
      words={
        <>
          <h2>It fills itself in where it belongs</h2>
          <p>
            Open a site or an app, and your device offers the entry that goes with it. A look, a
            finger or your passcode, and you’re in. A page that only pretends to be the one you know
            has another address, and your password isn’t offered for that one.
          </p>
          <p>
            That works on Android and on the Mac. <a href="/docs/filling-in">Where exactly</a>
          </p>
        </>
      }
      yours={
        <>
          <div class={s.site}>
            <span class={s.address}>mossbakery.example</span>
            <span class={s.siteName}>Good morning</span>
            <span class={isFilled ? s.siteFilled : s.siteField}>
              {isFilled ? "olive" : "User name"}
            </span>
            <span class={isFilled ? s.siteFilled : s.siteField}>
              {isFilled ? "•••••••••••••••" : "Password"}
            </span>
          </div>
          <button
            type="button"
            class={c.pressed}
            aria-pressed={isFilled}
            onClick={() => {
              setFilled(!isFilled);
            }}
          >
            <span class={c.row}>
              <Tile name="Moss Bakery" />
              <span class={c.grow}>
                <span class={c.name}>{isFilled ? "Filled in" : "Moss Bakery"}</span>
                <span class={c.label}>{isFilled ? "Once more?" : "olive"}</span>
              </span>
            </span>
          </button>
        </>
      }
      said={
        <Voice says="Your server isn’t even asked">
          Your device fills in from a sealed copy that it keeps for itself, so this works just as
          well while your server is switched off.
        </Voice>
      }
      kept={<div class={s.quietCard}>Nothing came by</div>}
    />
  );
};

const cinema = "Northlight Cinema";
const secret = "an invented secret for the page";
const around = 2 * Math.PI * 14;

export const Codes = () => {
  const running = useCode(secret);
  const [isCopied, setCopied] = useState(false);
  const content = useMemo(
    () => ({ name: cinema, fields: { user: "olive", password: "reel-otter-40", code: secret } }),
    [],
  );
  const { sealed } = useSealed(content);
  const code = running?.code ?? "······";
  const copy = async () => {
    await navigator.clipboard.writeText(code);
    setCopied(true);
    setTimeout(() => {
      setCopied(false);
    }, 1300);
  };
  return (
    <Sides
      tall="19rem"
      words={
        <>
          <h2>The six digits live there too</h2>
          <p>
            Some sites want a one-time code after the password. Show OwnSecret a picture of their QR
            code once, and from then on the entry has the code that counts right now. Touch it, and
            it’s copied.
          </p>
        </>
      }
      yours={
        <>
          <Head name={cinema} under="northlight.example" />
          <button
            type="button"
            class={c.pressed}
            onClick={() => {
              copy().catch(() => undefined);
            }}
          >
            <span class={isCopied ? `${c.label} ${s.said}` : c.label}>
              {isCopied ? "Copied" : "One-time code"}
            </span>
            <span class={c.row}>
              <span class={c.digits}>
                {code.slice(0, 3)} {code.slice(3)}
              </span>
              <svg class={s.ring} width="34" height="34" viewBox="0 0 34 34" aria-hidden="true">
                <circle cx="17" cy="17" r="14" fill="none" stroke="#8883" stroke-width="4" />
                <circle
                  cx="17"
                  cy="17"
                  r="14"
                  fill="none"
                  stroke="#b026ff"
                  stroke-width="4"
                  stroke-linecap="round"
                  stroke-dasharray={around}
                  stroke-dashoffset={around * (1 - (running?.left ?? 30) / 30)}
                />
              </svg>
              <span class={s.left}>{running?.left ?? 30} s</span>
            </span>
          </button>
        </>
      }
      said={
        <Voice says="Nothing says there’s a code in it">
          A login, a card number, a note or a picture all reach your server as one sealed thing
          each, with no word about what kind of thing it is.
        </Voice>
      }
      kept={<SealedCard sealed={sealed} />}
    />
  );
};

const kept = [
  { name: "Fern & Fig", under: "fernandfig.example", id: "7c1e09", size: 236, changed: "3 May" },
  { name: "Kite Air", under: "kiteair.example", id: "b20f5d", size: 251, changed: "19 June" },
  { name: "Library card", under: "0042 7719", id: "41ea73", size: 188, changed: "8 October" },
] as const;

export const Undo = () => {
  const [gone, setGone] = useState<readonly string[]>([]);
  const turn = (name: string) => {
    setGone((before) =>
      before.includes(name) ? before.filter((other) => other !== name) : [...before, name],
    );
  };
  return (
    <Sides
      tall="15.7rem"
      words={
        <>
          <h2>Go on, delete one</h2>
          <p>
            It comes back for 30 days, just as it was. And if you only changed it, the entry still
            knows its last ten versions, so the password you replaced a moment too early isn’t lost.
          </p>
        </>
      }
      yours={kept.map(({ name, under }) => {
        const isGone = gone.includes(name);
        return (
          <button
            key={name}
            type="button"
            class={c.pressed}
            aria-label={isGone ? `Bring ${name} back` : `Delete ${name}`}
            onClick={() => {
              turn(name);
            }}
          >
            <span class={c.row}>
              <Tile name={name} />
              <span class={c.grow}>
                <span class={isGone ? `${c.name} ${s.deletedName}` : c.name}>{name}</span>
                <span class={isGone ? `${c.label} ${s.said}` : c.label}>
                  {isGone ? "Bring back · 30 days left" : under}
                </span>
              </span>
            </span>
          </button>
        );
      })}
      said={
        <Voice says="Something went, and it can’t tell what">
          Your server keeps earlier versions and deleted entries under the same kind of seal. It
          sees how many there are, how big they are and when they came, and after 30 days it throws
          them away.
        </Voice>
      }
      kept={kept.map(({ name, id, size, changed }) => {
        const isGone = gone.includes(name);
        return (
          <div key={name} class={`${c.sealedCard} ${c.slim}`}>
            <span class={c.facts}>
              <span class={c.name}>{isGone ? "deleted just now" : `${size} bytes`}</span>
              <span class={c.sealedLabel}>
                {isGone ? `kept until ${dayAfter(30)}` : `${id}, changed ${changed}`}
              </span>
            </span>
          </div>
        );
      })}
    />
  );
};
