import type { TargetedKeyboardEvent, TargetedPointerEvent } from "preact";
import { useRef } from "preact/hooks";
import { useLine } from "./line.tsx";

export const ends = { left: 3, right: 97 } as const;

const between = (at: number): number => Math.min(ends.right, Math.max(ends.left, at));

type Pull = {
  readonly pointer: number;
  readonly x: number;
  readonly y: number;
  readonly from: number;
  readonly width: number;
  readonly isHandle: boolean;
};

const steps: { readonly [key: string]: number } = {
  ArrowLeft: -4,
  ArrowDown: -4,
  ArrowRight: 4,
  ArrowUp: 4,
  PageDown: -20,
  PageUp: 20,
};

const handleIn = (section: Element): Element | null => section.querySelector('[role="slider"]');

/** Where the line is now, whatever put it there. */
const placeOf = (section: Element): number => {
  const area = section.getBoundingClientRect();
  const handle = handleIn(section)?.getBoundingClientRect();
  return handle === undefined
    ? 50
    : ((handle.left + handle.width / 2 - area.left) / area.width) * 100;
};

/** The line follows a finger or a mouse on a section's picture, and the keys on its handle. */
export const usePull = () => {
  const { put, hold } = useLine();
  const pull = useRef<Pull | undefined>(undefined);
  const hasMoved = useRef(false);

  const toggle = (section: Element): void => {
    put(placeOf(section) > 45 ? ends.left : undefined);
  };

  const onPointerDown = (event: TargetedPointerEvent<HTMLElement>): void => {
    const { target, currentTarget } = event;
    if (event.button !== 0 || !(target instanceof Element)) {
      return;
    }
    const isHandle = target.closest('[role="slider"]') !== null;
    if (!isHandle && target.closest("[data-pull]") === null) {
      return;
    }
    if (!isHandle && target.closest("input, a") !== null) {
      return;
    }
    hasMoved.current = false;
    pull.current = {
      pointer: event.pointerId,
      x: event.clientX,
      y: event.clientY,
      from: placeOf(currentTarget),
      width: currentTarget.getBoundingClientRect().width,
      isHandle,
    };
  };

  const onPointerMove = (event: TargetedPointerEvent<HTMLElement>): void => {
    const held = pull.current;
    if (held === undefined || held.pointer !== event.pointerId) {
      return;
    }
    const across = event.clientX - held.x;
    if (!hasMoved.current) {
      const isAcross = Math.abs(across) > 6 && Math.abs(across) > Math.abs(event.clientY - held.y);
      if (!isAcross) {
        return;
      }
      hasMoved.current = true;
      event.currentTarget.setPointerCapture(event.pointerId);
      hold(true);
    }
    put(between(held.from + (across / held.width) * 100));
  };

  const letGo = (event: TargetedPointerEvent<HTMLElement>): void => {
    const held = pull.current;
    pull.current = undefined;
    hold(false);
    if (held?.isHandle === true && !hasMoved.current && event.type === "pointerup") {
      toggle(event.currentTarget);
    }
  };

  /** A pull that ends on a button is no press of it. */
  const onClickCapture = (event: MouseEvent): void => {
    if (hasMoved.current) {
      event.preventDefault();
      event.stopPropagation();
      hasMoved.current = false;
    }
  };

  const onKeyDown = (event: TargetedKeyboardEvent<HTMLElement>): void => {
    const section = event.currentTarget.closest("section");
    if (section === null) {
      return;
    }
    const step = steps[event.key];
    if (step !== undefined) {
      put(between(Math.round(placeOf(section)) + step));
    } else if (event.key === "Home") {
      put(ends.left);
    } else if (event.key === "End") {
      put(ends.right);
    } else if (event.key === "Enter" || event.key === " ") {
      toggle(section);
    } else {
      return;
    }
    event.preventDefault();
  };

  /** What the keyboard reaches is never left under the other side. */
  const onFocusIn = (event: FocusEvent): void => {
    const { target, currentTarget } = event;
    if (!(target instanceof HTMLElement) || !(currentTarget instanceof HTMLElement)) {
      return;
    }
    const side = target.closest<HTMLElement>("[data-side]")?.dataset["side"];
    if (side === undefined || !target.matches(":focus-visible")) {
      return;
    }
    const area = currentTarget.getBoundingClientRect();
    const own = target.getBoundingClientRect();
    const at = placeOf(currentTarget);
    const start = ((own.left - area.left) / area.width) * 100;
    const end = ((own.right - area.left) / area.width) * 100;
    if (side === "yours" && at < start + 0.35 * (end - start)) {
      put(Math.min(ends.right, end + 3));
    }
    if (side === "server" && at > start) {
      put(Math.max(ends.left, start - 3));
    }
  };

  return {
    section: {
      onPointerDown,
      onPointerMove,
      onPointerUp: letGo,
      onPointerCancel: letGo,
      onClickCapture,
      onFocusIn,
    },
    onKeyDown,
  };
};
