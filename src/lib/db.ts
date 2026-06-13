import Database from 'better-sqlite3';
import { join } from 'node:path';

const dbPath = process.env.DB_PATH ?? join(process.cwd(), 'guestbook.db');
const db = new Database(dbPath);

db.exec(`
  CREATE TABLE IF NOT EXISTS guestbook (
    id        INTEGER PRIMARY KEY AUTOINCREMENT,
    name      TEXT    NOT NULL,
    website   TEXT,
    message   TEXT    NOT NULL,
    created_at TEXT   NOT NULL DEFAULT (datetime('now'))
  )
`);

export interface Entry {
  id: number;
  name: string;
  website: string | null;
  message: string;
  created_at: string;
}

export function getEntries(): Entry[] {
  return db.prepare(
    'SELECT * FROM guestbook ORDER BY created_at DESC'
  ).all() as Entry[];
}

export function insertEntry(name: string, message: string, website?: string) {
  db.prepare(
    'INSERT INTO guestbook (name, message, website) VALUES (?, ?, ?)'
  ).run(name, message, website ?? null);
}
