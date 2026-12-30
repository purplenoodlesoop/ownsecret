import { style } from "@vanilla-extract/css";
import { colour } from "../app/theme.css.ts";

export const skip = style({
  position: "absolute",
  left: "-100vw",
  zIndex: 9,
  padding: "0.7rem 1.2rem",
  borderRadius: "99px",
  background: colour.ink,
  color: colour.ground,
  selectors: { "&:focus": { left: "1rem", top: "0.75rem" } },
});

export const header = style({
  display: "flex",
  alignItems: "center",
  gap: "1.75rem",
  maxWidth: "72rem",
  marginInline: "auto",
  padding: "1.1rem clamp(1.25rem, 4vw, 3rem)",
});
