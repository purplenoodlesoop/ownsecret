import base64
import json
import time
import urllib.request

import websocket

OWN = "(e => (e.childElementCount === 0 ? e.textContent : Array.from(e.children).filter(c => c.tagName === 'SPAN').map(c => c.textContent).join(' ')).trim())"

SEEN = f"""Array.from(document.querySelectorAll('flt-semantics, input, textarea'))
  .map(e => [e.tagName, e.getAttribute('role') || '', e.getAttribute('aria-label') || '', {OWN}(e)])"""


# How far the page came, down to Flutter's engine: it makes its view and the
# placeholder before the app's own code runs.
STANDS = """(async () => JSON.stringify({
  at: location.href,
  ready: document.readyState,
  visible: document.visibilityState,
  build: document.documentElement.dataset.build,
  online: navigator.onLine,
  loads: performance.getEntriesByType('navigation').map(one => one.type),
  tries: sessionStorage.getItem('ownsecret.tries'),
  workers: 'serviceWorker' in navigator
    ? (await navigator.serviceWorker.getRegistrations()).map(one =>
        [one.scope, (one.active || one.waiting || one.installing || {}).state])
    : 'none here',
  loader: !!window._flutter?.loader,
  skwasm: !!window._flutter_skwasmInstance,
  view: !!document.querySelector('flutter-view'),
  placeholder: !!document.querySelector('flt-semantics-placeholder'),
  last: performance.getEntriesByType('resource').slice(-6).map(one =>
    [one.name.split('/').pop(), Math.round(one.startTime), Math.round(one.responseEnd), one.decodedBodySize]),
}, null, 1))()"""


class App:
    def __init__(self, port):
        tabs = json.load(urllib.request.urlopen(f"http://127.0.0.1:{port}/json"))
        page = next(t for t in tabs if t["type"] == "page")
        self.ws = websocket.create_connection(
            page["webSocketDebuggerUrl"], timeout=120, suppress_origin=True
        )
        self.next = 0
        self.console = []
        self.asked = {}
        self.begun = {}
        for domain in ("Runtime", "Log", "Network", "Page"):
            self.send(f"{domain}.enable")

    def send(self, method, **params):
        self.next += 1
        mine = self.next
        self.ws.send(json.dumps({"id": mine, "method": method, "params": params}))
        while True:
            said = json.loads(self.ws.recv())
            if "method" in said:
                self.hears(said["method"], said["params"])
            if said.get("id") == mine:
                if "error" in said:
                    raise RuntimeError(f"{method}: {said['error']}")
                return said.get("result", {})

    # What the browser says by itself, for the report of a check that fails.
    def hears(self, event, said):
        if event == "Runtime.exceptionThrown":
            self.console.append(json.dumps(said["exceptionDetails"])[:600])
        elif event == "Runtime.consoleAPICalled":
            words = " ".join(str(one.get("value", one.get("description"))) for one in said["args"])
            self.console.append(f"{said['type']}: {words}"[:600])
        elif event == "Log.entryAdded":
            entry = said["entry"]
            self.console.append(f"{entry['level']}: {entry['text']} {entry.get('url', '')}"[:600])
        elif event == "Network.requestWillBeSent":
            url = said["request"]["url"]
            self.asked[said["requestId"]] = [url, self.begun.pop(said["requestId"], "no answer")]
        # Of a script the other event for an answer comes only with its end. This one may come first of all.
        elif event == "Network.responseReceivedExtraInfo":
            state = f"{said['statusCode']}, not all of it here"
            if said["requestId"] not in self.asked:
                self.begun[said["requestId"]] = state
            elif self.asked[said["requestId"]][1] == "no answer":
                self.asked[said["requestId"]][1] = state
        elif event == "Network.loadingFinished" and said["requestId"] in self.asked:
            self.asked[said["requestId"]][1] = "here"
        elif event == "Network.loadingFailed" and said["requestId"] in self.asked:
            self.asked[said["requestId"]][1] = f"failed: {said['errorText']}"

    def js(self, expression):
        said = self.send(
            "Runtime.evaluate", expression=expression, returnByValue=True, awaitPromise=True
        )
        if "exceptionDetails" in said:
            raise RuntimeError(json.dumps(said["exceptionDetails"])[:600])
        return said["result"].get("value")

    def until(self, expression, seconds=60, what=None):
        end = time.time() + seconds
        while time.time() < end:
            value = self.js(expression)
            if value:
                return value
            time.sleep(0.5)
        raise TimeoutError(what or expression)

    # Waits for a file to be on its way, or cut off, by what the browser says.
    def until_of_files(self, found, what, seconds=30):
        end = time.time() + seconds
        while time.time() < end:
            self.js("0")
            for url, state in self.asked.values():
                if found(url, state):
                    return url
            time.sleep(0.05)
        raise TimeoutError(what)

    # The browser asks again by itself for a file whose answer had not begun.
    def until_begun(self, name):
        return self.until_of_files(
            lambda url, state: url.endswith(name) and "not all of it" in state, f"{name} to begin"
        )

    def until_cut(self, name, why):
        return self.until_of_files(
            lambda url, state: url.endswith(name) and why in state, f"{name} cut off by {why}"
        )

    def passkeys(self, secrets=True):
        self.send("WebAuthn.enable")
        return self.send(
            "WebAuthn.addVirtualAuthenticator",
            options={
                "protocol": "ctap2",
                "ctap2Version": "ctap2_1",
                "transport": "internal",
                "hasResidentKey": True,
                "hasUserVerification": True,
                "isUserVerified": True,
                "hasPrf": secrets,
                "automaticPresenceSimulation": True,
            },
        )["authenticatorId"]

    def signed(self, authenticator):
        said = self.send("WebAuthn.getCredentials", authenticatorId=authenticator)
        return [credential["signCount"] for credential in said["credentials"]]

    def loses_passkeys(self, authenticator):
        self.send("WebAuthn.clearCredentials", authenticatorId=authenticator)

    def leaves(self):
        self.send("Page.navigate", url="about:blank")

    def goes(self, url):
        self.send("Page.navigate", url=url)

    def inserts(self, text):
        self.send("Input.insertText", text=text)

    def open(self, url):
        self.goes(url)
        self.boots()

    def boots(self):
        self.until("!!document.querySelector('flt-semantics-placeholder')", what="the page booting")
        self.js("document.querySelector('flt-semantics-placeholder').click()")
        self.until("document.querySelectorAll('flt-semantics').length > 1", what="semantics")

    def seen(self):
        return self.js(SEEN) or []

    def dump(self):
        try:
            return "\n".join(" ".join(x for x in row if x) for row in self.seen())
        except Exception as failure:
            return str(failure)

    def texts(self):
        return [row[3] or row[2] for row in self.seen() if row[3] or row[2]]

    def shows(self, text, seconds=60):
        return self.until(
            "Array.from(document.querySelectorAll('flt-semantics, input')).some(e => "
            f"{OWN}(e).includes({json.dumps(text)}) || "
            f"(e.getAttribute('aria-label') || '').includes({json.dumps(text)}))",
            seconds,
            what=f"{text!r} on screen",
        )

    def tap(self, text, seconds=60):
        self.shows(text, seconds)
        found = (
            "(() => { const all = Array.from(document.querySelectorAll('flt-semantics'));"
            f" const hit = all.find(e => e.getAttribute('role') === 'button' && (e.textContent.trim() === {json.dumps(text)} || e.getAttribute('aria-label') === {json.dumps(text)}))"
            f" || all.find(e => {OWN}(e) === {json.dumps(text)})"
            f" || all.find(e => e.getAttribute('role') === 'button' && {OWN}(e).startsWith({json.dumps(text)}));"
            " const r = hit.getBoundingClientRect(); return [r.x + r.width / 2, r.y + r.height / 2]; })()"
        )
        self.click(*self.js(found))
        time.sleep(0.5)

    def click(self, x, y):
        for kind in ("mousePressed", "mouseReleased"):
            self.send("Input.dispatchMouseEvent", type=kind, x=x, y=y, button="left", clickCount=1)

    def type(self, label, text):
        field = (
            f"document.querySelector('input[aria-label^={json.dumps(label)}], "
            f"textarea[aria-label^={json.dumps(label)}]')"
        )
        self.until(f"!!{field}", what=f"field {label}")
        for _ in range(10):
            self.js(f"(() => {{ window.typing = {field}; window.typing.focus(); window.typing.click(); }})()")
            time.sleep(0.5)
            if self.js("document.activeElement === window.typing"):
                self.js("window.typing.select()")
                self.inserts(text)
                time.sleep(0.5)
                if self.js("window.typing.value") == text:
                    return
        raise TimeoutError(f"typing into {label}")

    # What takes all of it at once leaves no field to read it back from.
    def pastes(self, label, text, then):
        field = f"document.querySelector('input[aria-label^={json.dumps(label)}]')"
        self.until(f"!!{field}", what=f"field {label}")
        for _ in range(5):
            self.js(f"(() => {{ const one = {field}; one?.focus(); one?.click(); }})()")
            time.sleep(0.5)
            if self.js(f"!!{field} && document.activeElement === {field}"):
                self.inserts(text)
            try:
                return self.shows(then, 5)
            except TimeoutError:
                continue
        raise TimeoutError(f"pasting into {label}")

    # Another caller for the server, which lets each ask only so often. All of
    # them come from this one machine.
    def comes_from(self, address):
        self.address = address
        self.gets_slowly("")

    # The server takes its time for the files of this name.
    def gets_slowly(self, name):
        headers = {"x-comes-from": self.address, "x-slowly": name}
        self.send("Network.setExtraHTTPHeaders", headers=headers)

    def picture(self):
        return base64.b64decode(
            self.send("Page.captureScreenshot", format="jpeg", quality=30)["data"]
        )

    def report(self):
        def tried(ask):
            try:
                return ask()
            except Exception as failure:
                return f"no answer: {failure!r}"[:300]

        return "\n".join(
            [
                "--- the page:",
                str(tried(lambda: self.js(STANDS))),
                "--- on screen:",
                self.dump(),
                "--- the console:",
                *self.console[-40:],
                "--- not here of what was asked for:",
                *[f"{url[:200]}: {state}" for url, state in self.asked.values() if state != "here"],
                f"--- here: {sum(state == 'here' for _, state in self.asked.values())} files",
                "--- a picture, for base64 -d:",
                str(tried(lambda: base64.b64encode(self.picture()).decode())),
                "---",
            ]
        )

    def shot(self, path):
        data = self.send("Page.captureScreenshot", format="png")["data"]
        with open(path, "wb") as file:
            file.write(base64.b64decode(data))
