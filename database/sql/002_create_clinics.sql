CREATE TABLE IF NOT EXISTS public.clinics (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    facility_type VARCHAR(50),
    district VARCHAR(100),
    geom geometry(Point, 4326) NOT NULL,

    source TEXT,
    source_id TEXT,
    source_cat INTEGER,

    dhis2code TEXT,
    mhfrcode TEXT,
    ownership TEXT,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
