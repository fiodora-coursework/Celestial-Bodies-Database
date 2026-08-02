--
-- PostgreSQL database dump
--

-- Dumped from database version 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: catalogue_objects; Type: TABLE; Schema: public; Owner: fiologica
--

CREATE TABLE public.catalogue_objects (
    obj_id integer NOT NULL,
    catalogue character varying(50) NOT NULL,
    designation character varying(50) NOT NULL,
    pub_id integer
);


ALTER TABLE public.catalogue_objects OWNER TO fiologica;

--
-- Name: catalogue_objects_obj_id_seq; Type: SEQUENCE; Schema: public; Owner: fiologica
--

CREATE SEQUENCE public.catalogue_objects_obj_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.catalogue_objects_obj_id_seq OWNER TO fiologica;

--
-- Name: catalogue_objects_obj_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: fiologica
--

ALTER SEQUENCE public.catalogue_objects_obj_id_seq OWNED BY public.catalogue_objects.obj_id;


--
-- Name: catalogues; Type: TABLE; Schema: public; Owner: fiologica
--

CREATE TABLE public.catalogues (
    pub_id integer NOT NULL,
    pub_name character varying(100) NOT NULL,
    pub_type character varying(30) NOT NULL,
    object_types text,
    comment text
);


ALTER TABLE public.catalogues OWNER TO fiologica;

--
-- Name: catalogues_pub_id_seq; Type: SEQUENCE; Schema: public; Owner: fiologica
--

CREATE SEQUENCE public.catalogues_pub_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.catalogues_pub_id_seq OWNER TO fiologica;

--
-- Name: catalogues_pub_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: fiologica
--

ALTER SEQUENCE public.catalogues_pub_id_seq OWNED BY public.catalogues.pub_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: fiologica
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    distance_in_mly numeric(8,3),
    constellation character varying(50) NOT NULL,
    size_in_lightyears integer NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    obj_id integer
);


ALTER TABLE public.galaxy OWNER TO fiologica;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: fiologica
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNER TO fiologica;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: fiologica
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: fiologica
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(50) NOT NULL,
    satellite_of character varying(50) NOT NULL,
    distance_from_planet_in_km integer NOT NULL,
    mean_radius_in_km numeric(8,3),
    tidally_locked boolean NOT NULL,
    orbital_period_in_days numeric(8,3),
    planet_id integer,
    obj_id integer
);


ALTER TABLE public.moon OWNER TO fiologica;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: fiologica
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.moon_moon_id_seq OWNER TO fiologica;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: fiologica
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: fiologica
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    mean_radius_in_km numeric NOT NULL,
    aphelion_in_billions_of_km numeric NOT NULL,
    perihelion_in_billions_of_km numeric NOT NULL,
    has_moons boolean NOT NULL,
    known_moons integer NOT NULL,
    planet_type character varying(30) NOT NULL,
    age_in_billions_of_years numeric(2,1) NOT NULL,
    trivia text NOT NULL,
    star_id integer NOT NULL,
    obj_id integer
);


ALTER TABLE public.planet OWNER TO fiologica;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: fiologica
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.planet_planet_id_seq OWNER TO fiologica;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: fiologica
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: fiologica
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    star_system character varying(50),
    constellation character varying(50),
    galaxy character varying(50) NOT NULL,
    star_type character varying(50),
    distance_from_earth text,
    galaxy_id integer,
    obj_id integer
);


ALTER TABLE public.star OWNER TO fiologica;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: fiologica
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.star_star_id_seq OWNER TO fiologica;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: fiologica
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: catalogue_objects obj_id; Type: DEFAULT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.catalogue_objects ALTER COLUMN obj_id SET DEFAULT nextval('public.catalogue_objects_obj_id_seq'::regclass);


--
-- Name: catalogues pub_id; Type: DEFAULT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.catalogues ALTER COLUMN pub_id SET DEFAULT nextval('public.catalogues_pub_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: catalogue_objects; Type: TABLE DATA; Schema: public; Owner: fiologica
--

COPY public.catalogue_objects (obj_id, catalogue, designation, pub_id) FROM stdin;
46	Gliese Catalogue	Gliese 406	4
50	PA (Point-Agape Survey)	PA-99-N2	7
51	Gaia DR3	381314348667942912	9
1	Horizons	10	1
2	Horizons	199	1
3	Horizons	299	1
4	Horizons	399	1
5	Horizons	499	1
6	Horizons	599	1
7	Horizons	699	1
8	Horizons	799	1
9	Horizons	899	1
10	Horizons	301	1
11	Horizons	401	1
12	Horizons	402	1
13	Horizons	501	1
14	Horizons	502	1
15	Horizons	503	1
16	Horizons	504	1
17	Horizons	518	1
18	Horizons	606	1
19	Horizons	603	1
20	Horizons	604	1
21	Horizons	605	1
22	Horizons	608	1
23	Horizons	601	1
24	Horizons	703	1
25	Horizons	704	1
26	Horizons	801	1
27	Horizons	802	1
28	Horizons	901	1
29	Horizons	905	1
30	Horizons	120050000	1
31	Horizons	2000001	1
32	Horizons	920050000	1
33	Horizons	134340	1
34	Horizons	20090377	1
35	Catalogue des Nebuleuses et des Amas d'Etoiles	M31	2
37	Catalogue des Nebuleuses et des Amas d'Etoiles	M33	2
38	Catalogue des Nebuleuses et des Amas d'Etoiles	M101	2
42	Catalogue des Nebuleuses et des Amas d'Etoiles	M51	2
39	Catalogue des Nebuleuses et des Amas d'Etoiles	M104	2
36	Norton's 2000.0 Star Atlas	Milky Way	5
40	European Southern Observatory	ESO 56-115	8
41	New General Catalogue of Nebulae and Clusters of S	NGC 292	3
43	HD (Henry Draper)	HD 48915	6
44	HD (Henry Draper)	HD 61421	6
47	HD (Henry Draper)	HD 22049	6
48	HD (Henry Draper)	HD 62509	6
49	HD (Henry Draper)	HD 34085	6
45	Gliese Catalogue	Gliese 551	4
\.


--
-- Data for Name: catalogues; Type: TABLE DATA; Schema: public; Owner: fiologica
--

COPY public.catalogues (pub_id, pub_name, pub_type, object_types, comment) FROM stdin;
1	Horizons	Catalogue, datasets	planets, asteroids, comets, stars, small objects, planetary satellites	One of NASA's myriad projects!
2	Catalogue des Nebuleuses et des Amas d'Etoiles	Catalogue	Star clusters, nebulas, galaxies, supernova remnants, and others	Also known as the "Messier Catalogue".
3	New General Catalogue of Nebulae and Clusters of Stars	Catalogue	Deep sky objects - star clusters, nebulae, galaxies.	Usually shortened to "NGC".
4	Gliese Catalogue of Nearby Stars	Catalogue	Stars within 25 parsecs (82ly) of the Sun.	Later updated with collaboration from Hartmut JahreiB. New catalogues are known as the GJ Catalogue.
5	Norton''s 2000.0 Star Atlas and Reference Manual	Star Atlas	Maps of stars at varying times of the year, maps of the Moon, and other reference data.	Uses the Epoch J2000.0 as a reference point.
6	Henry Draper	Catalogue	Stars?	\N
7	Gaia DR3	Catalogue, datasets	Planets, stars, galaxies	From the NASA Gaia mission.
8	European Southern Observatory	Survey Archive	Stars, galaxies, deep sky objects	\N
9	PA (Point-Agape Survey)	Survey data	Stars, potential exoplanets.	Detected a lensing event around PA-99-N2.
\.


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: fiologica
--

COPY public.galaxy (galaxy_id, name, distance_in_mly, constellation, size_in_lightyears, galaxy_type, obj_id) FROM stdin;
1	Andromeda Galaxy	2.500	Andromeda	150000	Barred Spiral Galaxy	35
2	Milky Way Galaxy	\N	Sagittarius	87400	Barred Spiral Galaxy	36
3	Triangulum	2.880	Triangulum	61120	Spiral Galaxy	37
4	Pinwheel Galaxy	21.600	Ursa Major	252000	Intermediate Spiral Galaxy	38
5	Sombrero Galaxy	28.019	Virgo	94900	Peculiar Galaxy	39
6	Large Magellanic Cloud	0.160	Dorado/Mensa	32200	Magellanic Spiral	40
7	Small Magellanic Cloud	0.200	Tucana/Hydrus	18900	Dwarf Irregular Galaxy	41
8	Whirlpool Galaxy	31.020	Canes Venatici	76900	Grand Design Spiral Galaxy	42
\.


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: fiologica
--

COPY public.moon (moon_id, name, satellite_of, distance_from_planet_in_km, mean_radius_in_km, tidally_locked, orbital_period_in_days, planet_id, obj_id) FROM stdin;
1	The Moon	Earth	384399	1737.400	t	29.500	3	10
2	Phobos	Mars	6000	11.000	t	0.319	4	11
3	Deimos	Mars	23460	6.200	t	1.263	4	12
4	Io	Jupiter	422000	1821.600	t	1.769	6	13
5	Europa	Jupiter	417000	1560.800	t	3.551	6	14
6	Ganymede	Jupiter	665000	2634.100	t	7.155	6	15
7	Callisto	Jupiter	1883000	2410.300	t	16.689	6	16
8	Themisto	Jupiter	7400000	82.000	f	129.950	6	17
9	Titan	Saturn	1200000	2574.730	t	15.945	7	18
10	Tethys	Saturn	295000	531.100	t	1.888	7	19
11	Dione	Saturn	377400	561.400	t	2.737	7	20
12	Rhea	Saturn	527000	763.500	t	4.518	7	21
13	Iapetus	Saturn	3561000	734.400	t	79.322	7	22
14	Mimas	Saturn	186000	198.200	t	0.942	7	23
15	Titania	Uranus	436000	788.400	t	8.706	8	24
16	Oberon	Uranus	584000	761.400	t	13.463	8	25
17	Triton	Neptune	354760	1353.400	t	5.877	9	26
18	Nereid	Neptune	5504000	357.000	f	360.140	9	27
19	Charon	Pluto	19596	606.000	t	6.387	10	28
20	Styx	Pluto	42656	8.000	f	20.162	10	29
21	Weywot	Quaoar	13300	82.500	f	12.400	11	30
\.


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: fiologica
--

COPY public.planet (planet_id, name, mean_radius_in_km, aphelion_in_billions_of_km, perihelion_in_billions_of_km, has_moons, known_moons, planet_type, age_in_billions_of_years, trivia, star_id, obj_id) FROM stdin;
6	Jupiter	69911.0	0.816363	0.740595	t	115	Gas Giant	4.6	Jupiter is the oldest of the planets, likely forming before the solar nebula dispersed. It is thought that Jupiter developed 1 million years after the Sun, and 50 million years before Earth.	1	6
1	Mercury	2439.7	0.06982	0.046	f	0	terrestrial	4.5	Named for the Roman God, 'Mercury'. Ancient Greeks knew the planet as 'Hermes' and 'Stilbon', which means 'twinkling'.	1	2
2	Venus	6051.8	0.10894	0.10748	f	0	Terrestrial	4.5	In old Babylonian, the planet Venus was known as Ninsi'anna, meaning 'divine lady, illumination of heaven', and later as Dilbat.	1	3
3	Earth	6371.0	0.152098	0.147098	t	1	Terrestrial	4.5	Earth's name derives from the Old English, 'eorthe', which meant 'ground', or 'dirt'.	1	4
4	Mars	3389.5	0.24926	0.20665	t	2	Terrestrial	4.5	The two moons of Mars are named Phobos and Deimos	1	5
5	Ceres	469.7	0.446	0.381	f	0	Dwarf Planet	4.5	Ceres is found in the asteroid belt between Mars and Jupiter	1	31
7	Saturn	58232.0	1.5145	1.35255	t	293	Gas Giant	4.5	Of Saturn's 293 formally designated moons, only 63 are officially named.	1	7
8	Uranus	25362.0	3.0064	2.7356	t	29	Ice Giant	4.5	Before 'Uranus' became the settled upon name for this planet, William Herschel named it, 'Georgium Sidum', or 'George's Star', after King George III.	1	8
9	Neptune	24622.0	4.540	4.460	t	13	Ice Giant	4.5	In Chinese, Japanese, Korean, and Vietnamese, Neptune's name is translated as 'Sea King Star'.	1	9
10	Pluto	1188.3	7.3759	4.4368	t	5	Dwarf Planet	4.5	The name, 'Pluto', received 150 nominations when the planet was being named in 1930.	1	33
11	Quaoar	548.8	6.8049	6.26815	t	1	Dwarf Planet	4.5	Quaoar is named after the creator deity of the Tongva people, who are indigenous to the Los Angeles Basin area and Southern Channel Islands of California.	1	32
12	Sedna	462.3	140.1732	11.4	f	0	Dwarf Planet	4.5	Sedna takes 11,400 years to complete a single orbit of the Sun.	1	34
\.


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: fiologica
--

COPY public.star (star_id, name, star_system, constellation, galaxy, star_type, distance_from_earth, galaxy_id, obj_id) FROM stdin;
1	The Sun	The Solar System	\N	Milky Way Galaxy	G-Type Main Sequence	149,600,000 km	2	1
2	Sirius A	Sirius System	Canis Major	Milky Way	Main Sequence	8.61ly	2	43
3	Procyon	Procyon System	Canis Minor	Milky Way	Main Sequence / Subgiant	11.45ly	2	44
4	Proxima Centauri	Alpha Centauri	Centaurus	Milky Way Galaxy	Red Dwarf	4.25ly	2	45
5	Wolf 359	Wolf 359 System	Leo	Milky Way Galaxy	Red Dwarf	7.86ly	2	46
6	Epsilon Eridani	Epsilon Eridani System	Eridanus	Milky Way Galaxy	Main Sequence	10.5ly	2	47
7	Pollux	Pollux System	Gemini	Milky Way Galaxy	Red Giant	34ly	2	48
8	Rigel	Rigel System	Orion	Milky Way Galaxy	Blue Supergiant	850ly	2	49
9	PA-99-N2	PA-99-N2 System	Andromeda	Andromeda Galaxy	\N	2.2Mly	1	50
10	AE Andromedae	\N	Andromeda	Andromeda Galaxy	Luminous Blue Variable Type	2.5Mly	1	51
\.


--
-- Name: catalogue_objects_obj_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fiologica
--

SELECT pg_catalog.setval('public.catalogue_objects_obj_id_seq', 51, true);


--
-- Name: catalogues_pub_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fiologica
--

SELECT pg_catalog.setval('public.catalogues_pub_id_seq', 9, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fiologica
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fiologica
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fiologica
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 14, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: fiologica
--

SELECT pg_catalog.setval('public.star_star_id_seq', 10, true);


--
-- Name: catalogue_objects catalogue_objects_designation_key; Type: CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.catalogue_objects
    ADD CONSTRAINT catalogue_objects_designation_key UNIQUE (designation);


--
-- Name: catalogue_objects catalogue_objects_pkey; Type: CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.catalogue_objects
    ADD CONSTRAINT catalogue_objects_pkey PRIMARY KEY (obj_id);


--
-- Name: catalogues catalogues_pkey; Type: CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.catalogues
    ADD CONSTRAINT catalogues_pkey PRIMARY KEY (pub_id);


--
-- Name: catalogues catalogues_pub_name_key; Type: CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.catalogues
    ADD CONSTRAINT catalogues_pub_name_key UNIQUE (pub_name);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_aphelion_in_millions_of_km_key; Type: CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_aphelion_in_millions_of_km_key UNIQUE (aphelion_in_billions_of_km);


--
-- Name: planet planet_mean_radius_in_km_key; Type: CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_mean_radius_in_km_key UNIQUE (mean_radius_in_km);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_perihelion_in_millions_of_km_key; Type: CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_perihelion_in_millions_of_km_key UNIQUE (perihelion_in_billions_of_km);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_name_key; Type: CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_name_key UNIQUE (name);


--
-- Name: catalogue_objects catalogue_objects_pub_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.catalogue_objects
    ADD CONSTRAINT catalogue_objects_pub_id_fkey FOREIGN KEY (pub_id) REFERENCES public.catalogues(pub_id);


--
-- Name: star galaxy_id; Type: FK CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT galaxy_id FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: galaxy galaxy_obj_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_obj_id_fkey FOREIGN KEY (obj_id) REFERENCES public.catalogue_objects(obj_id);


--
-- Name: moon moon_obj_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_obj_id_fkey FOREIGN KEY (obj_id) REFERENCES public.catalogue_objects(obj_id);


--
-- Name: moon planet_id; Type: FK CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT planet_id FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_obj_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_obj_id_fkey FOREIGN KEY (obj_id) REFERENCES public.catalogue_objects(obj_id);


--
-- Name: planet star_id; Type: FK CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT star_id FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_obj_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: fiologica
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_obj_id_fkey FOREIGN KEY (obj_id) REFERENCES public.catalogue_objects(obj_id);


--
-- PostgreSQL database dump complete
--

