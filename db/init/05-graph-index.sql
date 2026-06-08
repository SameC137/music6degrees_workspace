BEGIN;

CREATE INDEX idx_artist_edge_source
    ON artist_edge (source_artist);

CREATE INDEX idx_artist_edge_target
    ON artist_edge (target_artist);

CREATE INDEX idx_artist_edge_type
    ON artist_edge (connection_type);

COMMIT;
