"""Looks in a server's database for anything sealed to keys, or any key, that the
dump of an earlier one had: `former-gone.py DUMP DATABASE`."""

import sqlite3
import sys
from pathlib import Path

FORMER = {
    "accounts": ["sealing_key", "account_key", "recovery_sealed_key_material"],
    "devices": ["public_key", "sealed_key_material"],
    "join_requests": ["sealed_key_material"],
    "entries": ["sealed_entry_key", "sealed_content"],
    "shares": ["sealed_entry_key", "sealed_name"],
    "links": ["sealed_entry_key", "sealed_secret"],
    "contacts": ["sealed"],
}

earlier = sqlite3.connect(":memory:")
earlier.executescript(Path(sys.argv[1]).read_text())
files = [Path(sys.argv[2] + end) for end in ("", "-wal")]
stored = b"".join(file.read_bytes() for file in files if file.exists())
sought = [
    (table, column, value)
    for table, columns in FORMER.items()
    for column in columns
    for (value,) in earlier.execute(f"SELECT {column} FROM {table}")
    if value
]
left = [(table, column) for table, column, value in sought if value in stored]
print(f"{len(sought)} former values, {len(left)} left: {left}")
sys.exit(0 if len(sought) > 20 and not left else 1)
