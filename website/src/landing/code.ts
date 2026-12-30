import { useEffect, useState } from "preact/hooks";

const period = 30;
const digits = 6;

/** The code of RFC 6238 at this second, with SHA-1, as sites ask for it. */
const codeAt = async (key: CryptoKey, second: number): Promise<string> => {
  const counter = new DataView(new ArrayBuffer(8));
  counter.setBigUint64(0, BigInt(Math.floor(second / period)));
  const mac = new DataView(await crypto.subtle.sign("HMAC", key, counter.buffer));
  const place = mac.getUint8(mac.byteLength - 1) % 16;
  const number = mac.getUint32(place) % 2 ** 31;
  return String(number % 10 ** digits).padStart(digits, "0");
};

export type Running = { readonly code: string; readonly left: number };

export const useCode = (secret: string): Running | undefined => {
  const [running, setRunning] = useState<Running | undefined>(undefined);
  useEffect(() => {
    let timer: ReturnType<typeof setTimeout> | undefined = undefined;
    let isOver = false;
    const tick = async (key: CryptoKey) => {
      const now = Date.now();
      const second = Math.floor(now / 1000);
      const code = await codeAt(key, second);
      if (!isOver) {
        setRunning({ code, left: period - (second % period) });
        timer = setTimeout(
          () => {
            tick(key).catch(() => undefined);
          },
          1000 - (now % 1000),
        );
      }
    };
    const start = async () => {
      const bytes = new TextEncoder().encode(secret);
      const hash = { name: "HMAC", hash: "SHA-1" };
      await tick(await crypto.subtle.importKey("raw", bytes, hash, false, ["sign"]));
    };
    start().catch(() => undefined);
    return () => {
      isOver = true;
      clearTimeout(timer);
    };
  }, [secret]);
  return running;
};
