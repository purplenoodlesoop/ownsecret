import { createVar, globalStyle, keyframes, style } from "@vanilla-extract/css";
import { calm, colour, dark, line, rest, sealed, seed, small } from "../app/theme.css.ts";

const percent = `calc(${line} * 1%)`;

const opening = keyframes({ from: { vars: { [line]: "100" } } });

export const page = style({
  vars: { [line]: String(rest.wide) },
  overflowX: "clip",
  transition: `${line.replace(/^var\((.*)\)$/u, "$1")} 0.55s cubic-bezier(0.3, 1.35, 0.5, 1)`,
  animation: `${opening} 1.1s 0.25s cubic-bezier(0.3, 1.4, 0.5, 1) backwards`,
  selectors: {
    "&[data-moved]": { animation: "none" },
    "&[data-held]": { transition: "none", cursor: "grabbing", userSelect: "none" },
  },
  "@media": {
    [small]: { vars: { [line]: String(rest.small) } },
    [calm]: { transition: "none", animation: "none" },
  },
});

const room = "7.5rem";

const across = (...parts: readonly number[]): string =>
  parts.map((part) => `minmax(0, ${part}fr)`).join(" ");

export const sides = style({
  position: "relative",
  display: "grid",
  gridTemplateColumns: across(5, 43, 4, 43, 5),
  "@media": { [small]: { gridTemplateColumns: across(1) } },
});

export const firstSides = style([
  sides,
  { minHeight: "min(100svh, 54rem)", "@media": { [small]: { minHeight: 0 } } },
]);

const layer = style({
  gridArea: "1 / 1 / 2 / -1",
  display: "grid",
  gridTemplateColumns: "subgrid",
  marginBottom: "-1px",
  "@media": { [small]: { display: "contents" } },
});

export const yours = style([layer]);

export const server = style([
  layer,
  {
    background: seed,
    color: sealed.ink,
    clipPath: `inset(0 0 0 ${percent})`,
  },
]);

const text = style({
  gridColumn: 2,
  alignSelf: "center",
  display: "grid",
  justifyItems: "start",
  gap: "1.25rem",
  maxWidth: "40rem",
  paddingBlock: "3rem",
  "@media": {
    [small]: {
      gridArea: "1 / 1",
      alignSelf: "stretch",
      alignContent: "center",
      maxWidth: "none",
      padding: "4.5rem 1.25rem 1.75rem",
    },
  },
});

globalStyle(`${text} > p`, { maxWidth: "32rem", fontSize: "1.1875rem" });
globalStyle(`${text} h2`, { fontSize: "clamp(2.1rem, 3.9vw, 3.5rem)" });

export const words = style([text]);

/** On a phone the words are whole until the line is pulled, and are covered faster then. */
export const said = style([
  text,
  {
    "@media": {
      [small]: {
        marginBottom: "-1px",
        background: seed,
        color: sealed.ink,
        clipPath: `inset(0 0 0 calc((${line} - 3) * ${100 / (rest.small - 3)}%))`,
      },
    },
  },
]);

/** Both sides of a picture are as tall as each other, so that the line cuts through one thing. */
export const tall = createVar();

const area = style({
  gridColumn: 4,
  display: "grid",
  justifyItems: "center",
  alignItems: "center",
  paddingBlock: `3.5rem ${room}`,
  touchAction: "pan-y",
  cursor: "grab",
  userSelect: "none",
  WebkitUserSelect: "none",
  "@media": {
    [small]: { gridArea: "2 / 1", padding: "0.75rem 1rem 6.75rem" },
  },
});

export const picture = style([area]);

export const kept = style([
  area,
  {
    "@media": {
      [small]: {
        marginBottom: "-1px",
        background: seed,
        color: sealed.ink,
        clipPath: `inset(0 0 0 ${percent})`,
      },
    },
  },
]);

export const column = style({
  display: "grid",
  gap: "8px",
  width: "100%",
  maxWidth: "27rem",
  minHeight: tall,
});

globalStyle(`${firstSides} ${text}`, {
  "@media": { "(min-width: 52.01rem)": { paddingTop: "7rem" } },
});
globalStyle(`${firstSides} ${text}`, { "@media": { [small]: { paddingTop: "5.5rem" } } });
globalStyle(`${firstSides} ${said} > p:last-child`, { "@media": { [small]: { display: "none" } } });

export const handle = style({
  position: "relative",
  zIndex: 2,
  gridArea: "1 / 1 / 2 / -1",
  alignSelf: "end",
  justifySelf: "start",
  width: 0,
  height: 0,
  marginBottom: "4.5rem",
  marginLeft: percent,
  cursor: "ew-resize",
  touchAction: "none",
  userSelect: "none",
  WebkitUserSelect: "none",
  outline: 0,
  "@media": {
    [small]: { gridArea: "2 / 1", marginBottom: "3.4rem" },
  },
});

export const gem = style({
  position: "absolute",
  translate: "-50% -50%",
  display: "grid",
  placeItems: "center",
  borderRadius: "30%",
  background: "#0b0a0e",
  boxShadow: "0 10px 30px -8px #0b0a0e80",
  transition: "transform 0.25s cubic-bezier(0.3, 1.8, 0.5, 1)",
  selectors: {
    [`${handle}:hover &`]: { transform: "scale(1.08)" },
    [`${handle}:active &`]: { transform: "scale(0.94)" },
    [`${handle}:focus-visible &`]: {
      outline: "3px solid #fff",
      outlineOffset: "3px",
      boxShadow: "0 0 0 9px #0b0a0e",
    },
  },
  "@media": { [calm]: { transition: "none" }, [dark]: { background: "#2d2638" } },
});

const hint = {
  position: "absolute",
  translate: "0 -50%",
  whiteSpace: "nowrap",
  fontWeight: 500,
  pointerEvents: "none",
  transition: "opacity 0.2s",
} as const;

export const hintYours = style({
  ...hint,
  right: "3.4rem",
  color: colour.ink,
  opacity: `calc((${line} - 30) / 12)`,
});

export const hintServer = style({
  ...hint,
  left: "3.4rem",
  color: sealed.ink,
  opacity: `calc((46 - ${line}) / 12)`,
});

/** What stands under the words on a wide window comes after the picture on a phone. */
const after = style({ display: "grid", justifyItems: "start", gap: "1.25rem" });

export const afterWide = style([after, { "@media": { [small]: { display: "none" } } }]);

export const afterSmall = style([
  after,
  {
    display: "none",
    "@media": {
      [small]: { display: "grid", gridArea: "3 / 1", padding: "1.75rem 1.25rem 1.5rem" },
    },
  },
]);

globalStyle(`${after} > p`, { maxWidth: "32rem", fontSize: "1.1875rem" });
