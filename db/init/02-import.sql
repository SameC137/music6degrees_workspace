-- Only import if tables are empty
DO $$
BEGIN
  IF (SELECT COUNT(*) FROM artist) > 0 THEN
    RAISE NOTICE 'MusicBrainz data already imported, skipping';
    RETURN;
  END IF;
END $$;

SET session_replication_role = replica; --Uncomment to handle copy keeping all inconsistencies


COPY artist_type FROM '/data/dump/artist_type';

COPY artist FROM '/data/dump/artist';
COPY artist_credit FROM '/data/dump/artist_credit';
COPY artist_credit_name (artist_credit, position, artist, name, join_phrase) 
FROM '/data/dump/artist_credit_name';
COPY recording FROM '/data/dump/recording';
COPY release FROM '/data/dump/release';
COPY l_artist_artist FROM '/data/dump/l_artist_artist';

COPY link_type FROM '/data/dump/link_type';

COPY link FROM '/data/dump/link';

COPY tag FROM '/data/dump/tag';

COPY artist_tag FROM '/data/dump/artist_tag';

COPY isrc FROM '/data/dump/isrc';
