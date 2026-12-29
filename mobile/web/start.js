(() => {
  "use strict";

  const LINK = "#link/";
  const RENEWED = "ownsecret.renewed";
  const PATIENCE = 3000;
  const { build, at } = document.documentElement.dataset;

  // A link pasted into a tab that already runs the app changes only the part
  // after the #, which the app reads once. This listens before the app does.
  const openedALink = location.hash.startsWith(LINK);
  const moved = (event) => {
    if (openedALink || location.hash.startsWith(LINK)) {
      event.stopImmediatePropagation();
      location.reload();
    }
  };
  addEventListener("popstate", moved);
  addEventListener("hashchange", moved);

  // A browser may hold this page for years without asking for it again, so the
  // page itself asks whether it is still the one the server has.
  const standing = async () => {
    const giveUp = new AbortController();
    const timer = setTimeout(() => giveUp.abort(), PATIENCE);
    try {
      const said = await fetch("/build.json", { cache: "no-store", signal: giveUp.signal });
      return said.ok ? (await said.json()).build : build;
    } catch {
      return build;
    } finally {
      clearTimeout(timer);
    }
  };

  const renewed = async () => {
    if (!build) {
      return false;
    }
    const now = await standing();
    if (!now || now === build || sessionStorage.getItem(RENEWED) === now) {
      return false;
    }
    sessionStorage.setItem(RENEWED, now);
    await fetch(location.pathname, { cache: "reload" });
    location.reload();
    return true;
  };

  const start = () => {
    const app = document.createElement("script");
    app.src = `${at}flutter_bootstrap.js`;
    document.body.append(app);
  };

  renewed().then((leaving) => leaving || start(), start);
})();
