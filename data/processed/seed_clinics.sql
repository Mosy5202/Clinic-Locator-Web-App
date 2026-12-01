--
-- PostgreSQL database dump
--

\restrict Vzpm4MBuAc5ri4wyWzszwcxjum5JCZnv6RK6942dYvJZG7L16JNe7yTb6NAWRVM

-- Dumped from database version 18.7 (Ubuntu 18.7-1.pgdg26.04+5)
-- Dumped by pg_dump version 18.7 (Ubuntu 18.7-1.pgdg26.04+5)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: clinics; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (1, 'Airwing Clinic (Zomba)', NULL, 'Zomba-DHO', '0101000020E6100000FE2B2B4D4AB1414066FCFB8C0BC72EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 2, 'FLu5HmxHlNM', 'ZA230015', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (2, 'Bimbi Health Centre', NULL, 'Zomba-DHO', '0101000020E6100000E8D9ACFA5CBD414039A06CCA159E2EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 11, 'gS8A33Rsqjr', 'ZA230083', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (3, 'Chamba Health Centre (Zomba)', NULL, 'Zomba-DHO', '0101000020E6100000D23AAA9A20C2414020D7868A71EE2EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 31, 'T9SOI57r1OF', 'ZA230144', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (4, 'Changalume Barracks Clinic(Muluzi)', NULL, 'Zomba-DHO', '0101000020E610000009FEB7921D9B41400D0BB5A679C72EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 35, 'lOis6dAt7D0', 'ZA230151', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (5, 'Chingale Health Centre', NULL, 'Zomba-DHO', '0101000020E6100000F38E537424974140CFF23CB83BCB2EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 70, 'o0hXXoxJnMI', 'ZA230238', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (6, 'Chisi Health Centre', NULL, 'Zomba-DHO', '0101000020E6100000130F289B72CD4140D8D825AAB7A62EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 88, 'rtb22Ro8Gez', 'ZA230270', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (7, 'Domasi College Clinic', NULL, 'Zomba-DHO', '0101000020E6100000802A2A1574B24140C93DE84AF78D2EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 117, 'mZRwUTkeUC1', 'ZA230346', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (8, 'Domasi Rural Hospital', NULL, 'Zomba-DHO', '0101000020E61000002CD49AE61DB341408D01D9EBDD8F2EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 118, 'U0YwDhBOZeY', 'ZA230347', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (9, 'Lambulira Health Centre', NULL, 'Zomba-DHO', '0101000020E61000004260E5D022AB4140BBFC87F4DBF72EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 223, 'fDKWlLdMpdy', 'ZA230653', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (10, 'Likangala Health Centre', NULL, 'Zomba-DHO', '0101000020E61000008B89CDC7B5C541400BE1D1C611DB2EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 227, 'LBeMMNRQSoU', 'ZA230667', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (11, 'M''mambo Heaith Centre', NULL, 'Zomba-DHO', '0101000020E610000071AC8BDB689441402E3E05C078862EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 250, 'PFhr83vxGgZ', 'ZA230747', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (12, 'Machinjiri Health Centre', NULL, 'Zomba-DHO', '0101000020E61000004512BD8C62B54140F18AE07F2B792EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 252, 'LtrODoKSSgr', 'ZA230755', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (13, 'Maera Health Centre', NULL, 'Zomba-DHO', '0101000020E610000046B6F3FDD4904140506C3EAE0D052FC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 255, 'gSVQoPw8dRz', 'ZA230771', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (14, 'Makwapala Health Centre', NULL, 'Zomba-DHO', '0101000020E6100000EFC9C342ADB94140CA9717601FBD2EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 268, 'ctDR10R37Rw', 'ZA230795', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (15, 'Mwandama Health Centre', NULL, 'Zomba-DHO', '0101000020E61000005C55F65D1198414091DAC4C9FDFE2EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 366, 'jyoWzEvm0XC', 'ZA231073', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (16, 'Naisi Health Centre', NULL, 'Zomba-DHO', '0101000020E61000007E1D386744B1414046BF7D1D38B72EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 380, 'ncRCRH1homB', 'ZA231106', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (17, 'Namadidi Dispensary', NULL, 'Zomba-DHO', '0101000020E6100000562B137EA99F4140330C1F1153D22EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 382, 'bHXisKRaXOR', 'ZA231109', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (18, 'Namasalima Health Centre (Zomba)', NULL, 'Zomba-DHO', '0101000020E6100000E6CB0BB08FBE4140D947A7AE7C762EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 386, 'mR7n2aiuf2m', 'ZA231119', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (19, 'Nasawa Health Centre', NULL, 'Zomba-DHO', '0101000020E6100000C5AC174339A14140F7C264AA60342FC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 399, 'RicJ2qmCw3g', 'ZA231140', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (20, 'Ngwelero Health Centre', NULL, 'Zomba-DHO', '0101000020E6100000ADC090D5ADB64140A0D634EF38552FC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 415, 'grLzTEcg70S', 'ZA231182', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (21, 'Thondwe Health Centre', NULL, 'Zomba-DHO', '0101000020E6100000E73A8DB4549E41406297A8DE1AF82EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 465, 'WSD1egGlSlf', 'ZA231416', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (22, 'City Clinic Zomba', NULL, 'Zomba-DHO', '0101000020E6100000F0552B137EA9414049C9AB730CC82EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 111, 'DMxPrQcg4z4', 'ZA230317', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (23, 'Matawale Urban Health Centre', NULL, 'Zomba-DHO', '0101000020E6100000D925AAB706AE414065E94317D4C72EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 289, 'yREVcFcXe3h', 'ZA230856', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (24, 'Sadzi Health Centre', NULL, 'Zomba-DHO', '0101000020E6100000DB6D179AEBA84140C6E6E3DA50D12EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 449, 'BuyHhYha5dP', 'ZA231305', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (25, 'State House Dispensary', NULL, 'Zomba-DHO', '0101000020E6100000087767EDB6A74140C0E270E657C32EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 460, 'CKRqkhgVqwJ', 'ZA231378', 'Government');
INSERT INTO public.clinics (id, name, facility_type, district, geom, source, source_id, created_at, source_cat, dhis2code, mhfrcode, ownership) VALUES (26, 'Zilindo Health Centre', NULL, 'Zomba-DHO', '0101000020E6100000742497FF90A641408B4160E5D0C22EC0', 'Zenodo: Health Facilities in Malawi (2025)', NULL, '2026-11-29 11:32:50.126383-05', 481, 'P3bvgqs7mIQ', 'ZA231502', 'Government');


--
-- Name: clinics_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.clinics_id_seq', 26, true);


--
-- PostgreSQL database dump complete
--

\unrestrict Vzpm4MBuAc5ri4wyWzszwcxjum5JCZnv6RK6942dYvJZG7L16JNe7yTb6NAWRVM
