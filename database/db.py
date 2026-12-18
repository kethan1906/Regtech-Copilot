import sqlite3
from pathlib import Path

import config

SCHEMA_PATH = Path(__file__).with_name("schema.sql")


def get_connection(db_path=None) -> sqlite3.Connection:
    """Open a SQLite connection that returns rows addressable by column name."""
    connection = sqlite3.connect(str(db_path or config.DATABASE_PATH))
    connection.row_factory = sqlite3.Row
    connection.execute("PRAGMA foreign_keys = ON")
    return connection


def init_db(connection: sqlite3.Connection, reset: bool = False) -> None:
    """Create the tables/indexes. With reset=True all existing data is dropped first."""
    if reset:
        connection.executescript(
            "DROP TABLE IF EXISTS monitoring_runs;"
            "DROP TABLE IF EXISTS alerts;"
            "DROP TABLE IF EXISTS transactions;"
        )
    connection.executescript(SCHEMA_PATH.read_text())
    connection.commit()
