
# Clinic Locator Database

## 1. Overview

The project uses PostgreSQL with the PostGIS extension for storing and
querying health facility locations.

| Configuration | Value |
|---|---|
| Database name | `clinicdb` |
| PostgreSQL version tested | 18.7 |
| PostGIS | 3.x |
| Main table | `public.clinics` |
| Study area | Zomba District, Malawi |
| Geometry | `POINT` |
| Spatial reference | EPSG:4326 |

## 2. Database creation

Create the database:

```bash
sudo -u postgres createdb clinicdb
```

Connect and execute the SQL scripts from the repository root.

```bash
sudo -u postgres psql -d clinicdb \
  -v ON_ERROR_STOP=1 -f database/sql/001_enable_postgis.sql

sudo -u postgres psql -d clinicdb \
  -v ON_ERROR_STOP=1 -f database/sql/002_create_clinics.sql

sudo -u postgres psql -d clinicdb \
  -v ON_ERROR_STOP=1 -f database/sql/003_spatial_indexes.sql
```

The scripts create the PostGIS extension, clinics table and
required indexes.

## 3. Load facility data

The processed seed file contains 26 health facilities from Zomba District.

After executing the schema scripts, load the seed data:

```bash
sudo -u postgres psql -d clinicdb \
  -v ON_ERROR_STOP=1 -f data/processed/seed_clinics.sql
```

This populates `public.clinics` with the prepared facility records.

The seed file includes explicit IDs and updates the associated sequence.

Do not execute it repeatedly against a populated table.

## 4. Database structure

The main table is `public.clinics`.

It stores:
- Facility name and district.
- Facility classification, when verified.
- Original source category.
- DHIS2 and MHFR identifiers.
- Facility ownership.
- Source attribution.
- Geographic point geometry.
- Record creation timestamp.

See `docs/database-design.md` for the complete schema.

## 5. Spatial queries

Example spatial queries are available in:

`database/sql/004_spatial_queries.sql`

They demonstrate:
- Finding the nearest health facilities.
- Finding facilities within a specified radius.
- Grouping facilities by type.
- Counting registered facilities.

Distances are calculated using PostGIS geography operations and
returned in metres.

## 6. Verification

Check the number of imported facilities:

```sql
SELECT COUNT(*) FROM public.clinics;
```

Check geometry:

```sql
SELECT
    GeometryType(geom),
    ST_SRID(geom),
    COUNT(*)
FROM public.clinics
GROUP BY GeometryType(geom), ST_SRID(geom);
```

Expected geometry: 26 POINT records with SRID 4326.

## 7. Full database backup

A complete PostgreSQL backup can also be shared separately.

Restore a custom-format backup into an empty database using:

```bash
sudo -u postgres createdb clinicdb

sudo -u postgres pg_restore \
  --no-owner --no-acl \
  -d clinicdb clinicdb.dump
```

The full backup is not committed to GitHub.
It should be distributed through approved shared storage.

## 8. Security

Never commit database passwords or `.env` files.

Use the application's configured PostgreSQL user and keep
database credentials in local environment configuration.
