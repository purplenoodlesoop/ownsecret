from playwright.sync_api import Error, sync_playwright

from cdp import App

# WebKit has no virtual authenticator to drive, so the page is handed one made
# in script: it answers as a passkey with a secret does, and counts its answers.
PASSKEYS = """(() => {
  const NAME = "made-up-passkeys";
  const kept = () => JSON.parse(localStorage.getItem(NAME) || "{}");
  const keep = all => localStorage.setItem(NAME, JSON.stringify(all));
  const text = bytes => btoa(String.fromCharCode(...new Uint8Array(bytes)));
  const answer = async (id, options) => {
    const salt = new Uint8Array(options.extensions.prf.eval.first);
    const both = new Uint8Array(id.length + salt.length);
    both.set(id);
    both.set(salt, id.length);
    const first = await crypto.subtle.digest("SHA-256", both);
    return {
      type: "public-key",
      rawId: id.slice().buffer,
      getClientExtensionResults: () => ({ prf: { enabled: true, results: { first } } }),
    };
  };
  const made = {
    create: async ({ publicKey }) => {
      const id = crypto.getRandomValues(new Uint8Array(16));
      keep({ ...kept(), [text(id)]: 0 });
      return answer(id, publicKey);
    },
    get: async ({ publicKey }) => {
      const id = new Uint8Array(publicKey.allowCredentials[0].id);
      const all = kept();
      if (!(text(id) in all)) throw new DOMException("no such passkey", "NotAllowedError");
      keep({ ...all, [text(id)]: all[text(id)] + 1 });
      return answer(id, publicKey);
    },
  };
  window.PublicKeyCredential ||= function PublicKeyCredential() {};
  Object.defineProperty(Navigator.prototype, "credentials", { get: () => made });
})()"""


class WebKit(App):
    def __init__(self):
        self.playwright = sync_playwright().start()
        self.held = self.playwright.webkit.launch()
        self.context = self.held.new_context(
            ignore_https_errors=True, viewport={"width": 480, "height": 900}
        )
        self.page = self.context.new_page()
        self.console = []
        self.asked = {}
        self.page.on("pageerror", lambda said: self.console.append(str(said)[:600]))
        self.page.on("console", lambda said: self.console.append(f"{said.type}: {said.text}"[:600]))
        self.page.on("request", lambda one: self.now(one, "no answer, or not all of it here"))
        self.page.on("requestfinished", lambda one: self.now(one, "here"))
        self.page.on("requestfailed", lambda one: self.now(one, f"failed: {one.failure}"))

    def now(self, request, state):
        self.asked[request] = [request.url, state]

    def js(self, expression):
        return self.page.evaluate(expression)

    def passkeys(self, secrets=True):
        self.context.add_init_script(PASSKEYS)

    def signed(self, authenticator):
        return self.js("localStorage.getItem('made-up-passkeys')")

    def loses_passkeys(self, authenticator):
        self.js("localStorage.removeItem('made-up-passkeys')")

    def leaves(self):
        self.page.goto("about:blank")

    # The page that is left may change its own address at that very moment, which
    # takes the way to the next one away.
    def goes(self, url):
        for _ in range(5):
            try:
                return self.page.goto(url)
            except Error as failure:
                if "cancelled" not in str(failure):
                    raise
        return self.page.goto(url)

    def inserts(self, text):
        self.page.keyboard.insert_text(text)

    def click(self, x, y):
        self.page.mouse.click(x, y)

    def comes_from(self, address):
        self.context.set_extra_http_headers({"x-comes-from": address})

    def picture(self):
        return self.page.screenshot(type="jpeg", quality=30)

    def shot(self, path):
        self.page.screenshot(path=path)
