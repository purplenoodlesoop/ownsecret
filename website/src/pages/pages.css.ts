import { globalStyle, style } from "@vanilla-extract/css";
import { colour, round, small } from "../app/theme.css.ts";

export const docsLayout = style({
  display: "grid",
  gridTemplateColumns: "15rem minmax(0, 44rem)",
  gap: "1.5rem 4rem",
  maxWidth: "72rem",
  marginInline: "auto",
  padding: "2rem clamp(1.25rem, 4vw, 3rem) 6rem",
  "@media": { [small]: { gridTemplateColumns: "minmax(0, 1fr)", paddingTop: "1rem" } },
});

export const docsNav = style({
  position: "sticky",
  top: "1.5rem",
  gridArea: "1 / 1",
  alignSelf: "start",
  "@media": { [small]: { position: "static", gridArea: "auto", marginTop: "2rem" } },
});

export const docsSection = style({
  padding: "0 1rem 0.3rem",
  color: colour.soft,
  fontSize: "0.90625rem",
});

export const docsList = style({ margin: "0 0 1.25rem", padding: 0, listStyle: "none" });

export const docsLink = style({
  display: "block",
  padding: "0.55rem 1rem",
  borderRadius: round.tile,
  fontWeight: 500,
  textDecoration: "none",
  selectors: {
    "&:hover": { background: colour.hush },
    '&[aria-current="page"]': { background: colour.card, color: colour.said },
  },
});

export const docsArticle = style({
  gridArea: "1 / 2",
  minWidth: 0,
  "@media": { [small]: { gridArea: "auto" } },
});

export const prose = style({ display: "grid", gap: "1.1rem", lineHeight: 1.6 });

globalStyle(`${prose} > *`, { minWidth: 0 });
globalStyle(`${prose} h1`, { marginBottom: "0.4rem", fontSize: "clamp(2.1rem, 5vw, 3.1rem)" });
globalStyle(`${prose} h2`, { marginTop: "1.9rem", scrollMarginTop: "1.5rem", fontSize: "1.55rem" });
globalStyle(`${prose} h3`, { marginTop: "0.8rem", fontSize: "1.2rem" });
globalStyle(`${prose} a`, { textDecorationColor: colour.said });
globalStyle(`${prose} ul, ${prose} ol`, {
  display: "grid",
  gap: "0.5rem",
  margin: 0,
  paddingLeft: "1.3rem",
});
globalStyle(`${prose} li::marker`, { color: colour.said });
globalStyle(`${prose} .table`, {
  overflowX: "auto",
  borderRadius: round.card,
  background: colour.card,
});
globalStyle(`${prose} table`, { width: "100%", borderCollapse: "collapse" });
globalStyle(`${prose} th, ${prose} td`, {
  padding: "0.85rem 1.1rem",
  textAlign: "left",
  verticalAlign: "top",
});
globalStyle(`${prose} tr + tr > *, ${prose} tbody > tr > *`, {
  borderTop: `2px solid ${colour.ground}`,
});
globalStyle(`${prose} th`, { color: colour.soft, fontSize: "0.90625rem", fontWeight: 500 });
globalStyle(`${prose} td:first-child`, { fontWeight: 500 });
globalStyle(`${prose} .code-box`, {
  margin: 0,
  padding: "1.1rem 1.35rem",
  overflowX: "auto",
  borderRadius: round.card,
  background: "#17131d",
  color: "#f6f2fb",
  fontSize: "0.875rem",
  lineHeight: 1.7,
});
globalStyle(`${prose} .code-chip`, {
  padding: "0.12em 0.4em",
  borderRadius: "7px",
  background: colour.hush,
  fontSize: "0.88em",
  whiteSpace: "nowrap",
});

export const pager = style({
  display: "flex",
  flexWrap: "wrap",
  justifyContent: "space-between",
  gap: "0.5rem",
  marginTop: "3.5rem",
});

globalStyle(`${pager} a`, {
  padding: "0.8rem 1.35rem",
  borderRadius: round.card,
  background: colour.card,
  fontWeight: 500,
  textDecoration: "none",
});

export const lost = style({
  display: "grid",
  justifyItems: "start",
  gap: "1.4rem",
  maxWidth: "42rem",
  marginInline: "auto",
  padding: "clamp(3rem, 12vh, 8rem) 1.25rem",
  fontSize: "1.1875rem",
});

export const lostTitle = style({ fontSize: "clamp(2.4rem, 7vw, 4rem)" });
