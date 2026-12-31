/// Versioned SQLite table definitions and migration scripts for ZooTrail.
///
/// Designed for use with `sqflite`'s `onCreate` and `onUpgrade` callbacks.
class DatabaseSchema {
  const DatabaseSchema._();

  static const int currentVersion = 1;

  static const List<String> createTablesV1 = [
    '''
    CREATE TABLE IF NOT EXISTS park_maps (
      id TEXT PRIMARY KEY,
      name TEXT NOT NULL,
      description TEXT NOT NULL,
      opening_hours TEXT NOT NULL,
      is_simulated INTEGER NOT NULL DEFAULT 1
    );
    ''',
    '''
    CREATE TABLE IF NOT EXISTS exhibits (
      id TEXT PRIMARY KEY,
      park_id TEXT NOT NULL,
      name TEXT NOT NULL,
      zone TEXT NOT NULL,
      map_x REAL NOT NULL CHECK (map_x >= 0.0 AND map_x <= 1.0),
      map_y REAL NOT NULL CHECK (map_y >= 0.0 AND map_y <= 1.0),
      summary TEXT NOT NULL,
      is_accessible INTEGER NOT NULL DEFAULT 1,
      has_audio_guide INTEGER NOT NULL DEFAULT 0,
      is_simulated INTEGER NOT NULL DEFAULT 1,
      FOREIGN KEY (park_id) REFERENCES park_maps (id) ON DELETE CASCADE
    );
    ''',
    '''
    CREATE TABLE IF NOT EXISTS public_paths (
      id TEXT PRIMARY KEY,
      park_id TEXT NOT NULL,
      from_exhibit_id TEXT NOT NULL,
      to_exhibit_id TEXT NOT NULL,
      distance_meters INTEGER NOT NULL CHECK (distance_meters > 0),
      estimated_minutes INTEGER NOT NULL CHECK (estimated_minutes > 0),
      is_step_free INTEGER NOT NULL DEFAULT 1,
      is_simulated INTEGER NOT NULL DEFAULT 1,
      CHECK (from_exhibit_id <> to_exhibit_id),
      FOREIGN KEY (park_id) REFERENCES park_maps (id) ON DELETE CASCADE,
      FOREIGN KEY (from_exhibit_id) REFERENCES exhibits (id) ON DELETE CASCADE,
      FOREIGN KEY (to_exhibit_id) REFERENCES exhibits (id) ON DELETE CASCADE
    );
    ''',
    '''
    CREATE TABLE IF NOT EXISTS animal_profiles (
      id TEXT PRIMARY KEY,
      exhibit_id TEXT NOT NULL,
      common_name TEXT NOT NULL,
      scientific_name TEXT NOT NULL,
      conservation_status TEXT NOT NULL,
      habitat TEXT NOT NULL,
      fun_fact TEXT NOT NULL,
      is_simulated INTEGER NOT NULL DEFAULT 1,
      FOREIGN KEY (exhibit_id) REFERENCES exhibits (id) ON DELETE CASCADE
    );
    ''',
    '''
    CREATE TABLE IF NOT EXISTS feeding_events (
      id TEXT PRIMARY KEY,
      exhibit_id TEXT NOT NULL,
      title TEXT NOT NULL,
      keeper_name TEXT NOT NULL,
      time_label TEXT NOT NULL,
      zone TEXT NOT NULL,
      status TEXT NOT NULL CHECK (status IN ('upcoming', 'liveSoon', 'completed')),
      notes TEXT NOT NULL,
      is_simulated INTEGER NOT NULL DEFAULT 1,
      FOREIGN KEY (exhibit_id) REFERENCES exhibits (id) ON DELETE CASCADE
    );
    ''',
    '''
    CREATE TABLE IF NOT EXISTS stories (
      id TEXT PRIMARY KEY,
      animal_id TEXT NOT NULL,
      title TEXT NOT NULL,
      date_label TEXT NOT NULL,
      summary TEXT NOT NULL,
      chapters_json TEXT NOT NULL,
      audio_duration_seconds INTEGER NOT NULL CHECK (audio_duration_seconds >= 0),
      transcript TEXT NOT NULL,
      is_simulated INTEGER NOT NULL DEFAULT 1,
      FOREIGN KEY (animal_id) REFERENCES animal_profiles (id) ON DELETE CASCADE
    );
    ''',
    '''
    CREATE TABLE IF NOT EXISTS pledges (
      id TEXT PRIMARY KEY,
      title TEXT NOT NULL,
      category TEXT NOT NULL,
      description TEXT NOT NULL,
      is_completed INTEGER NOT NULL DEFAULT 0,
      is_custom INTEGER NOT NULL DEFAULT 0,
      simulated_community_count INTEGER NOT NULL DEFAULT 0 CHECK (simulated_community_count >= 0),
      completed_at_iso TEXT
    );
    ''',
  ];

  /// Ordered migration steps keyed by target schema version.
  static const Map<int, List<String>> migrations = {
    1: createTablesV1,
  };
}
