
# Processed GIS Data

## seed_clinics.sql

This file contains the 26 prepared health facility records
for Zomba District.

It was generated from the final `public.clinics` table
using PostgreSQL 18.7.

### Contents

- Facility names.
- Facility districts.
- Original source category codes.
- DHIS2 and MHFR identifiers.
- Ownership.
- Source attribution.
- EPSG:4326 point geometries.
- Record creation timestamps.

The seed file also updates the clinics ID sequence after
inserting the records.

### Import requirements

1. Create the `clinicdb` database.
2. Enable PostGIS.
3. Execute the clinics table creation script.
4. Execute the spatial index script.
5. Import this seed file.

From the repository root:

```bash
sudo -u postgres psql -d clinicdb \
  -v ON_ERROR_STOP=1 -f data/processed/seed_clinics.sql
```

### Important

The seed file is intended for a newly created, empty
clinics table.

Do not import it repeatedly into a populated table.

The SQL dump was generated with PostgreSQL 18.7.
The tested reconstruction environment used PostgreSQL 18.7
and PostGIS 3.x.

Large GIS source files and full PostgreSQL backups are
distributed separately from this seed file.
