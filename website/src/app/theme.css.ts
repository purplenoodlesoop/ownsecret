import { createGlobalTheme, createGlobalVar, globalStyle, style } from "@vanilla-extract/css";

export const dark = "(prefers-color-scheme: dark)";
export const small = "(max-width: 52rem)";
export const calm = "(prefers-reduced-motion: reduce)";

export const seed = "#b026ff";

export const colour = createGlobalTheme(":root", {
  ground: "#f3f1f6",
  card: "#ffffff",
  hush: "#ece8f2",
  ink: "#1d1626",
  soft: "#6b6279",
  said: "#9a12e6",
});

globalStyle(":root", {
  "@media": {
    [dark]: {
      vars: {
        [colour.ground]: "#0d0b11",
        [colour.card]: "#1a1720",
        [colour.hush]: "#26212f",
        [colour.ink]: "#f6f2fb",
        [colour.soft]: "#a29ab0",
        [colour.said]: "#d58cff",
      },
    },
  },
});

const tones = {
  ground: createGlobalVar("flavour-ground"),
  ink: createGlobalVar("flavour-ink"),
  soft: createGlobalVar("flavour-soft"),
  tile: createGlobalVar("flavour-tile"),
} as const;

/** The colour of an entry of its own, as the app draws it. */
export const flavour = {
  ...tones,
  of: style({
    vars: {
      [tones.ground]: "oklch(0.9 0.085 var(--hue))",
      [tones.ink]: "oklch(0.31 0.1 var(--hue))",
      [tones.soft]: "oklch(0.44 0.1 var(--hue))",
      [tones.tile]: "oklch(0.955 0.04 var(--hue))",
    },
    "@media": {
      [dark]: {
        vars: {
          [tones.ground]: "oklch(0.78 0.115 var(--hue))",
          [tones.ink]: "oklch(0.24 0.07 var(--hue))",
          [tones.soft]: "oklch(0.34 0.08 var(--hue))",
          [tones.tile]: "oklch(0.86 0.08 var(--hue))",
        },
      },
    },
  }),
} as const;

/** What the server's side is made of. It is the same by day and by night. */
export const sealed = {
  ground: seed,
  card: "#8a0fd0",
  deep: "#6d08a8",
  ink: "#ffffff",
  soft: "#f3dcff",
} as const;

export const font = {
  text: '"Rubik Variable", system-ui, sans-serif',
  code: 'ui-monospace, "SF Mono", Menlo, "Roboto Mono", Consolas, monospace',
} as const;

export const round = { tile: "17px", card: "26px", head: "36px" } as const;

/** Where the line stands, from 0 at the left edge to 100 at the right one. */
export const line = createGlobalVar("line", {
  syntax: "<number>",
  inherits: true,
  initialValue: "77",
});

export const rest = { wide: 77, small: 62 } as const;
