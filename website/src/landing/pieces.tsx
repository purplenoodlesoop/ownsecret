import type { ComponentChildren } from "preact";
import * as c from "./cards.css.ts";
import type { Sealed } from "./seal.ts";

/** A colour of its own for every name. */
const hueOf = (name: string): number =>
  [...new TextEncoder().encode(name)].reduce((held, byte) => (held * 23 + byte) % 3600, 2362) / 10;

export const hue = (name: string) => ({ "--hue": hueOf(name).toFixed(1) });

const initialOf = (name: string): string => (/^./u.exec(name.trim())?.[0] ?? "·").toUpperCase();

export const Tile = ({
  name,
  isBig = false,
}: {
  readonly name: string;
  readonly isBig?: boolean;
}) => (
  <span class={isBig ? c.bigTile : c.tile} style={isBig ? undefined : hue(name)} aria-hidden="true">
    {initialOf(name)}
  </span>
);

export const Head = ({ name, under }: { readonly name: string; readonly under: string }) => (
  <div class={c.head} style={hue(name)}>
    <Tile name={name} isBig />
    <div>
      <span class={c.headName}>{name}</span>
      <span class={c.headUnder}>{under}</span>
    </div>
  </div>
);

export const Voice = ({
  says,
  children,
}: {
  readonly says: string;
  readonly children: ComponentChildren;
}) => (
  <>
    <span class={c.voice}>Your server</span>
    <h2>{says}</h2>
    <p>{children}</p>
  </>
);

export const timeOf = (date: Date): string =>
  date.toLocaleTimeString("en-GB", { hour: "2-digit", minute: "2-digit", second: "2-digit" });

export const dayAfter = (days: number): string => {
  const day = new Date();
  day.setDate(day.getDate() + days);
  return day.toLocaleDateString("en-GB", { day: "numeric", month: "long" });
};

export const SealedCard = ({
  sealed,
  children,
}: {
  readonly sealed: Sealed | undefined;
  readonly children?: ComponentChildren;
}) => (
  <div class={`${c.sealedCard} ${c.whole}`}>
    <div class={c.hex}>{sealed?.hex}</div>
    {children}
  </div>
);
