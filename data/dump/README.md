# Required MusicBrainz DB Dumps

The Postgres initialization scripts expect the following MusicBrainz database dumps to be placed in this directory (`data/dump/`):

- `artist_type`
- `artist`
- `artist_credit`
- `artist_credit_name`
- `recording`
- `release`
- `l_artist_artist`
- `link_type`
- `link`
- `tag`
- `artist_tag`
- `isrc`

These dumps are copied directly into the PostgreSQL container during database initialization.
