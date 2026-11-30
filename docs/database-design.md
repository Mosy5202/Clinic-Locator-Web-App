# Clinic Locator Database Design

## 1. Database Overview

The Clinic Locator project uses PostgreSQL and PostGIS to store health facility locations and perform spatial queries.

| Configuration | Value |
|---|---|
| Database | clinicdb |
| PostgreSQL version tested | 18.7 |
| PostGIS version | 3.x |
| Main table | public.clinics |
| Study area | Zomba District, Malawi |
| Geometry | POINT |
| Spatial reference | EPSG:4326 |

## 2. Clinics Table

The primary application table is public.clinics.

| Column | Data type | Purpose |
|---|---|---|
| id | SERIAL PRIMARY KEY | Internal facility identifier |
| name | VARCHAR(150) | Facility name |
| facility_type | VARCHAR(50) | Verified facility classification |
| district | VARCHAR(100) | Administrative district |
| geom | geometry(Point, 4326) | Facility location |
| source | TEXT | Dataset attribution |
| source_id | TEXT | Original source identifier, where available |
| source_cat | INTEGER | Original source category code |
| dhis2code | TEXT | DHIS2 facility identifier |
| mhfrcode | TEXT | Malawi Health Facility Registry identifier |
| ownership | TEXT | Facility ownership |
| created_at | TIMESTAMPTZ | Record creation timestamp |

## 3. Spatial Indexing

The database implements:

- GiST index on geom.
- GiST expression index on geom::geography.
- B-tree index on facility_type.
- Partial unique index on dhis2code.
- Partial unique index on mhfrcode.
- Primary key index on id.

These indexes support spatial searches and facility identification.

## 4. Spatial Operations

The database supports:

- Nearest-facility searches using ST_Distance.
- Radius-based searches using ST_DWithin.

Distances are calculated using geography casts so that results and search radii are expressed in metres.

SQL examples are available in:

database/sql/004_spatial_queries.sql

## 5. Current Dataset

The initial database contains 26 health facility records selected for Zomba District from the Zenodo Health Facilities in Malawi dataset (2025).

The original category values are preserved in source_cat.

The facility_type field remains NULL pending verification of the source category definitions.

## 6. Data Integrity

- Facility names were checked for uniqueness in the selected dataset.
- DHIS2 and MHFR identifiers are preserved as text.
- Partial unique indexes protect against duplicate registry identifiers.
- Stored geometries are non-null POINT geometries using EPSG:4326.
- Source attribution is preserved.

## 7. Scope and Privacy

The database stores publicly available health facility locations and related metadata.

It does not store patient records, diagnoses, appointments or other sensitive clinical information.
