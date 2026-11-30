
# GIS Data Register

## 1. Project Study Area

Zomba District, Southern Region, Malawi.

The project uses health facility locations within the selected
Zomba District study area.

## 2. Health Facility Dataset

| Property | Details |
|---|---|
| Dataset | Health Facilities in Malawi |
| Creators | Patrick Kalonde and Michelle Stanton |
| Publisher | Zenodo |
| Publication date | 9 April 2025 |
| DOI | 10.5281/zenodo.15180663 |
| Source | Malawi Health Facility Registry and DHIS2 |
| Licence | CC BY 4.0 |
| Dataset URL | https://zenodo.org/records/15180663 |

### Citation

Kalonde, P., & Stanton, M. (2025).
Health Facilities in Malawi [Dataset].
Zenodo. https://doi.org/10.5281/zenodo.15180663

### Source limitations

The original dataset combines coordinates from Malawi's Health
Facility Registry and DHIS2.

Its publishers excluded:
- District and central hospitals.
- Facilities that charge user fees.

Consequently, this dataset should not be described as a complete
inventory of every health facility in Malawi or Zomba District.

## 3. Processed Study-Area Dataset

| Property | Value |
|---|---|
| Study area | Zomba District |
| District attribute | Zomba-DHO |
| Extracted facilities | 26 |
| Unique facility names | 26 |
| Unique DHIS2 codes | 26 |
| Unique MHFR codes | 26 |
| Geometry | POINT |
| Storage CRS | EPSG:4326 |

Processed database records are available in:

`processed/seed_clinics.sql`

## 4. Attribute Preparation

The original dataset provides:

| Original field | Database field |
|---|---|
| facility | name |
| cat | source_cat |
| district | district |
| dhis2code | dhis2code |
| mhfrcode | mhfrcode |
| ownership | ownership |
| geom | geom |

The original `cat` field contains 26 unique values in the
Zomba subset.

These codes are preserved in `source_cat`. Their meanings have
not yet been independently established, so `facility_type`
remains NULL pending classification verification.

## 5. Coordinate Processing

The final application database stores point geometries in
EPSG:4326.

During staging import, the original point coordinates were
found to be projected UTM Zone 36S values that had been
labelled with SRID 4326.

The geometries were corrected by interpreting their original
coordinates as EPSG:32736 and transforming them into EPSG:4326.

Each final geometry was converted from MULTIPOINT to POINT.

The transformed coordinates were compared against the
source longitude and latitude attributes.

### Data-quality exception

Domasi College Clinic has source attributes:

- x = 1
- y = -1

These values do not represent its actual location.

Its location was recovered from the original projected
geometry, checked against the surrounding facilities and
visually validated in QGIS.

The geometry, rather than these two erroneous attributes,
was used for the final database record.

## 6. Data Quality and Limitations

- The selected subset contains 26 distinct facility records.
- Facility names, DHIS2 codes and MHFR codes were checked
  for uniqueness.
- All imported geometries were checked for valid, non-empty
  POINT representations and EPSG:4326.
- Facility classifications remain unverified.
- Source exclusions and possible coverage gaps should be
  considered when interpreting search results.

## 7. Attribution

The original dataset is distributed under the Creative Commons
Attribution 4.0 International licence.

Source users must provide appropriate credit to the dataset
creators, include the licence reference and indicate changes
made to the source data.

Licence:
https://creativecommons.org/licenses/by/4.0/
