--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: catalogue_objects; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.catalogue_objects (
    catalogue_objects_id integer NOT NULL,
    name character varying(100) NOT NULL,
    designation character varying(50) NOT NULL,
    catalogues_id integer
);


ALTER TABLE public.catalogue_objects OWNER TO freecodecamp;

--
-- Name: catalogue_objects_obj_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.catalogue_objects_obj_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.catalogue_objects_obj_id_seq OWNER TO freecodecamp;

--
-- Name: catalogue_objects_obj_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.catalogue_objects_obj_id_seq OWNED BY public.catalogue_objects.catalogue_objects_id;


--
-- Name: catalogues; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.catalogues (
    catalogues_id integer NOT NULL,
    name character varying(100) NOT NULL,
    pub_type character varying(30) NOT NULL,
    object_types text,
    additional_notes text
);


ALTER TABLE public.catalogues OWNER TO freecodecamp;

--
-- Name: catalogues_pub_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.catalogues_pub_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.catalogues_pub_id_seq OWNER TO freecodecamp;

--
-- Name: catalogues_pub_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.catalogues_pub_id_seq OWNED BY public.catalogues.catalogues_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    distance_from_earth_in_mly numeric(8,2),
    constellation character varying(50) NOT NULL,
    size_in_lightyears integer NOT NULL,
    galaxy_type character varying(100) NOT NULL,
    catalogue_objects_id integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    satellite_of character varying(30) NOT NULL,
    planet_id integer NOT NULL,
    distance_from_planet_in_km integer NOT NULL,
    mean_radius_in_km numeric(8,2),
    tidally_locked boolean,
    orbital_period_in_days numeric(8,3),
    catalogue_objects_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    mean_radius_in_km numeric(8,1) NOT NULL,
    aphelion_in_billions_of_km numeric(8,3) NOT NULL,
    perihelion_in_billions_of_km numeric(8,3) NOT NULL,
    has_moon boolean,
    known_moons integer,
    planet_type character varying(30),
    age_in_billions_of_years numeric(2,1),
    nearest_star character varying(30),
    star_id integer,
    galaxy character varying(30),
    galaxy_id integer,
    additional_notes text,
    catalogue_objects_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    star_system character varying(50),
    constellation character varying(50),
    galaxy character varying(30) NOT NULL,
    galaxy_id integer,
    star_type character varying(50),
    distance_from_earth text,
    catalogue_objects_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: catalogue_objects catalogue_objects_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.catalogue_objects ALTER COLUMN catalogue_objects_id SET DEFAULT nextval('public.catalogue_objects_obj_id_seq'::regclass);


--
-- Name: catalogues catalogues_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.catalogues ALTER COLUMN catalogues_id SET DEFAULT nextval('public.catalogues_pub_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: catalogue_objects; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.catalogue_objects VALUES (1, 'Horizons', '10', 1);
INSERT INTO public.catalogue_objects VALUES (2, 'Horizons', '199', 1);
INSERT INTO public.catalogue_objects VALUES (3, 'Horizons', '299', 1);
INSERT INTO public.catalogue_objects VALUES (4, 'Horizons', '399', 1);
INSERT INTO public.catalogue_objects VALUES (5, 'Horizons', '499', 1);
INSERT INTO public.catalogue_objects VALUES (6, 'Horizons', '599', 1);
INSERT INTO public.catalogue_objects VALUES (7, 'Horizons', '699', 1);
INSERT INTO public.catalogue_objects VALUES (8, 'Horizons', '799', 1);
INSERT INTO public.catalogue_objects VALUES (9, 'Horizons', '899', 1);
INSERT INTO public.catalogue_objects VALUES (10, 'Horizons', '301', 1);
INSERT INTO public.catalogue_objects VALUES (11, 'Horizons', '401', 1);
INSERT INTO public.catalogue_objects VALUES (12, 'Horizons', '402', 1);
INSERT INTO public.catalogue_objects VALUES (13, 'Horizons', '501', 1);
INSERT INTO public.catalogue_objects VALUES (14, 'Horizons', '502', 1);
INSERT INTO public.catalogue_objects VALUES (15, 'Horizons', '503', 1);
INSERT INTO public.catalogue_objects VALUES (16, 'Horizons', '504', 1);
INSERT INTO public.catalogue_objects VALUES (17, 'Horizons', '518', 1);
INSERT INTO public.catalogue_objects VALUES (18, 'Horizons', '606', 1);
INSERT INTO public.catalogue_objects VALUES (19, 'Horizons', '603', 1);
INSERT INTO public.catalogue_objects VALUES (20, 'Horizons', '604', 1);
INSERT INTO public.catalogue_objects VALUES (21, 'Horizons', '605', 1);
INSERT INTO public.catalogue_objects VALUES (22, 'Horizons', '608', 1);
INSERT INTO public.catalogue_objects VALUES (23, 'Horizons', '601', 1);
INSERT INTO public.catalogue_objects VALUES (24, 'Horizons', '703', 1);
INSERT INTO public.catalogue_objects VALUES (25, 'Horizons', '704', 1);
INSERT INTO public.catalogue_objects VALUES (26, 'Horizons', '801', 1);
INSERT INTO public.catalogue_objects VALUES (27, 'Horizons', '802', 1);
INSERT INTO public.catalogue_objects VALUES (28, 'Horizons', '901', 1);
INSERT INTO public.catalogue_objects VALUES (29, 'Horizons', '905', 1);
INSERT INTO public.catalogue_objects VALUES (30, 'Horizons', '120050000', 1);
INSERT INTO public.catalogue_objects VALUES (31, 'Horizons', '2000001', 1);
INSERT INTO public.catalogue_objects VALUES (32, 'Horizons', '920050000', 1);
INSERT INTO public.catalogue_objects VALUES (33, 'Horizons', '134340', 1);
INSERT INTO public.catalogue_objects VALUES (34, 'Horizons', '20090377', 1);
INSERT INTO public.catalogue_objects VALUES (35, 'Catalogue des Nebuleuses et des Amas d''Etoiles', 'M31', 2);
INSERT INTO public.catalogue_objects VALUES (36, 'Catalogue des Nebuleuses et des Amas d''Etoiles', 'M33', 2);
INSERT INTO public.catalogue_objects VALUES (37, 'Catalogue des Nebuleuses et des Amas d''Etoiles', 'M101', 2);
INSERT INTO public.catalogue_objects VALUES (38, 'Catalogue des Nebuleuses et des Amas d''Etoiles', 'M51', 2);
INSERT INTO public.catalogue_objects VALUES (39, 'Catalogue des Nebuleuses et des Amas d''Etoiles', 'M104', 2);
INSERT INTO public.catalogue_objects VALUES (40, 'Norton''s 2000.0 Star Atlas', 'Milky Way', 5);
INSERT INTO public.catalogue_objects VALUES (41, 'European Southern Observatory Catalogue', 'ESO 56-115', 8);
INSERT INTO public.catalogue_objects VALUES (42, 'New General Catalogue of Nebulae and Clusters of Stars', 'NGC 292', 3);
INSERT INTO public.catalogue_objects VALUES (43, 'Henry Draper Catalogue', 'HD 48915', 6);
INSERT INTO public.catalogue_objects VALUES (44, 'Henry Draper Catalogue', 'HD 61421', 6);
INSERT INTO public.catalogue_objects VALUES (45, 'Henry Draper Catalogue', 'HD 22049', 6);
INSERT INTO public.catalogue_objects VALUES (46, 'Henry Draper Catalogue', 'HD 62509', 6);
INSERT INTO public.catalogue_objects VALUES (47, 'Henry Draper Catalogue', 'HD 34085', 6);
INSERT INTO public.catalogue_objects VALUES (48, 'Gliese Catalogue', 'Gliese 551', 4);
INSERT INTO public.catalogue_objects VALUES (49, 'Gliese Catalogue', 'Gliese 406', 4);
INSERT INTO public.catalogue_objects VALUES (50, 'PA (Point Agape Survey)', 'PA-99-N2', 7);
INSERT INTO public.catalogue_objects VALUES (51, 'Gaia DR3', '381314348667942912', 9);


--
-- Data for Name: catalogues; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.catalogues VALUES (1, 'NASA JPL Horizons System', 'Catalogue and datasets', 'Planets, asteroids, comets, stars, small objects, planetary satellites', 'The Horizons System is a part of JPL''s Solar System Dynamics mission.');
INSERT INTO public.catalogues VALUES (2, 'Catalogue des Nebuleuses et des Amas d''Etoiles', 'Catalogue', 'Star clusters, nebulae, supernova remnants, galaxies, and other objects', 'Better known as the Messier Catalogue.');
INSERT INTO public.catalogues VALUES (3, 'New General Catalogue of Nebulae and Clusters of Stars', 'Catalogue', 'Deep sky objects - star clusters, nebulae, galaxies.', 'Usually shortened to "NGC" when being referenced. The Index Catalogue (IC) is the first update to the NGC.');
INSERT INTO public.catalogues VALUES (4, 'Gliese Catalogue of Nearby Stars', 'Catalogue', 'Stars within 25 parsecs (82ly) of the Sun.', 'Later updated with collaboration from Hartmut Jahreiß. New catalogues are known as the Gliese-Jahreiß (GJ) Catalogue.');
INSERT INTO public.catalogues VALUES (7, 'Norton''s 2000.0 Star Atlas and Reference Manual', 'Star Atlas', 'Maps of stars at varying times of the year, maps of the Moon, and other reference data.', 'Uses the Epoch J2000.0 as a reference point.');
INSERT INTO public.catalogues VALUES (8, 'Henry Draper Catalogue', 'Catalogue ', 'Stars.', 'Contains 9 volumes, and around a quarter of a million stars.');
INSERT INTO public.catalogues VALUES (9, 'Gaia DR3 ', 'Catalogue and datasets', 'Planets, stars, galaxies', 'From NASA''s Gaia mission.');
INSERT INTO public.catalogues VALUES (10, 'European Southern Observatory Catalogue', 'Survey archive', 'stars, potential exoplanets', 'Data is from observation at La Silla and Paranal, as well as the UK Infrared Telescope facility in Hawaii.');
INSERT INTO public.catalogues VALUES (11, 'PA - Point Agape Survey', 'Survey archive', 'Stars, potential exoplanets', 'Detected a lensing event around a star that could indicate an exoplanet.');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda Galaxy', 2.50, 'Andromeda', 150000, 'Barred Spiral Galaxy', 35);
INSERT INTO public.galaxy VALUES (2, 'Milky Way', NULL, 'Sagittarius', 87400, 'Barred Spiral Galaxy', 36);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 2.88, 'Triangulum', 61120, 'Spiral Galaxy', 37);
INSERT INTO public.galaxy VALUES (4, 'Pinwheel Galaxy', 21.60, 'Ursa Major', 252000, 'Intermediate Spiral Galaxy', 38);
INSERT INTO public.galaxy VALUES (5, 'Sombrero Galaxy', 28.02, 'Virgo', 94900, 'Peculiar Galaxy', 39);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 0.16, 'Dorado / Mensa', 32200, 'Magellanic Spiral', 40);
INSERT INTO public.galaxy VALUES (7, 'Small Magellanic Cloud', 0.20, 'Tucana / Hydrus', 18900, 'Dwarf Irregular Galaxy', 41);
INSERT INTO public.galaxy VALUES (8, 'Whirlpool Galaxy', 31.02, 'Canes Venatici', 76900, 'Grand Design Spiral Galaxy', 42);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 'Earth', 3, 384399, 1737.40, true, 29.500, 10);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Mars', 4, 6000, 11.00, true, 0.319, 11);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Mars', 4, 23460, 6.20, true, 1.263, 12);
INSERT INTO public.moon VALUES (4, 'Io', 'Jupiter', 6, 422000, 1821.60, true, 1.769, 13);
INSERT INTO public.moon VALUES (5, 'Europa', 'Jupiter', 6, 417000, 1560.80, true, 3.551, 14);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Jupiter', 6, 665000, 2634.10, true, 7.155, 15);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Jupiter', 6, 1883000, 2410.30, true, 16.689, 16);
INSERT INTO public.moon VALUES (8, 'Themisto', 'Jupiter', 6, 7400000, 82.00, false, 129.950, 17);
INSERT INTO public.moon VALUES (9, 'Titan', 'Saturn', 7, 1200000, 2574.73, true, 15.945, 18);
INSERT INTO public.moon VALUES (10, 'Tethys', 'Saturn', 7, 295000, 531.10, true, 1.888, 19);
INSERT INTO public.moon VALUES (11, 'Dione', 'Saturn', 7, 377400, 561.40, true, 2.740, 20);
INSERT INTO public.moon VALUES (12, 'Rhea', 'Saturn', 7, 527000, 763.50, true, 4.518, 21);
INSERT INTO public.moon VALUES (13, 'Iapetus', 'Saturn', 7, 3561000, 734.40, true, 79.322, 22);
INSERT INTO public.moon VALUES (14, 'Mimas', 'Saturn', 7, 186000, 198.20, true, 0.942, 23);
INSERT INTO public.moon VALUES (15, 'Titania', 'Uranus', 8, 436000, 788.40, true, 8.706, 24);
INSERT INTO public.moon VALUES (16, 'Oberon', 'Uranus', 8, 584000, 761.40, true, 13.463, 25);
INSERT INTO public.moon VALUES (17, 'Triton', 'Neptune', 9, 354760, 1353.40, true, 5.877, 26);
INSERT INTO public.moon VALUES (18, 'Nereid', 'Neptune', 9, 5504000, 357.00, false, 360.140, 27);
INSERT INTO public.moon VALUES (19, 'Charon', 'Pluto', 10, 19596, 606.00, true, 6.387, 28);
INSERT INTO public.moon VALUES (20, 'Styx', 'Pluto', 10, 42656, 8.00, false, 20.162, 29);
INSERT INTO public.moon VALUES (21, 'Weywot', 'Quaoar', 11, 13300, 82.50, false, 12.400, 30);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 2439.7, 0.070, 0.046, false, 0, 'Terrestrial', 4.5, 'The Sun', 1, 'Milky Way Galaxy', 2, 'Named for the Roman God, "Mercury". Ancient Greeks knew the planet as "Hermes" and "Stilbon", which means "twinkling".', 2);
INSERT INTO public.planet VALUES (2, 'Venus', 6051.8, 0.109, 0.107, false, 0, 'Terrestrial', 4.5, 'The Sun', 1, 'Milky Way Galaxy', 2, 'In old Babylonian, the planet Venus was known a
s "Ninsianna", meaning "divine lady, illumination of heaven".', 3);
INSERT INTO public.planet VALUES (3, 'Earth', 6371.0, 0.152, 0.147, true, 1, 'Terrestrial', 4.5, 'The Sun', 1, 'Milky Way Galaxy', 2, 'The name "Earth" derives from the Old English, "eorthe", which meant "ground", or "dirt".', 4);
INSERT INTO public.planet VALUES (4, 'Mars', 3389.5, 0.249, 0.207, true, 2, 'Terrestrial', 4.5, 'The Sun', 1, 'Milky Way Galaxy', 2, 'The two moons of Mars are named Phobos and Deimos', 5);
INSERT INTO public.planet VALUES (5, 'Ceres', 469.7, 0.446, 0.381, false, 0, 'Dwarf Planet', 4.5, 'The Sun', 1, 'Milky Way Galaxy', 2, 'Ceres is found in the asteroid belt between Mars and Jupiter.', 31);
INSERT INTO public.planet VALUES (6, 'Jupiter', 69911.0, 0.816, 0.741, true, 115, 'Gas Giant', 4.6, 'The Sun', 1, 'Milky Way Galaxy', 2, 'Jupiter is the oldest of the planets, likely forming before the solar nebula dispersed. It is thought that Jupiter developed 1 million years after the Sun, and 50 million years before Earth.', 6);
INSERT INTO public.planet VALUES (7, 'Saturn', 58232.0, 1.515, 1.353, true, 293, 'Gas Giant', 4.5, 'The Sun', 1, 'Milky Way Galaxy', 2, 'Of the 293 formally designated moons of Saturn, only 63 are officially named.', 7);
INSERT INTO public.planet VALUES (8, 'Uranus', 25362.0, 3.010, 2.736, true, 29, 'Ice Giant', 4.5, 'The Sun', 1, 'Milky Way Galaxy', 2, 'Before "Uranus" became the settled upon name for this planet, William Herschel initially named it "Georgium Sidum", after King George III.', 8);
INSERT INTO public.planet VALUES (9, 'Neptune', 24622.0, 4.540, 4.460, true, 13, 'Ice Giant', 4.5, 'The Sun', 1, 'Milky Way Galaxy', 2, 'In Chinese, Japanese, Korean, and Vietnamese, Neptune is known as "Sea King Star".', 9);
INSERT INTO public.planet VALUES (10, 'Pluto', 1188.3, 7.376, 4.437, true, 5, 'Dwarf Planet', 4.5, 'The Sun', 1, 'Milky Way Galaxy', 2, 'The name, "Pluto", received 150 nominations when the planet was being named in 1930.', 33);
INSERT INTO public.planet VALUES (11, 'Quaoar', 548.8, 6.805, 6.268, true, 1, 'Dwarf Planet', 4.5, 'The Sun', 1, 'Milky Way Galaxy', 2, 'Quaoar is named after the creator deity of the Tongva people, who are indigenous to the Los Angeles Basin area and Southern Channel Islands of California.', 32);
INSERT INTO public.planet VALUES (12, 'Sedna', 462.3, 140.173, 11.400, false, 0, 'Dwarf Planet', 4.5, 'The Sun', 1, 'Milky Way Galaxy', 2, 'Sedna takes 11,400 years to complete a single orbit of the Sun.', 34);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'The Sun', 'The Solar System', NULL, 'Milky Way Galaxy', 2, 'G-Type Main Sequence', '149,600,000 km', 1);
INSERT INTO public.star VALUES (2, 'Sirius A', 'Sirius System', 'Canis Major', 'Milky Way Galaxy', 2, 'Main Sequence', '8.61 light years', 43);
INSERT INTO public.star VALUES (3, 'Procyon', 'Procyon System', 'Canis Minor', 'Milky Way Galaxy', 2, 'Main Sequence / Subgiant', '11.45 ly', 44);
INSERT INTO public.star VALUES (4, 'Proxima Centauri', 'Alpha Centauri', 'Centaurus', 'Milky Way Galaxy', 2, 'Red Dwarf', '4.25 light years', 45);
INSERT INTO public.star VALUES (5, 'Wolf 359', 'Wolf 359 System', 'Leo', 'Milky Way Galaxy', 2, 'Red Dwarf', '7.86 light years', 46);
INSERT INTO public.star VALUES (6, 'Epsilon Eridani', 'Epsilon Eridani System', 'Eridanus', 'Milky Way Galaxy', 2, 'Main Sequence', '10.5 light years', 47);
INSERT INTO public.star VALUES (7, 'Pollux', 'Pollux System', 'Gemini', 'Milky Way Galaxy', 2, 'Red Giant', '34 light years', 48);
INSERT INTO public.star VALUES (8, 'Rigel', 'Rigel System', 'Orion', 'Milky Way Galaxy', 2, 'Blue Supergiant', '850 light years', 49);
INSERT INTO public.star VALUES (9, 'PA-99-N2', 'PA-99-N2 System', 'Andromeda', 'Andromeda Galaxy', 1, 'Unknown', '2.2 million light years', 50);
INSERT INTO public.star VALUES (10, 'AE Andromedae', 'Unknown', 'Andromeda', 'Andromeda Galaxy', 1, 'Luminous Blue Variable Type', '2.5 million light years', 51);


--
-- Name: catalogue_objects_obj_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.catalogue_objects_obj_id_seq', 51, true);


--
-- Name: catalogues_pub_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.catalogues_pub_id_seq', 11, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 14, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 10, true);


--
-- Name: catalogue_objects catalogue_objects_designation_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.catalogue_objects
    ADD CONSTRAINT catalogue_objects_designation_key UNIQUE (designation);


--
-- Name: catalogue_objects catalogue_objects_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.catalogue_objects
    ADD CONSTRAINT catalogue_objects_pkey PRIMARY KEY (catalogue_objects_id);


--
-- Name: catalogues catalogues_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.catalogues
    ADD CONSTRAINT catalogues_pkey PRIMARY KEY (catalogues_id);


--
-- Name: catalogues catalogues_pub_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.catalogues
    ADD CONSTRAINT catalogues_pub_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy galaxy_catalogue_objects_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_catalogue_objects_id_fkey FOREIGN KEY (catalogue_objects_id) REFERENCES public.catalogue_objects(catalogue_objects_id);


--
-- Name: moon moon_catalogue_objects_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_catalogue_objects_id_fkey FOREIGN KEY (catalogue_objects_id) REFERENCES public.catalogue_objects(catalogue_objects_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_catalogue_objects_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_catalogue_objects_id_fkey FOREIGN KEY (catalogue_objects_id) REFERENCES public.catalogue_objects(catalogue_objects_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_catalogue_objects_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_catalogue_objects_id_fkey FOREIGN KEY (catalogue_objects_id) REFERENCES public.catalogue_objects(catalogue_objects_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

