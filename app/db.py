"""Opens the SQLite database. Use get_db() everywhere instead of sqlite3.connect()."""
import sqlite3
from pathlib import Path

from flask import current_app, g

DB_PATH = Path(__file__).parent.parent / "db" / "cybercompass.db"
SCHEMA_DIR = Path(__file__).parent


def get_db():
    """One connection per request, with foreign keys turned on."""
    if "db" not in g:
        g.db = sqlite3.connect(current_app.config["DATABASE"])
        g.db.row_factory = sqlite3.Row             # rows act like dicts: row["title"]
        g.db.execute("PRAGMA foreign_keys = ON")   # SQLite turns this off for every new connection
    return g.db


def close_db(error=None):
    """Close this request's connection, if it opened one."""
    connection = g.pop("db", None)
    if connection is not None:
        connection.close()


def init_db(reset=False):
    """Create any missing tables. With reset=True, delete everything first (dev only)."""
    connection = get_db()
    if reset:
        connection.executescript((SCHEMA_DIR / "reset.sql").read_text())
    connection.executescript((SCHEMA_DIR / "schema.sql").read_text())
    if reset:
        connection.executescript((SCHEMA_DIR / "seed.sql").read_text())