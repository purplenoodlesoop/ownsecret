import json
import re
import subprocess
import sys
import traceback

import cdp

NO_SECRET = "cannot give back the secret"


opened = []


def browser(at):
    if at == "webkit":
        from webkit import WebKit as App

        app = App()
    else:
        app = cdp.App(int(at))
    app.comes_from(f"198.51.100.{list(SCENARIOS).index(scenario) + 1}")
    opened.append(app)
    return app


NO_ADDRESS = "An address is shaped like"


# On a machine with much else to do the page may miss what is typed as the field
# comes up. Then it says that this is no address.
def signs_up(app, server, email):
    app.tap("Make a new account")
    for _ in range(5):
        app.type("Email address", email)
        app.tap("Continue")
        app.until(
            f"[{json.dumps(NO_ADDRESS)}, {json.dumps(NO_SECRET)}, 'I have written them down']"
            ".some(said => document.body.innerText.includes(said) || "
            "Array.from(document.querySelectorAll('flt-semantics')).some(e => "
            "(e.textContent + e.getAttribute('aria-label')).includes(said)))",
            what="an answer to the address",
        )
        if not any(NO_ADDRESS in text for text in app.texts()):
            return


def phrase(app):
    app.shows("I have written them down")
    words = {}
    for text in app.texts():
        found = re.fullmatch(r"(\d+)\s+(\w+)", text)
        if found:
            words[int(found.group(1))] = found.group(2)
    assert len(words) == 12, app.texts()
    return words


def gives_words_back(app, words):
    app.tap("I have written them down")
    app.shows("Make the account")
    for _ in range(4):
        label = next(row[2] for row in app.seen() if row[0] == "INPUT")
        position = int(re.match(r"Word (\d+) of 12", label).group(1))
        app.type(f"Word {position} of 12", words[position])
        app.tap(words[position])
    app.shows("All four are here")
    app.tap("Make the account")


def keeps_its_account(port, server, email):
    app = browser(port)
    app.passkeys()
    app.open(server + "/")
    signs_up(app, server, email)
    words = phrase(app)
    gives_words_back(app, words)
    app.shows("Nothing here yet.")
    app.tap("Add entry")
    app.tap("Something else")
    app.type("Name", "Bank")
    app.type("Key", "password")
    app.tap("Save")
    app.shows("Touch a card to copy it.")
    app.tap("Close")
    app.shows("Bank")
    kept = app.js("localStorage.getItem('ownsecret.kept')")
    assert kept and email not in kept and "Bank" not in kept, kept
    app.open(server + "/")
    app.shows("Bank")
    app.tap("You")
    app.tap("Lock now")
    app.shows("Bank")
    print("phrase: " + " ".join(words[position] for position in sorted(words)))


def brings_back(app, server, words):
    app.tap("Use the recovery phrase")
    app.pastes("Word 1 of 12", " ".join(words), "All twelve are here")
    app.tap("Bring the account back")
    app.shows("Bank")


# None of these is in a font that the app brings. Which of the Chinese and
# Japanese ones draws a sign is for Flutter to say.
TEXTS = {
    "notocoloremoji": "😀🔑",
    "notosans(sc|tc|hk|jp)": "银行ぎんこう",
    "notosanskr": "은행",
}


def fonts(app):
    return app.js(
        "performance.getEntriesByType('resource').map(e => e.name)"
        ".filter(name => name.includes('/noto'))"
    )


def shows_every_script(port, server, email):
    app = browser(port)
    app.passkeys()
    app.open(server + "/")
    signs_up(app, server, email)
    gives_words_back(app, phrase(app))
    app.shows("Nothing here yet.")
    assert fonts(app) == [], fonts(app)
    app.tap("Add entry")
    app.tap("Something else")
    app.type("Name", "Bank " + " ".join(TEXTS.values()))
    for family in TEXTS:
        app.until(
            "performance.getEntriesByType('resource').some(e => "
            f"e.name.startsWith(location.origin) && /[/]{family}[/]/.test(e.name) "
            "&& e.decodedBodySize > 1000)",
            what=f"a font of {family} from the server",
        )
    elsewhere = app.js(
        "performance.getEntriesByType('resource').map(e => e.name)"
        ".filter(name => /^http/.test(name) && !name.startsWith(location.origin))"
    )
    assert elsewhere == [], elsewhere
    print("\n".join(["fonts:", *fonts(app)]))


def recovers(port, server, *words):
    app = browser(port)
    authenticator = app.passkeys()
    app.open(server + "/")
    brings_back(app, server, words)
    app.tap("You")
    app.tap("Your devices")
    app.shows("Chrome on Linux")
    app.loses_passkeys(authenticator)
    app.open(server + "/")
    app.tap("Forget this browser", seconds=600)
    app.shows("Use the recovery phrase")
    assert app.js("localStorage.getItem('ownsecret.kept')") is None
    brings_back(app, server, words)


def titled(app, title):
    app.until(
        "Array.from(document.querySelectorAll('h1, h2, h3, h4, h5, h6')).some(e => "
        f"e.textContent.trim() === {json.dumps(title)})",
        what=f"{title!r} as the title",
    )


def makes_a_link(port, server, email):
    app = browser(port)
    authenticator = app.passkeys()
    app.open(server + "/")
    signs_up(app, server, email)
    gives_words_back(app, phrase(app))
    app.shows("Nothing here yet.")
    app.tap("Add entry")
    app.tap("Something else")
    app.type("Name", "Bank")
    app.type("Key", "password")
    app.tap("Save")
    app.tap("Shared with")
    app.js("navigator.clipboard.writeText = text => { window.copied = text; return Promise.resolve(); }")
    app.tap("Make a link")
    app.tap("Copy link")
    link = app.until("window.copied", what="the link copied")
    assert link.startswith(server + "/#link/"), link
    kept = app.js("localStorage.getItem('ownsecret.kept')")
    signed = app.signed(authenticator)
    app.leaves()
    app.open(link)
    titled(app, "Bank")
    app.shows("Touch a card to copy it.")
    assert app.js("localStorage.getItem('ownsecret.kept')") == kept
    assert app.signed(authenticator) == signed, signed
    print("link: " + link)


def opens_a_link(port, server, link):
    app = browser(port)
    app.open(link)
    # An ordinary start is not taken for one that was cut off.
    assert loads(app) == ["navigate"], loads(app)
    titled(app, "Bank")
    app.shows("Touch a card to copy it.")
    assert app.js("localStorage.getItem('ownsecret.kept')") is None


def follows_a_pasted_link(port, server, link):
    app = browser(port)
    app.open(server + "/")
    app.shows("Use the recovery phrase")
    app.js(f"location.hash = {json.dumps(link.split('#')[1])}")
    app.boots()
    titled(app, "Bank")
    app.shows("Touch a card to copy it.")


def comes_back_inside_an_entry(port, server, email):
    app = browser(port)
    app.passkeys()
    app.open(server + "/")
    signs_up(app, server, email)
    gives_words_back(app, phrase(app))
    app.shows("Nothing here yet.")
    app.tap("Add entry")
    app.tap("Something else")
    app.type("Name", "Bank")
    app.tap("Save")
    app.shows("Touch a card to copy it.")
    inside = app.js("location.href")
    assert "/entries/" in inside, inside
    app.leaves()
    app.open(inside)
    app.shows("Shared with")
    app.tap("Close")
    app.shows("Bank")


def takes_up_a_new_page(port, server, *deploys):
    app = browser(port)
    app.open(server + "/")
    app.shows("Use the recovery phrase")
    held = app.js("document.documentElement.dataset.build")
    subprocess.run(deploys, check=True)
    app.leaves()
    app.goes(server + "/")
    app.until(
        f"![undefined, '', {json.dumps(held)}].includes(document.documentElement?.dataset.build)",
        what="the page the server has now",
    )
    app.boots()
    app.shows("Use the recovery phrase")


def refuses_without_a_secret(port, server, email):
    app = browser(port)
    app.passkeys(secrets=False)
    app.open(server + "/")
    signs_up(app, server, email)
    app.shows(NO_SECRET)
    assert app.js("localStorage.getItem('ownsecret.kept')") is None


def loads(app):
    return app.js("performance.getEntriesByType('navigation').map(one => one.type)")


# All that the browser is fetching is cut off when the machine gets another address, as a phone does
# between two networks, and Flutter then waits for it for ever.
def outlives_another_network(port, server, file, *change):
    app = browser(port)
    app.gets_slowly(file)
    app.goes(server + "/")
    app.until_begun("/" + file)
    subprocess.run(change, check=True)
    app.until_cut(file, "ERR_NETWORK_CHANGED")
    app.gets_slowly("")
    app.boots()
    app.shows("Use the recovery phrase")
    assert loads(app) == ["reload"], loads(app)


SCENARIOS = {
    "keeps": keeps_its_account,
    "writes": shows_every_script,
    "refuses": refuses_without_a_secret,
    "recovers": recovers,
    "links": makes_a_link,
    "opens": opens_a_link,
    "pastes": follows_a_pasted_link,
    "returns": comes_back_inside_an_entry,
    "renews": takes_up_a_new_page,
    "outlives": outlives_another_network,
}

if __name__ == "__main__":
    scenario, port, server, *rest = sys.argv[1:]
    try:
        SCENARIOS[scenario](port, server, *rest)
    except Exception:
        traceback.print_exc()
        print("\n".join(app.report() for app in opened))
        sys.exit(1)
    print(f"{scenario}: held")
