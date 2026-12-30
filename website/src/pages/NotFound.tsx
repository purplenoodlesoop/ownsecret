import { seed } from "../app/theme.css.ts";
import * as c from "../landing/cards.css.ts";
import { Mark } from "../sides/Mark.tsx";
import * as s from "./pages.css.ts";

export const NotFound = () => (
  <div class={s.lost}>
    <Mark ring={seed} heart="transparent" size={120} />
    <h1 class={s.lostTitle}>Nothing is kept here</h1>
    <p>And that isn’t a seal you can’t see through. The page really doesn’t exist.</p>
    <a class={c.press} href="/">
      Back to the start
    </a>
  </div>
);
