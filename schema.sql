PRAGMA journal_mode=WAL;
PRAGMA foreign_keys=ON;

CREATE TABLE IF NOT EXISTS students (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id TEXT NOT NULL UNIQUE,
    full_name TEXT NOT NULL,
    class_name TEXT NOT NULL,
    section TEXT NOT NULL,
    roll_number TEXT NOT NULL,
    is_active INTEGER NOT NULL DEFAULT 1,
    created_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS categories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_active INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS candidates (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_id INTEGER NOT NULL,
    full_name TEXT NOT NULL,
    student_id TEXT NOT NULL,
    class_name TEXT NOT NULL,
    section TEXT NOT NULL,
    roll_number TEXT NOT NULL,
    photo_path TEXT DEFAULT '',
    is_active INTEGER NOT NULL DEFAULT 1,
    created_at TEXT NOT NULL,
    FOREIGN KEY(category_id) REFERENCES categories(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS votes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id TEXT NOT NULL UNIQUE,
    submitted_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS vote_items (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    vote_id INTEGER NOT NULL,
    category_id INTEGER NOT NULL,
    candidate_id INTEGER NOT NULL,
    FOREIGN KEY(vote_id) REFERENCES votes(id) ON DELETE CASCADE,
    FOREIGN KEY(category_id) REFERENCES categories(id) ON DELETE CASCADE,
    FOREIGN KEY(candidate_id) REFERENCES candidates(id) ON DELETE CASCADE,
    UNIQUE(vote_id, category_id)
);

CREATE TABLE IF NOT EXISTS election_settings (
    key_name TEXT PRIMARY KEY,
    value_text TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS admin_users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    created_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS audit_logs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    actor TEXT NOT NULL,
    action TEXT NOT NULL,
    details TEXT NOT NULL,
    created_at TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_students_student_id ON students(student_id);
CREATE INDEX IF NOT EXISTS idx_candidates_category_id ON candidates(category_id);
CREATE INDEX IF NOT EXISTS idx_votes_student_id ON votes(student_id);
CREATE INDEX IF NOT EXISTS idx_vote_items_category_id ON vote_items(category_id);

INSERT OR IGNORE INTO election_settings(key_name, value_text) VALUES ('election_status', 'Paused');
INSERT OR IGNORE INTO election_settings(key_name, value_text) VALUES ('theme', 'dark');
INSERT OR IGNORE INTO election_settings(key_name, value_text) VALUES ('school_name', 'Smart School');
INSERT OR IGNORE INTO election_settings(key_name, value_text) VALUES ('school_logo', '');
INSERT OR IGNORE INTO election_settings(key_name, value_text) VALUES ('language', 'English');
INSERT OR IGNORE INTO election_settings(key_name, value_text) VALUES ('expected_voters', '1500');
INSERT OR IGNORE INTO election_settings(key_name, value_text) VALUES ('walk_in_voting', '1');
