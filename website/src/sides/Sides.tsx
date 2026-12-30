import type { ComponentChildren } from "preact";
import { assignInlineVars } from "@vanilla-extract/dynamic";
import { rest, seed } from "../app/theme.css.ts";
import { useLine } from "./line.tsx";
import { Mark } from "./Mark.tsx";
import { ends, usePull } from "./pull.ts";
import * as s from "./sides.css.ts";

type Props = {
  readonly words: ComponentChildren;
  readonly yours: ComponentChildren;
  /** What the server says of it, and what it has of it. */
  readonly said: ComponentChildren;
  readonly kept: ComponentChildren;
  /** More words, which a phone shows after the picture. */
  readonly after?: ComponentChildren;
  /** How tall the picture is on both sides. */
  readonly tall: string;
  readonly isFirst?: boolean;
};

const Handle = ({
  isFirst,
  onKeyDown,
}: {
  readonly isFirst: boolean;
  readonly onKeyDown: ReturnType<typeof usePull>["onKeyDown"];
}) => {
  const { at } = useLine();
  const now = Math.round(at ?? rest.wide);
  return (
    <div
      class={s.handle}
      role="slider"
      tabIndex={0}
      aria-label="The line between your side and your server’s"
      aria-valuemin={ends.left}
      aria-valuemax={ends.right}
      aria-valuenow={now}
      aria-valuetext={now < 45 ? "Mostly your server’s side" : "Mostly your side"}
      onKeyDown={onKeyDown}
    >
      {isFirst && <span class={s.hintYours}>Pull me across</span>}
      <span class={s.gem}>
        <Mark ring={seed} heart={seed} size={isFirst ? 68 : 52} />
      </span>
      {isFirst && <span class={s.hintServer}>and back again</span>}
    </div>
  );
};

/** One thing seen twice: left of the line as you see it, right of it as your server does. */
export const Sides = ({ words, yours, said, kept, after, tall, isFirst = false }: Props) => {
  const { section, onKeyDown } = usePull();
  return (
    <section
      class={isFirst ? s.firstSides : s.sides}
      style={assignInlineVars({ [s.tall]: tall })}
      {...section}
    >
      <div class={s.yours} data-side="yours">
        <div class={s.words}>
          {words}
          {after !== undefined && <div class={s.afterWide}>{after}</div>}
        </div>
        <div class={s.picture} data-pull>
          <div class={s.column}>{yours}</div>
        </div>
      </div>
      <div
        class={s.server}
        data-side="server"
        role="group"
        aria-label="The same, on your server’s side"
      >
        <div class={s.said}>{said}</div>
        <div class={s.kept} data-pull>
          <div class={s.column}>{kept}</div>
        </div>
      </div>
      <Handle isFirst={isFirst} onKeyDown={onKeyDown} />
      {after !== undefined && <div class={s.afterSmall}>{after}</div>}
    </section>
  );
};
