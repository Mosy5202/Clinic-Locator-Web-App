
-- =====================================================
-- CLINIC LOCATOR: SPATIAL QUERY EXAMPLES
-- Study area: Zomba District, Malawi
-- Database: clinicdb
-- CRS: EPSG:4326
-- =====================================================


-- 1. FIND THE FIVE NEAREST OTHER CLINICS
-- Reference location: Airwing Clinic (Zomba)

WITH reference AS (
    SELECT
        id,
        geom::geography AS location
    FROM public.clinics
    WHERE name = 'Airwing Clinic (Zomba)'
)
SELECT
    c.id,
    c.name,
    c.facility_type,
    ST_Distance(
        c.geom::geography,
        r.location
    ) AS distance_m
FROM public.clinics c
CROSS JOIN reference r
WHERE c.id <> r.id
ORDER BY distance_m
LIMIT 5;


-- 2. FIND CLINICS WITHIN A 5 KM RADIUS
-- Reference location: Airwing Clinic (Zomba)

WITH reference AS (
    SELECT
        geom::geography AS location
    FROM public.clinics
    WHERE name = 'Airwing Clinic (Zomba)'
)
SELECT
    c.id,
    c.name,
    c.facility_type,
    ST_Distance(
        c.geom::geography,
        r.location
    ) AS distance_m
FROM public.clinics c
CROSS JOIN reference r
WHERE ST_DWithin(
    c.geom::geography,
    r.location,
    5000
)
ORDER BY distance_m;


-- 3. COUNT CLINICS BY FACILITY TYPE

SELECT
    facility_type,
    COUNT(*) AS facility_count
FROM public.clinics
GROUP BY facility_type
ORDER BY facility_count DESC;


-- 4. COUNT ALL REGISTERED FACILITIES

SELECT COUNT(*) AS total_facilities
FROM public.clinics;
