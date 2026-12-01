# Clinic Locator Database

## 1. Overview

The project uses PostgreSQL and PostGIS to store and query geographic
health facility and place data.

| Configuration | Value |
|---|---|
| Database name | `clinicdb` |
| PostgreSQL version tested | 18.7 |
| PostGIS | 3.x |
| Additional extension | `pg_trgm` |
| Health facility table | `public.clinics` |
| Geographic places table | `public.places` |
| Clinic study area | Zomba District, Malawi |
| Places coverage | Malawi |
| Spatial reference | EPSG:4326 |

### Main tables

- `public.clinics`: 26 health facilities selected for Zomba District.
- `public.places`: 2,962 geographic records, including districts,
  Traditional Authorities and named settlements.

## 2. Database creation

Create the database:

```bash
sudo -u postgres createdb clinicdb
```

Enable the required extensions:

```bash
sudo -u postgres psql -d clinicdb \
  -v ON_ERROR_STOP=1 -f database/sql/001_enable_postgis.sql
```

Create the clinics table and its indexes:

```bash
sudo -u postgres psql -d clinicdb \
  -v ON_ERROR_STOP=1 -f database/sql/002_create_clinics.sql

sudo -u postgres psql -d clinicdb \
  -v ON_ERROR_STOP=1 -f database/sql/003_spatial_indexes.sql
```

Create the places table and its indexes:

```bash
sudo -u postgres psql -d clinicdb \
  -v ON_ERROR_STOP=1 -f database/sql/005_create_places.sql
```

The extension script enables PostGIS and pg_trgm. Both are required
before creating the places table and its trigram index.

## 3. Load processed data

Import the seed files after creating their respective tables.
They must be imported into newly created, empty tables.

### Health facilities

The clinic seed contains 26 health facility records for Zomba District.

```bash
sudo -u postgres psql -d clinicdb \
  -v ON_ERROR_STOP=1 -f data/processed/seed_clinics.sql
```

### Geographic places

The places seed contains:

- 32 districts.
- 433 Traditional Authorities.
- 2,497 named OSM settlement features.

```bash
sudo -u postgres psql -d clinicdb \
  -v ON_ERROR_STOP=1 -f data/processed/seed_places.sql
```

Both seed files contain explicit IDs and update their associated
sequences.

Do not import either seed repeatedly into a populated table.

## 4. Application database permissions

The Flask application requires read access to both tables.

For the application account `clinic_user`, grant:

```bash
sudo -u postgres psql -d clinicdb -c \
"GRANT USAGE ON SCHEMA public TO clinic_user;
 GRANT SELECT ON public.clinics TO clinic_user;
 GRANT SELECT ON public.places TO clinic_user;"
```

Configure database credentials separately in each development
environment. Never commit passwords.

## 5. Database structure

### public.clinics

Stores health facility names, districts, source identifiers,
ownership, source attribution and geographic point geometry.

### public.places

Stores searchable geographic locations, including districts,
Traditional Authorities, cities, towns, villages and other
named OSM place categories.

| Column | Description |
|---|---|
| `id` | Identity primary key |
| `name` | Geographic feature name |
| `place_type` | District, TA, village, town, etc. |
| `district` | Associated district, nullable |
| `ta` | Associated Traditional Authority, nullable |
| `geom` | Point geometry, EPSG:4326 |

District and TA polygons are represented by points generated
using `ST_PointOnSurface()`. OSM settlement points retain their
source coordinates.

Some named settlements did not match an administrative boundary.
They are retained with NULL district and TA values.

See `docs/database-design.md` for additional database design details.

## 6. Spatial and search queries

Clinic spatial query examples are available in:

`database/sql/004_spatial_queries.sql`

The places table has a GiST spatial index and a GIN trigram index
for geographic and fuzzy name searches.

The Flask `/places` endpoint uses this table to find geographic
locations and return their coordinates.

## 7. Verification

Check the clinic records:

```sql
SELECT COUNT(*) FROM public.clinics;
```

Expected: 26.

Check the geographic records:

```sql
SELECT COUNT(*) FROM public.places;
```

Expected: 2,962.

Check place categories:

```sql
SELECT place_type, COUNT(*)
FROM public.places
GROUP BY place_type
ORDER BY place_type;
```

Check places geometry:

```sql
SELECT GeometryType(geom), ST_SRID(geom), COUNT(*)
FROM public.places
GROUP BY GeometryType(geom), ST_SRID(geom);
```

Expected: 2,962 POINT records with SRID 4326.

## 8. Full database backup

A complete PostgreSQL backup can be shared separately.

Restore a custom-format backup into an empty database using:

```bash
sudo -u postgres createdb clinicdb

sudo -u postgres pg_restore \
  --no-owner --no-acl \
  -d clinicdb clinicdb.dump
```

The full backup is not committed to GitHub. It should be
distributed through approved shared storage.

## 9. Security

Never commit database passwords or `.env` files.

Keep database credentials in local environment configuration.
