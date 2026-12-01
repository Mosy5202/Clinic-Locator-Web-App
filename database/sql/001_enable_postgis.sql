-- Run while connected to the clinicdb database.
-- PostGIS supports geographic and spatial operations.
-- pg_trgm supports fuzzy text matching for place-name searches.

CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS pg_trgm;
