import { useMemo, useState } from "preact/hooks";
import { Sides } from "../sides/Sides.tsx";
import * as c from "./cards.css.ts";
import * as s from "./landing.css.ts";
import { Head, SealedCard, Tile, Voice } from "./pieces.tsx";
import { useSealed } from "./seal.ts";

const cabin = "Wi-Fi at the cabin";
const page = "https://vault.example.org/";
const opener = "#link/9d40c2…/mB7xQe2v…";

export const Sharing = () => {
  const [hasLink, setLink] = useState(true);
  const [afresh, setAfresh] = useState(0);
  const content = useMemo(
    () => ({ name: cabin, fields: { password: "woodsmoke-1987", afresh: String(afresh) } }),
    [afresh],
  );
  const { sealed } = useSealed(content);
  const turn = () => {
    if (hasLink) {
      setAfresh(afresh + 1);
    }
    setLink(!hasLink);
  };
  return (
    <Sides
      tall="22rem"
      words={
        <>
          <h2>Share one entry and keep the rest to yourself</h2>
          <p>
            Invite somebody on your server, and the entry shows up among theirs, to read and never
            to change. For anybody else make a link, which opens this one entry in a browser until
            you take it back.
          </p>
          <p>Taking it back seals the entry afresh. What they’ve already read, they’ve read.</p>
        </>
      }
      yours={
        <>
          <Head name={cabin} under="Shared with Ida" />
          <button type="button" class={c.pressed} onClick={turn}>
            <span class={c.label}>{hasLink ? "Link made" : "Nobody can open it by link"}</span>
            <span class={`${c.name} ${s.said}`}>{hasLink ? "Take it back" : "Make a link"}</span>
            <code class={s.link}>
              {hasLink ? (
                <>
                  {page}
                  <strong>{opener}</strong>
                </>
              ) : (
                "…"
              )}
            </code>
          </button>
        </>
      }
      said={
        <Voice says="It passes the entry on without the key">
          Your server does know that ida@harbour.example has this entry too, and that there’s a link
          to it. What opens it stands behind the # of the address, and browsers keep that to
          themselves.
        </Voice>
      }
      kept={
        <SealedCard sealed={sealed}>
          <dl class={c.facts}>
            <div>
              <dt>shared with</dt>
              <dd>ida@harbour.example</dd>
            </div>
            <div>
              <dt>links</dt>
              <dd>{hasLink ? 1 : 0}</dd>
            </div>
          </dl>
        </SealedCard>
      }
    />
  );
};

const honest = "481 207";
const forged = "930 552";
const inside = ["Fern & Fig", "Kite Air", "Moss Bakery"] as const;

type Join = "asking" | "in" | "away";

export const Devices = () => {
  const [join, setJoin] = useState<Join>("asking");
  const [isForged, setForged] = useState(false);
  const isOver = join !== "asking";
  const outcome = {
    asking: "It should be showing this code",
    in: "It’s in",
    away: "Turned away",
  }[join];
  return (
    <Sides
      tall="20.5rem"
      words={
        <>
          <h2>A new device asks one you already have</h2>
          <p>
            There’s no master password to think up. Your phone and the new laptop show the same six
            digits, you say yes, and everything is there. When one gets lost, you cut it off, and
            all that you have is sealed afresh for the others.
          </p>
        </>
      }
      yours={
        <>
          <div class={`${c.card} ${s.phone}`}>
            <span class={c.label}>On your phone</span>
            <span class={c.name}>Olive’s laptop wants in</span>
            <span class={c.label}>{outcome}</span>
            <span class={c.digits}>{honest}</span>
            <span class={s.both}>
              <button
                type="button"
                class={c.press}
                onClick={() => {
                  setJoin(isOver ? "asking" : isForged ? "away" : "in");
                }}
              >
                {isOver ? "Ask again" : isForged ? "Turn it away" : "Let it in"}
              </button>
            </span>
          </div>
          <div class={c.card}>
            <span class={c.label}>On the laptop</span>
            {join === "in" ? (
              <span class={`${s.tiles} ${c.arrives}`}>
                {inside.map((name) => (
                  <Tile key={name} name={name} />
                ))}
              </span>
            ) : (
              <span class={c.digits}>{join === "away" ? "–" : isForged ? forged : honest}</span>
            )}
          </div>
        </>
      }
      said={
        <Voice says="If it meddled, you would see it">
          The server carries what the two say to each other. The digits are made of both their keys,
          so with a key of its own in between, your screens would show different ones.
        </Voice>
      }
      kept={
        <>
          <div class={`${c.sealedCard} ${s.phone}`}>
            <span class={c.facts}>
              <span class={c.name}>Olive’s phone</span>
              <span class={c.sealedLabel}>here since 3 May</span>
            </span>
            <span class={c.grow} />
            <button
              type="button"
              class={c.sealedPress}
              aria-pressed={isForged}
              onClick={() => {
                setForged(!isForged);
                setJoin("asking");
              }}
            >
              {isForged ? "Behave again" : "Slip in a false key"}
            </button>
          </div>
          <div class={c.sealedCard}>
            <span class={c.facts}>
              <span class={c.name}>Olive’s laptop</span>
              <span class={c.sealedLabel}>
                {join === "in" ? "here since just now" : "asks to join"}
              </span>
            </span>
          </div>
        </>
      }
    />
  );
};

const phrase = [
  "otter",
  "lantern",
  "birch",
  "pebble",
  "comet",
  "willow",
  "anchor",
  "velvet",
  "meadow",
  "saffron",
  "maple",
  "quilt",
] as const;

export const Words = () => {
  const content = useMemo(() => ({ name: "", fields: { seed: "0123456789abcdef".repeat(4) } }), []);
  const { sealed } = useSealed(content);
  return (
    <Sides
      tall="20.5rem"
      words={
        <>
          <h2>Twelve words, in case it all goes overboard</h2>
          <p>
            You write them down once, on the first day. They bring everything back when no device is
            left, and they’re the only thing that does: nobody can send you new ones, so keep the
            paper somewhere good.
          </p>
        </>
      }
      yours={
        <ol class={s.chips}>
          {phrase.map((word) => (
            <li key={word} class={s.chip}>
              {word}
            </li>
          ))}
        </ol>
      }
      said={
        <Voice says="Those words never reach your server">
          It keeps one more sealed thing for the day you need it, and only the words open that. This
          is also why whoever runs the server can’t let you back in.
        </Voice>
      }
      kept={<SealedCard sealed={sealed} />}
    />
  );
};
