import { type ComponentChildren, createContext } from "preact";
import { useContext, useMemo, useState } from "preact/hooks";
import { line } from "../app/theme.css.ts";
import * as s from "./sides.css.ts";

type Line = {
  /** Undefined while it stands where the page put it. */
  readonly at: number | undefined;
  readonly isHeld: boolean;
  readonly put: (at: number | undefined) => void;
  readonly hold: (isHeld: boolean) => void;
};

const nowhere = (): void => undefined;

const Lines = createContext<Line>({ at: undefined, isHeld: false, put: nowhere, hold: nowhere });

export const useLine = (): Line => useContext(Lines);

const nameOf = (variable: string): string => variable.replace(/^var\((.*)\)$/u, "$1");

/** One line for the whole page: pulled in one place, it has moved in all of them. */
export const OneLine = ({ children }: { readonly children: ComponentChildren }) => {
  const [at, put] = useState<number | undefined>(undefined);
  const [isHeld, hold] = useState(false);
  const value = useMemo(() => ({ at, isHeld, put, hold }), [at, isHeld]);
  return (
    <Lines.Provider value={value}>
      <div
        class={s.page}
        data-held={isHeld ? "" : undefined}
        data-moved={at === undefined ? undefined : ""}
        style={at === undefined ? undefined : { [nameOf(line)]: String(at) }}
      >
        {children}
      </div>
    </Lines.Provider>
  );
};
