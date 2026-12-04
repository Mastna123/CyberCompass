-- DEV ONLY: deletes every CyberCompass table and all its data.
-- Run schema.sql afterwards to rebuild the empty tables.
-- Tables that point to others are dropped first, so foreign keys never block a drop.

DROP TABLE IF EXISTS progress;
DROP TABLE IF EXISTS attempts;
DROP TABLE IF EXISTS assignments;
DROP TABLE IF EXISTS lab_role_groups;
DROP TABLE IF EXISTS labs;
DROP TABLE IF EXISTS tracks;
DROP TABLE IF EXISTS users;
