import { useCallback, useEffect, useMemo, useRef, useState } from "preact/hooks";

export type Entry = { readonly name: string; readonly fields: { readonly [key: string]: string } };

type Box = { readonly nonce: Uint8Array<ArrayBuffer>; readonly bytes: Uint8Array<ArrayBuffer> };

const cipher = "AES-GCM";
const nonceLength = 12;

const newKey = (): Promise<CryptoKey> =>
  crypto.subtle.generateKey({ name: cipher, length: 256 }, false, ["encrypt", "decrypt"]);

const seal = async (key: CryptoKey, entry: Entry): Promise<Box> => {
  const nonce = crypto.getRandomValues(new Uint8Array(nonceLength));
  const text = new TextEncoder().encode(JSON.stringify(entry));
  const bytes = await crypto.subtle.encrypt({ name: cipher, iv: nonce }, key, text);
  return { nonce, bytes: new Uint8Array(bytes) };
};

const opens = async (key: CryptoKey, { nonce, bytes }: Box): Promise<boolean> => {
  try {
    await crypto.subtle.decrypt({ name: cipher, iv: nonce }, key, bytes);
    return true;
  } catch {
    return false;
  }
};

const hexOf = ({ nonce, bytes }: Box): string =>
  [...nonce, ...bytes].map((byte) => byte.toString(16).padStart(2, "0")).join("");

export type Sealed = {
  readonly hex: string;
  readonly size: number;
  readonly version: number;
  readonly at: Date;
};

/** What a server would be sent of this entry: sealed anew, by the browser, each time it changes. */
export const useSealed = (entry: Entry) => {
  const text = JSON.stringify(entry);
  const key = useRef<Promise<CryptoKey> | undefined>(undefined);
  const box = useRef<Box | undefined>(undefined);
  const [sealed, setSealed] = useState<Sealed | undefined>(undefined);
  const same = useMemo(() => entry, [text]);

  useEffect(() => {
    let isCurrent = true;
    const work = async () => {
      key.current ??= newKey();
      const made = await seal(await key.current, same);
      if (isCurrent) {
        box.current = made;
        setSealed((before) => ({
          hex: hexOf(made),
          size: made.nonce.length + made.bytes.length,
          version: (before?.version ?? 0) + 1,
          at: new Date(),
        }));
      }
    };
    work().catch(() => {
      setSealed(undefined);
    });
    return () => {
      isCurrent = false;
    };
  }, [same]);

  /** Tries a new key of somebody else's on it, and says whether it fitted. */
  const tryKey = useCallback(async (): Promise<boolean> => {
    const { current } = box;
    return current !== undefined && opens(await newKey(), current);
  }, []);

  return { sealed, tryKey };
};
