CREATE TABLE records (
  id INTEGER PRIMARY KEY,
  record_key TEXT NOT NULL UNIQUE,
  record_type TEXT NOT NULL,
  title TEXT NOT NULL,

  platform TEXT,
  platform_key TEXT,
  url TEXT,

  status TEXT NOT NULL,
  hold_reason TEXT,

  priority TEXT,
  severity TEXT,

  client TEXT,
  requester TEXT,
  assignment_group TEXT,
  assignee TEXT,

  service TEXT,
  service_offering TEXT,
  ci TEXT,

  opened_at TEXT NOT NULL,
  updated_at TEXT,
  resolved_at TEXT,
  closed_at TEXT,

  category TEXT,
  subcategory TEXT,
  root_cause TEXT,

  folder_path TEXT
);
CREATE TABLE worklog (
  id INTEGER PRIMARY KEY,
  record_key TEXT NOT NULL,
  at TEXT NOT NULL,
  entry TEXT NOT NULL,
  entry_type TEXT DEFAULT 'work',
  author TEXT,
  FOREIGN KEY(record_key) REFERENCES records(record_key)
);
CREATE TABLE time_entries (
  id INTEGER PRIMARY KEY,
  record_key TEXT,
  client TEXT,
  start_at TEXT NOT NULL,
  end_at TEXT,
  seconds INTEGER,
  billable INTEGER DEFAULT 0,
  tags TEXT,
  source TEXT DEFAULT 'timew',
  FOREIGN KEY(record_key) REFERENCES records(record_key)
);
CREATE INDEX idx_records_type ON records(record_type);
CREATE INDEX idx_records_status ON records(status);
CREATE INDEX idx_records_client ON records(client);
CREATE INDEX idx_worklog_record ON worklog(record_key);
CREATE INDEX idx_time_record ON time_entries(record_key);
