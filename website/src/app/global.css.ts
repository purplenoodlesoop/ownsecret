import { globalStyle } from "@vanilla-extract/css";
import { calm, colour, font, seed } from "./theme.css.ts";

globalStyle(":root", { colorScheme: "light dark" });
globalStyle("*, *::before, *::after", { boxSizing: "border-box" });
globalStyle("html", {
  scrollBehavior: "smooth",
  WebkitTextSizeAdjust: "100%",
  "@media": { [calm]: { scrollBehavior: "auto" } },
});

/** On a very wide window everything grows, so that the two halves stay together. */
globalStyle("html", { "@media": { "(min-width: 100rem)": { fontSize: "121%" } } });

globalStyle("body", {
  margin: 0,
  background: colour.ground,
  color: colour.ink,
  fontFamily: font.text,
  fontSize: "1.0625rem",
  lineHeight: 1.5,
  textRendering: "optimizeLegibility",
  WebkitTapHighlightColor: "transparent",
});

globalStyle("h1, h2, h3", {
  margin: 0,
  fontWeight: 600,
  letterSpacing: "-0.025em",
  lineHeight: 1.08,
  textWrap: "balance",
});

globalStyle("p", { margin: 0, textWrap: "pretty" });
globalStyle("a", { color: "inherit", textUnderlineOffset: "0.22em" });
globalStyle("button, input", { font: "inherit", color: "inherit", letterSpacing: "inherit" });
globalStyle("button", { cursor: "pointer" });
globalStyle("code, pre", { fontFamily: font.code });
globalStyle(":focus-visible", {
  outline: `3px solid ${colour.said}`,
  outlineOffset: "3px",
});
globalStyle("::selection", { background: seed, color: "#fff" });
