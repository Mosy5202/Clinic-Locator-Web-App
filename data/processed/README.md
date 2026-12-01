# Processed GIS Data

This directory contains SQL seed files for reproducing the processed
clinic and geographic places data in `clinicdb`.

## 1. seed_clinics.sql

Contains 26 prepared health facility records for Zomba District.

The records were generated from the final `public.clinics` table
using PostgreSQL 18.7.

### Contents

- Facility names and districts.
- Original source category codes.
- DHIS2 and MHFR identifiers.
- Ownership and source attribution.
- EPSG:4326 point geometries.
- Record creation timestamps.

The seed file also updates the clinics ID sequence.

### Import

After creating the database, enabling the extensions and creating
the clinics table and indexes, run:

```bash
sudo -u postgres psql -d clinicdb \
  -v ON_ERROR_STOP=1 -f data/processed/seed_clinics.sql
```

## 2. seed_places.sql

Contains 2,962 searchable geographic records for Malawi.

### Data sources

**Administrative boundaries**

Malawi Common Operational Datasets - Administrative Boundaries:

https://data.humdata.org/dataset/cod-ab-mwi

The selected layers contain:
- 32 district polygons.
- 433 administrative level 3 polygons representing Traditional Authorities.

Administrative polygons were converted into representative points
using PostGIS `ST_PointOnSurface()`.

**OpenStreetMap settlements**

Malawi OpenStreetMap data distributed by Geofabrik:

https://download.geofabrik.de/africa/malawi.html

The original places layer contained 2,851 point features.
Unnamed features were excluded, leaving 2,497 named records.

### Contents

- 32 districts.
- 433 Traditional Authorities.
- 2,497 named OSM settlements.
- District and TA associations where spatial matching succeeded.
- EPSG:4326 point geometries.

Some named settlements did not match administrative boundaries.
They were retained with NULL district and TA values.

### Import

After creating the `places` table and its indexes, run:

```bash
sudo -u postgres psql -d clinicdb \
  -v ON_ERROR_STOP=1 -f data/processed/seed_places.sql
```

The seed includes explicit IDs and updates the places identity sequence.

## 3. Important

Both seed files are intended for newly created, empty tables.

Do not import a seed repeatedly into an already populated table.

The SQL dumps were generated using PostgreSQL 18.7.
The tested reconstruction environment used PostgreSQL 18.7 and PostGIS 3.x.

Large raw GIS source files and full PostgreSQL backups are
distributed separately from these seed files.
