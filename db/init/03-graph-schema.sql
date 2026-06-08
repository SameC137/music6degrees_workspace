BEGIN;

CREATE TABLE artist_edge (
    id BIGSERIAL PRIMARY KEY,
    source_artist INTEGER NOT NULL,
    target_artist INTEGER NOT NULL,

    -- exactly one of these is non-null
    relationship_id INTEGER,
    recording_id INTEGER,
    release_id INTEGER,

    connection_type TEXT NOT NULL, -- relationship | recording | release
    weight INTEGER NOT NULL DEFAULT 1
);

COMMIT;
