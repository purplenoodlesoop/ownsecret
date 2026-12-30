import { globalStyle, style } from "@vanilla-extract/css";
import { colour, font, round, sealed, seed, small } from "../app/theme.css.ts";

export const header = style({
  position: "absolute",
  top: "1.75rem",
  display: "flex",
  alignItems: "center",
  gap: "1.75rem",
  "@media": { [small]: { top: "1rem", left: "1.25rem", right: "1.25rem" } },
});

export const home = style({
  display: "inline-flex",
  alignItems: "center",
  gap: "0.6rem",
  fontSize: "1.1875rem",
  fontWeight: 600,
  letterSpacing: "-0.015em",
  textDecoration: "none",
});

export const serverHome = style([
  home,
  { position: "absolute", top: "1.75rem", "@media": { [small]: { top: "1rem" } } },
]);

export const aside = style({ selectors: { "p&&": { color: colour.soft, fontSize: "0.9375rem" } } });

export const nav = style({
  display: "flex",
  gap: "1.25rem",
  color: colour.soft,
  "@media": { [small]: { marginLeft: "auto" } },
});

export const title = style({
  margin: 0,
  fontSize: "clamp(2.5rem, 4.9vw, 4.75rem)",
  fontWeight: 600,
  letterSpacing: "-0.035em",
  lineHeight: 1.03,
  textWrap: "balance",
  selectors: {
    "p&&": { maxWidth: "none", color: "inherit", fontSize: "clamp(2.5rem, 4.9vw, 4.75rem)" },
  },
});

export const actions = style({
  display: "flex",
  flexWrap: "wrap",
  alignItems: "center",
  gap: "0.5rem 1.4rem",
});

export const quiet = style({ paddingBlock: "0.7rem", fontWeight: 500 });

export const ring = style({ flex: "none", transform: "rotate(-90deg)" });
export const left = style({ color: colour.soft, fontVariantNumeric: "tabular-nums" });

export const address = style({
  alignSelf: "flex-start",
  display: "inline-flex",
  alignItems: "center",
  gap: "0.4rem",
  marginBottom: "1.1rem",
  padding: "0.35rem 0.85rem",
  borderRadius: "99px",
  background: colour.hush,
  color: colour.soft,
  fontSize: "0.90625rem",
});

export const site = style({
  display: "grid",
  padding: "1.25rem",
  borderRadius: round.head,
  background: colour.card,
});
export const siteName = style({
  marginBottom: "1rem",
  fontSize: "1.625rem",
  fontWeight: 600,
  letterSpacing: "-0.02em",
});
export const siteField = style({
  minHeight: "3.25rem",
  marginBottom: "0.5rem",
  padding: "0.8rem 1rem",
  borderRadius: round.tile,
  background: colour.hush,
  color: colour.soft,
});
export const siteFilled = style([siteField, { color: colour.ink }]);

export const quietCard = style({
  display: "grid",
  placeItems: "center",
  height: "100%",
  minHeight: "16rem",
  borderRadius: round.head,
  border: `3px dashed ${sealed.card}`,
  color: sealed.soft,
  textAlign: "center",
});

export const deletedName = style({
  textDecoration: "line-through",
  textDecorationThickness: "2px",
  color: colour.soft,
});

export const said = style({ color: colour.said });

export const link = style({
  display: "block",
  marginTop: "0.25rem",
  fontFamily: font.code,
  fontSize: "0.9375rem",
  lineHeight: 1.55,
  wordBreak: "break-all",
});

export const chips = style({
  display: "grid",
  gridTemplateColumns: "repeat(3, minmax(0, 1fr))",
  gap: "8px",
  margin: 0,
  padding: 0,
  listStyle: "none",
  counterReset: "word",
});

export const chip = style({
  counterIncrement: "word",
  display: "grid",
  padding: "0.85rem 1rem 0.95rem",
  borderRadius: "20px",
  background: colour.card,
  fontWeight: 500,
  "::before": {
    content: "counter(word)",
    color: colour.soft,
    fontSize: "0.8125rem",
    fontWeight: 400,
  },
});

export const tiles = style({ display: "flex", gap: "8px", marginTop: "0.6rem" });

export const both = style({
  display: "flex",
  flexWrap: "wrap",
  gap: "0.5rem",
  marginTop: "0.9rem",
});

const room = { paddingInline: "5%", "@media": { [small]: { paddingInline: "1.25rem" } } } as const;

/** Here the line has gone all the way: the server has the page to itself. */
export const server = style([
  {
    display: "grid",
    gap: "3.5rem",
    paddingBlock: "7rem calc(5rem + clamp(36px, 8vw, 110px))",
    borderTopLeftRadius: "clamp(36px, 8vw, 110px)",
    background: seed,
    color: sealed.ink,
  },
  room,
]);

export const lead = style({ display: "grid", gap: "1.25rem", maxWidth: "46rem" });
export const leadTitle = style({
  fontSize: "clamp(2.3rem, 4.9vw, 4.5rem)",
  letterSpacing: "-0.035em",
});
export const leadText = style({ maxWidth: "38rem", fontSize: "1.1875rem" });

export const speech = style({
  display: "grid",
  gridTemplateColumns: "minmax(0, 1fr) minmax(0, 1fr)",
  gap: "8px",
  alignItems: "start",
  "@media": { [small]: { gridTemplateColumns: "minmax(0, 1fr)" } },
});

export const bubble = style({
  display: "grid",
  gap: "0.8rem",
  height: "100%",
  alignContent: "start",
  padding: "clamp(1.4rem, 3vw, 2.25rem)",
  borderRadius: round.head,
  background: sealed.card,
  fontSize: "1.125rem",
});

export const bubbleTitle = style({ fontSize: "1.625rem" });

export const shell = style({
  display: "grid",
  gap: "1rem",
  gridColumn: "1 / -1",
  padding: "clamp(1.4rem, 3vw, 2.25rem)",
  borderRadius: round.head,
  background: "#0b0a0e",
  color: "#f6f2fb",
});

export const command = style({
  margin: 0,
  overflowX: "auto",
  fontSize: "0.9375rem",
  lineHeight: 1.7,
});

export const shellRow = style({
  display: "flex",
  flexWrap: "wrap",
  alignItems: "center",
  justifyContent: "space-between",
  gap: "0.75rem 1.5rem",
  color: "#c9c1d6",
});

export const get = style({
  display: "grid",
  gridTemplateColumns: "minmax(0, 43fr) minmax(0, 43fr)",
  columnGap: "4%",
  alignItems: "center",
  marginTop: "calc(-1 * clamp(36px, 8vw, 110px))",
  borderRadius: "clamp(36px, 8vw, 110px) 0 0 0",
  background: colour.ground,
  padding: "7rem 5% 5rem",
  "@media": {
    [small]: {
      gridTemplateColumns: "minmax(0, 1fr)",
      rowGap: "2.5rem",
      padding: "4.5rem 1.25rem 3rem",
    },
  },
});

export const getWords = style({
  display: "grid",
  justifyItems: "start",
  gap: "1.25rem",
  maxWidth: "33rem",
  fontSize: "1.1875rem",
});
export const getTitle = style({
  fontSize: "clamp(2.3rem, 4.9vw, 4.5rem)",
  letterSpacing: "-0.035em",
});
export const getCards = style({
  display: "grid",
  gap: "8px",
  width: "100%",
  maxWidth: "27rem",
  justifySelf: "center",
});

export const footer = style({
  display: "flex",
  flexWrap: "wrap",
  gap: "0.5rem 1.75rem",
  paddingBlock: "1.75rem 2.75rem",
  color: colour.soft,
  ...room,
});

globalStyle(`${nav} a`, { textDecoration: "none" });
globalStyle(`${nav} a:hover`, { textDecoration: "underline" });

export const phone = style({ minHeight: "13.75rem" });
