import { globalStyle, keyframes, style } from "@vanilla-extract/css";
import { calm, colour, flavour, font, round, sealed } from "../app/theme.css.ts";

export const card = style({
  display: "block",
  width: "100%",
  padding: "1rem 1.25rem",
  border: 0,
  borderRadius: round.card,
  background: colour.card,
  color: colour.ink,
  textAlign: "left",
});

export const pressed = style([
  card,
  {
    transition: "transform 0.25s cubic-bezier(0.3, 1.8, 0.5, 1)",
    selectors: { "&:active": { transform: "scale(0.975)" } },
    "@media": { [calm]: { transition: "none" } },
  },
]);

export const label = style({
  display: "block",
  color: colour.soft,
  fontSize: "0.90625rem",
  lineHeight: 1.35,
});

export const value = style({
  display: "block",
  width: "100%",
  padding: 0,
  border: 0,
  background: "none",
  color: "inherit",
  fontSize: "1.1875rem",
  lineHeight: 1.35,
  overflowWrap: "anywhere",
});

globalStyle(`input${value}`, { outline: 0, userSelect: "text", WebkitUserSelect: "text" });

export const field = style([
  card,
  {
    cursor: "text",
    selectors: { "&:focus-within": { boxShadow: `inset 0 0 0 3px ${colour.said}` } },
  },
]);

export const head = style([
  flavour.of,
  {
    display: "grid",
    gap: "1.75rem",
    padding: "1.5rem",
    borderRadius: round.head,
    background: flavour.ground,
    color: flavour.ink,
    textDecoration: "none",
    transition: "background-color 0.3s",
  },
]);

export const headName = style({
  display: "block",
  width: "100%",
  padding: 0,
  border: 0,
  background: "none",
  color: "inherit",
  fontSize: "2rem",
  fontWeight: 600,
  letterSpacing: "-0.025em",
  lineHeight: 1.15,
});

export const headUnder = style({
  display: "block",
  marginTop: "0.25rem",
  color: flavour.soft,
});

export const headEdit = style([
  head,
  {
    cursor: "text",
    selectors: { "&:focus-within": { boxShadow: `inset 0 0 0 3px ${flavour.ink}` } },
  },
]);

globalStyle(`input${headName}`, { outline: 0, userSelect: "text", WebkitUserSelect: "text" });

export const bigTile = style({
  display: "grid",
  placeItems: "center",
  width: "3.5rem",
  height: "3.5rem",
  borderRadius: "1.25rem",
  background: flavour.tile,
  color: flavour.ink,
  fontSize: "1.4rem",
  fontWeight: 600,
});

export const tile = style([
  flavour.of,
  {
    display: "grid",
    flex: "none",
    placeItems: "center",
    width: "2.875rem",
    height: "2.875rem",
    borderRadius: round.tile,
    background: flavour.ground,
    color: flavour.ink,
    fontSize: "1.15rem",
    fontWeight: 600,
  },
]);

export const row = style({ display: "flex", alignItems: "center", gap: "0.875rem", minWidth: 0 });
export const grow = style({ flex: 1, minWidth: 0 });
export const name = style({ display: "block", fontWeight: 500, lineHeight: 1.35 });

const settle = keyframes({ from: { opacity: 0, transform: "scale(0.94)" } });

export const arrives = style({
  animation: `${settle} 0.35s cubic-bezier(0.3, 1.6, 0.5, 1)`,
  "@media": { [calm]: { animation: "none" } },
});

export const digits = style({
  fontSize: "2rem",
  fontWeight: 600,
  letterSpacing: "0.02em",
  lineHeight: 1.2,
  fontVariantNumeric: "tabular-nums",
});

export const press = style({
  display: "inline-grid",
  placeItems: "center",
  minHeight: "3rem",
  padding: "0.6rem 1.35rem",
  border: 0,
  borderRadius: "99px",
  background: colour.ink,
  color: colour.ground,
  fontWeight: 500,
  textAlign: "center",
  textDecoration: "none",
  transition: "transform 0.25s cubic-bezier(0.3, 1.8, 0.5, 1)",
  selectors: { "&:active": { transform: "scale(0.96)" } },
  "@media": { [calm]: { transition: "none" } },
});

/** What lies on the server's side is all of one colour. */
export const sealedCard = style({
  display: "flex",
  flexDirection: "column",
  gap: "0.75rem",
  width: "100%",
  minWidth: 0,
  padding: "1.25rem 1.5rem",
  borderRadius: round.card,
  background: sealed.card,
  color: sealed.ink,
  overflow: "hidden",
});

export const slim = style({ justifyContent: "center", padding: "0.75rem 1.25rem" });

export const whole = style({ height: "100%", borderRadius: round.head });

export const hex = style({
  flex: "1 1 0",
  minHeight: "4.5rem",
  overflow: "hidden",
  color: sealed.soft,
  fontFamily: font.code,
  fontSize: "0.875rem",
  lineHeight: 1.6,
  overflowWrap: "anywhere",
  wordBreak: "break-all",
  maskImage: "linear-gradient(#000 calc(100% - 1.4rem), transparent)",
});

export const facts = style({ display: "grid", gap: "0.1rem", margin: 0, textAlign: "right" });
globalStyle(`${facts} > div`, { display: "flex", justifyContent: "flex-end", gap: "0.6rem" });
globalStyle(`${facts} dt`, { color: sealed.soft });
globalStyle(`${facts} dd`, { margin: 0, fontWeight: 500, fontVariantNumeric: "tabular-nums" });

export const sealedPress = style([
  press,
  {
    alignSelf: "flex-end",
    background: sealed.ink,
    color: "#3a0060",
    selectors: { "&:focus-visible": { outlineColor: "#fff" } },
  },
]);

export const voice = style({ fontSize: "0.90625rem" });

export const sealedLabel = style({ color: sealed.soft, fontSize: "0.90625rem" });

const refuse = keyframes({
  "20%": { transform: "translateX(-7px)" },
  "45%": { transform: "translateX(6px)" },
  "70%": { transform: "translateX(-4px)" },
});

export const refused = style({
  animation: `${refuse} 0.35s`,
  "@media": { [calm]: { animation: "none" } },
});

export const said = style({ alignSelf: "flex-end", minHeight: "1.5rem", textAlign: "right" });
