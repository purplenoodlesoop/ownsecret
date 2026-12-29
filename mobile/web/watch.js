// The app comes in parts. When one of them is cut off, as when a phone goes from one network to
// another, Flutter waits for it for ever and says nothing, before any code of the app has run. So
// the page is loaded again, a few times at most. This is a file of its own, before the others, so
// that it sees when one of them is missing, and without it they still run.
(() => {
  "use strict";

  const TRIES = "ownsecret.tries";
  const MOST = 3;
  const watch = new AbortController();
  const { signal } = watch;

  const again = () => {
    watch.abort();
    const tries = Number(sessionStorage.getItem(TRIES));
    if (tries >= MOST) {
      sessionStorage.removeItem(TRIES);
      document.body.append("OwnSecret did not load. Please load this page again.");
      return;
    }
    sessionStorage.setItem(TRIES, String(tries + 1));
    const load = () => location.reload();
    setTimeout(
      () => (navigator.onLine ? load() : addEventListener("online", load, { once: true })),
      500 * 2 ** tries,
    );
  };

  const stands = () => {
    watch.abort();
    sessionStorage.removeItem(TRIES);
  };

  addEventListener("unhandledrejection", again, { signal });
  addEventListener("error", again, { signal, capture: true });
  addEventListener("flutter-first-frame", stands, { signal });
})();
