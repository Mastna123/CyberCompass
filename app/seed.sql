-- CyberCompass demo data. Loaded by: python -m flask --app app init-db --reset
-- Only for development and demos. Real accounts never come from here.
-- Parent tables first: tracks, labs, lab_role_groups, users, then everything that points to them.
PRAGMA foreign_keys = ON;

-- Part A: The five tracks (copied from TRACKS in data.py) --
INSERT INTO tracks (id, name, icon, n) VALUES
    ('identity', 'Identity and access',       'bi-key',      1),
    ('data',     'Data handling and sharing', 'bi-folder',   2),
    ('network',  'Network and device',        'bi-wifi',     3),
    ('social',   'Social engineering',        'bi-envelope', 4),
    ('emerging', 'Emerging risk',             'bi-stars',    5);

-- Part B: The 8 core labs (copied from LABS in data.py) --
-- ids must match the keys in lab_content.py
INSERT INTO labs (id, title, track_id, minutes, xp) VALUES
    (1, 'Phishing email', 'social', 15, 150),
    (2, 'Password reuse', 'identity', 15, 150),
    (3, 'MFA push fatigue', 'identity', 15, 150),
    (4, 'Software updates', 'network', 15, 150),
    (5, 'Secure file sharing', 'data', 15, 150),
    (6, 'Payment change fraud', 'social', 15, 150),
    (7, 'Executive impersonation', 'social', 15, 150),
    (8, 'Responding to a report', 'social', 15, 150);


-- Part C: Who each lab is for (role_groups in LABS) --
INSERT INTO lab_role_groups (lab_id, role_group) VALUES
    (1, 'Everyone'),
    (2, 'Everyone'),
    (3, 'Everyone'),
    (4, 'Everyone'),
    (5, 'Everyone'),
    (6, 'Leadership'),
    (6, 'Office staff'),
    (7, 'Office staff'),
    (7, 'Management'),
    (7, 'Frontline staff'),
    (8, 'Leadership'),
    (8, 'Management');



-- Part D: The demo user (copied from CURRENT_USER in data.py) --
INSERT INTO users (id, first_name, initials, role, role_group, org, xp, streak_weeks) VALUES
    (1, 'Alex', 'AL', 'learner', 'Office staff', 'Riverside Accounting', 300, 3); -- XP is 300: 150 each for finished labs 2 and 4

-- Part E: Demo activity, so the pages look like they do now --
-- Times use strftime('%Y-%m-%dT%H:%M:%S', 'now', ...) to match Python's isoformat()

-- Assigned labs 3, 5, 6. Due dates relative to today, e.g. date('now', '+3 days')
INSERT INTO assignments (user_id, lab_id, due) VALUES
    (1, 3, date('now', '+3 days')),
    (1, 5, date('now', '+7 days')),
    (1, 6, date('now', '+14 days'));

-- Finished labs 2 and 4: a try 1 and a try 2 row each. Safe choices: lab 2 = 'D', lab 4 = 'C'
INSERT INTO attempts (user_id, lab_id, try_number, choice, safe, seconds, hints_used, saved_at) VALUES
    (1, 2, 1, 'D', 1, 30, 0, strftime('%Y-%m-%dT%H:%M:%S', 'now', '-7 days')),
    (1, 2, 2, 'C', 0, 45, 1, strftime('%Y-%m-%dT%H:%M:%S', 'now', '-6 days')),
    (1, 4, 1, 'C', 1, 20, 0, strftime('%Y-%m-%dT%H:%M:%S', 'now', '-5 days')),
    (1, 4, 2, 'B', 0, 35, 2, strftime('%Y-%m-%dT%H:%M:%S', 'now', '-4 days'));

-- Lab 1 in progress at 'decide'
INSERT INTO progress (user_id, lab_id, stage, updated_at) VALUES
    (1, 1, 'decide', strftime('%Y-%m-%dT%H:%M:%S', 'now', '-2 days'));
