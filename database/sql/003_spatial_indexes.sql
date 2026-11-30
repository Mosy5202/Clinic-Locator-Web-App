CREATE INDEX IF NOT EXISTS idx_clinics_geom_gist
    ON public.clinics USING GIST (geom);

CREATE INDEX IF NOT EXISTS clinics_geog_idx
    ON public.clinics USING GIST ((geom::geography));

CREATE INDEX IF NOT EXISTS idx_clinics_facility_type
    ON public.clinics (facility_type);

CREATE UNIQUE INDEX IF NOT EXISTS clinics_dhis2code_uidx
    ON public.clinics (dhis2code)
    WHERE dhis2code IS NOT NULL
    AND BTRIM(dhis2code) <> '';

CREATE UNIQUE INDEX IF NOT EXISTS clinics_mhfrcode_uidx
    ON public.clinics (mhfrcode)
    WHERE mhfrcode IS NOT NULL
    AND BTRIM(mhfrcode) <> '';
