BEGIN;


-- 1. Create a temporary table to hold your special artist IDs
CREATE TEMP TABLE spa_artists AS 
SELECT id FROM artist 
WHERE gid IN (
    '89ad4ac3-39f7-470e-963a-56509c546377', -- Various Artists
    '125ec42a-7229-4250-afc5-e057484327fe', -- [unknown]
    'f731ccc4-e22a-43af-a747-64213329e088', -- [anonymous]
    'eec63d3c-3b81-4ad4-b1e4-7c147d4d2b61', -- [no artist]
    '9be7f096-97ec-4615-8957-8d40b5dcbc41', -- [traditional]
    '33cf029c-63b0-41a0-9855-be2a3665fb3b', -- [data]
    '314e1c25-dde7-4e4d-b2f4-0a7b9f7c56dc', -- [dialog]
    '7e84f845-ac16-41fe-9ff8-df12eb32af55'  -- [test artist]
);

-- 2. Index it for speed (important for large JOINs/subqueries)
CREATE INDEX idx_spa_artists_id ON spa_artists(id);


-- =========================
-- Artist ↔ Artist (direct)
-- =========================

INSERT INTO artist_edge (
    source_artist,
    target_artist,
    relationship_id,
    connection_type
)
SELECT
    entity0,
    entity1,
    id,
    'relationship'
FROM l_artist_artist;

-- =========================
-- Artist ↔ Artist via recording
-- =========================

INSERT INTO artist_edge (
    source_artist,
    target_artist,
    recording_id,
    connection_type
)
SELECT
    acn1.artist,
    acn2.artist,
    r.id,
    'recording'
FROM recording r
JOIN artist_credit_name acn1
    ON r.artist_credit = acn1.artist_credit
JOIN artist_credit_name acn2
    ON r.artist_credit = acn2.artist_credit
WHERE acn1.artist <> acn2.artist
   AND acn1.artist NOT IN (SELECT id FROM spa_artists)
   AND acn2.artist NOT IN (SELECT id FROM spa_artists);
-- =========================
-- Artist ↔ Artist via release
-- =========================

INSERT INTO artist_edge (
    source_artist,
    target_artist,
    release_id,
    connection_type
)
SELECT
    acn1.artist,
    acn2.artist,
    rel.id,
    'release'
FROM release rel
JOIN artist_credit_name acn1
    ON rel.artist_credit = acn1.artist_credit
JOIN artist_credit_name acn2
    ON rel.artist_credit = acn2.artist_credit
WHERE acn1.artist <> acn2.artist
AND acn1.artist NOT IN (SELECT id FROM spa_artists)
  AND acn2.artist NOT IN (SELECT id FROM spa_artists);

COMMIT;
