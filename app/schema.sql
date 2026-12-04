-- CyberCompass database tables (SQLite).
-- Safe to run again: it only creates tables that don't exist yet.
-- To delete everything and start fresh, run reset.sql first (dev only).

PRAGMA foreign_keys = ON;

-- Part A: Users --

-- One row per account
CREATE TABLE IF NOT EXISTS users (
    id           INTEGER PRIMARY KEY,
    first_name   TEXT    NOT NULL,
    initials     TEXT    NOT NULL,
    role         TEXT    NOT NULL CHECK (role IN ('learner', 'admin')),
    role_group   TEXT    NOT NULL CHECK (role_group IN ('Leadership', 'Management', 'Office staff', 'Frontline staff')),
    org          TEXT    NOT NULL,
    xp           INTEGER NOT NULL DEFAULT 0,
    streak_weeks INTEGER NOT NULL DEFAULT 0
) STRICT;

-- Part B: Tracks and labs --
-- The five tracks. "n" links each track to its colors in theme.css (--track-1, --track-2...)
CREATE TABLE IF NOT EXISTS tracks (
    id   TEXT    PRIMARY KEY,      -- e.g. 'social'
    name TEXT    NOT NULL,
    icon TEXT    NOT NULL,         -- Bootstrap icon class, e.g. 'bi-envelope'
    n    INTEGER NOT NULL
) STRICT;

-- The lab catalog. The words learners read stay in lab_content.py (Justin).
CREATE TABLE IF NOT EXISTS labs (
    id       INTEGER PRIMARY KEY,
    title    TEXT    NOT NULL,
    track_id TEXT    NOT NULL REFERENCES tracks(id),
    minutes  INTEGER NOT NULL,
    xp       INTEGER NOT NULL
) STRICT;

-- Who each lab is for: 'Everyone' or a role group. One row per lab per group.
CREATE TABLE IF NOT EXISTS lab_role_groups (
    lab_id     INTEGER NOT NULL REFERENCES labs(id),
    role_group TEXT    NOT NULL CHECK (role_group IN ('Everyone', 'Leadership', 'Management', 'Office staff', 'Frontline staff')),
    PRIMARY KEY (lab_id, role_group)
) STRICT;

-- Part C: Assignments, tries and progress --
-- Labs a learning administrator assigned to someone
CREATE TABLE IF NOT EXISTS assignments (
    user_id INTEGER NOT NULL REFERENCES users(id),
    lab_id  INTEGER NOT NULL REFERENCES labs(id),
    due     TEXT,                  -- date as YYYY-MM-DD
    PRIMARY KEY (user_id, lab_id)
) STRICT;

-- Every try in the lab player. Reports are built from this table, so rows are only added, never changed.
CREATE TABLE IF NOT EXISTS attempts (
    id         INTEGER PRIMARY KEY,
    user_id    INTEGER NOT NULL REFERENCES users(id),
    lab_id     INTEGER NOT NULL REFERENCES labs(id),
    try_number INTEGER NOT NULL CHECK (try_number IN (1, 2)),
    choice     TEXT    NOT NULL,
    safe       INTEGER NOT NULL CHECK (safe IN (0, 1)),   -- SQLite has no true/false, so 1 means safe
    seconds    INTEGER NOT NULL,
    hints_used INTEGER NOT NULL,
    saved_at   TEXT    NOT NULL
) STRICT;

-- Where each person is in a lab they started and haven't finished. The row is deleted when they finish.
CREATE TABLE IF NOT EXISTS progress (
    user_id    INTEGER NOT NULL REFERENCES users(id),
    lab_id     INTEGER NOT NULL REFERENCES labs(id),
    stage      TEXT    NOT NULL CHECK (stage IN ('learn', 'decide', 'result', 'control', 'retry')),
    updated_at TEXT    NOT NULL,
    PRIMARY KEY (user_id, lab_id)
) STRICT;

