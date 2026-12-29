"""Write the KDBX 4 database the app's import tests read.

Everything the import has to tell apart is in it: an entry with all four of
KeePass's own fields and custom strings of its own, one with nothing but a
title, one past its expiry, one filed under a group, and one in the recycle
bin. The attachment and the history on the first are there to be dropped.
"""

import datetime
import sys
import uuid

from pykeepass import PyKeePass, create_database

PASSWORD = "open sesame"
GONE = datetime.datetime(2020, 1, 1, tzinfo=datetime.timezone.utc)

out = sys.argv[1]
database = create_database(out, password=PASSWORD)
database.database_name = "OwnSecret sample"
root = database.root_group

mail = database.add_entry(
    root,
    "Mail",
    "ann",
    "s3cret",
    url="https://mail.example.org",
    notes="First line\nSecond line",
)
mail.uuid = uuid.UUID(int=1)
mail.set_custom_property("Token", "abc123")
mail.set_custom_property("PIN", "4321", protect=True)
mail.add_attachment(database.add_binary(b"hello"), "note.txt")
mail.save_history()

bare = database.add_entry(root, "Bare", "", "")
bare.uuid = uuid.UUID(int=2)

expired = database.add_entry(root, "Expired", "gone", "x", expiry_time=GONE)
expired.uuid = uuid.UUID(int=3)
expired.expires = True

payroll = database.add_entry(
    database.add_group(root, "Work"), "Payroll", "ann@work", "w0rk"
)
payroll.uuid = uuid.UUID(int=4)

thrown = database.add_entry(root, "Thrown away", "nobody", "x")
thrown.uuid = uuid.UUID(int=5)
database.trash_entry(thrown)

# A tenth of what KeePass asks of Argon2 by default: a test suite runs this
# on every change, and what is being tested is the reading, not the cost.
kdf = database.kdbx.header.value.dynamic_header.kdf_parameters.data.dict
kdf["I"].value = 2
kdf["M"].value = 1024 * 1024

database.save()

read = PyKeePass(out, password=PASSWORD)
print(f"{out}: {read.kdf_algorithm} kdbx {read.version}")
for entry in read.entries:
    print(f"  {entry.uuid} {'/'.join(entry.path)}")
