import base64
import json
import time
import urllib.request

import websocket

OWN = "(e => (e.childElementCount === 0 ? e.textContent : Array.from(e.children).filter(c => c.tagName === 'SPAN').map(c => c.textContent).join(' ')).trim())"

SEEN = f"""Array.from(document.querySelectorAll('flt-semantics, input, textarea'))
  .map(e => [e.tagName, e.getAttribute('role') || '', e.getAttribute('aria-label') || '', {OWN}(e)])"""


class App:
    def __init__(self, port):
        tabs = json.load(urllib.request.urlopen(f"http://127.0.0.1:{port}/json"))
        page = next(t for t in tabs if t["type"] == "page")
        self.ws = websocket.create_connection(
            page["webSocketDebuggerUrl"], timeout=120, suppress_origin=True
        )
        self.next = 0
        self.console = []

    def send(self, method, **params):
        self.next += 1
        mine = self.next
        self.ws.send(json.dumps({"id": mine, "method": method, "params": params}))
        while True:
            said = json.loads(self.ws.recv())
            if said.get("method") == "Runtime.exceptionThrown":
                self.console.append(json.dumps(said["params"]["exceptionDetails"])[:600])
            if said.get("id") == mine:
                if "error" in said:
                    raise RuntimeError(f"{method}: {said['error']}")
                return said.get("result", {})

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
        raise TimeoutError((what or expression) + "\n" + self.dump())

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
        self.send("Runtime.enable")
        self.send("Page.enable")
        self.send("Page.navigate", url=url)

    def inserts(self, text):
        self.send("Input.insertText", text=text)

    def open(self, url):
        self.goes(url)
        self.boots()

    def boots(self):
        self.until("!!document.querySelector('flt-semantics-placeholder')", 300, what="the page booting")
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
            f" || all.find(e => {OWN}(e) === {json.dumps(text)});"
            " const r = hit.getBoundingClientRect(); return [r.x + r.width / 2, r.y + r.height / 2]; })()"
        )
        self.click(*self.js(found))
        time.sleep(0.5)

    def rests(self, text, seconds=60):
        return self.until(
            "Array.from(document.querySelectorAll('flt-semantics')).some(e => e.getAttribute('role') === 'button' && "
            f"(e.textContent.trim() === {json.dumps(text)} || e.getAttribute('aria-label') === {json.dumps(text)}) && "
            "e.getAttribute('aria-disabled') === 'true')",
            seconds,
            what=f"{text!r} with nothing left to do",
        )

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
        raise TimeoutError(f"typing into {label}\n" + self.dump())

    def shot(self, path):
        data = self.send("Page.captureScreenshot", format="png")["data"]
        with open(path, "wb") as file:
            file.write(base64.b64decode(data))
