BEGIN;


CREATE MATERIALIZED VIEW mv_artist_genre AS
SELECT
    at.artist               AS artist_id,
    t.id                    AS tag_id,
    t.name                  AS tag_name,
    at.count                AS tag_count
FROM artist_tag at
JOIN tag t ON t.id = at.tag;



CREATE MATERIALIZED VIEW mv_artist_relationship AS
SELECT
    laa.id                    AS relationship_id,
    laa.entity0               AS source_artist,
    laa.entity1               AS target_artist,

    lt.id                     AS link_type_id,
    lt.name                   AS link_type,
    lt.description            AS link_description,

    l.id                      AS link_id,
    laa.link_order,
    laa.entity0_credit,
    laa.entity1_credit

FROM l_artist_artist laa
JOIN link l        ON l.id = laa.link
JOIN link_type lt  ON lt.id = l.link_type;



COMMIT;