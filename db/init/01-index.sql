CREATE EXTENSION IF NOT EXISTS pg_trgm;

-- Artist credit
CREATE INDEX idx_artist_credit_gid ON artist_credit (gid);

CREATE INDEX idx_artist_credit_name_artist ON artist_credit_name (artist);

CREATE INDEX idx_artist_credit_name_credit ON artist_credit_name (artist_credit);

-- -- Recording
-- CREATE INDEX idx_recording_artist_credit
-- ON recording(artist_credit);

-- -- Release
-- CREATE INDEX idx_release_artist_credit
-- ON release(artist_credit);

-- Artist ↔ Artist relationships
CREATE INDEX idx_l_artist_artist_entity0 ON l_artist_artist (entity0);

CREATE INDEX idx_l_artist_artist_entity1 ON l_artist_artist (entity1);

CREATE INDEX idx_artist_tag_artist ON artist_tag (artist);

CREATE INDEX idx_artist_tag__tag ON artist_tag (tag);

CREATE INDEX idx_link_link_type ON link (link_type);

-- CREATE INDEX IF NOT EXISTS artist_name_trgm_idx ON "artist" USING gin (name gin_trgm_ops);

-- CREATE INDEX IF NOT EXISTS artist_sort_name_trgm_idx ON "artist" USING gin (sort_name gin_trgm_ops);

-- Had to change the index to use varchar_pattern_ops because trgm wasn't available on hosting provider.
CREATE INDEX idx_artist_name_lower ON artist (
    lower(name) varchar_pattern_ops
);

CREATE INDEX idx_artist_sort_name_lower ON artist (
    lower(sort_name) varchar_pattern_ops
);

CREATE INDEX IF NOT EXISTS recording_isrc ON isrc (recording);

CREATE INDEX IF NOT EXISTS isrc_isrc ON isrc (isrc);

ALTER TABLE "artist"
ADD COLUMN "search_vector" tsvector GENERATED ALWAYS AS (
    setweight(
        to_tsvector('english', coalesce(name, '')),
        'A'
    ) || setweight(
        to_tsvector(
            'english',
            coalesce(sort_name, '')
        ),
        'B'
    )
) STORED;

CREATE INDEX artist_search_idx ON "artist" USING GIN ("search_vector");