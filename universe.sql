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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(50) NOT NULL,
    constellation character varying(50),
    distance_from_earth_mly numeric(5,3),
    diameter_mly integer,
    type character varying(50)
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
    name character varying(50) NOT NULL,
    planet_id integer,
    mean_radius_km integer,
    type character varying(50),
    habitable_potential boolean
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
    type character varying(50) NOT NULL,
    orbit_period_days integer,
    mass_relative_to_earth double precision,
    radius_relative_to_earth double precision,
    description text,
    star_id integer,
    name character varying(50) NOT NULL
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
-- Name: solar_system; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.solar_system (
    solar_system_id integer NOT NULL,
    name character varying(50) NOT NULL,
    no_of_planet integer,
    planet_in_habitable_zone integer
);


ALTER TABLE public.solar_system OWNER TO freecodecamp;

--
-- Name: solar_system_solar_system_name_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.solar_system_solar_system_name_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.solar_system_solar_system_name_seq OWNER TO freecodecamp;

--
-- Name: solar_system_solar_system_name_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.solar_system_solar_system_name_seq OWNED BY public.solar_system.solar_system_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    mass double precision,
    radius double precision,
    inhabitable_planet_chance boolean,
    galaxy_id integer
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
-- Name: solar_system solar_system_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system ALTER COLUMN solar_system_id SET DEFAULT nextval('public.solar_system_solar_system_name_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Sagittarius', 0.000, 180, 'Spiral');
INSERT INTO public.galaxy VALUES (2, 'Andromeda(M31)', 'Andromeda', 2.537, 220, 'Spiral');
INSERT INTO public.galaxy VALUES (3, 'Triangulum(M33)', 'Triangulum', 3.200, 60, 'Spiral');
INSERT INTO public.galaxy VALUES (4, 'Centaurus A (NGC 5128)', 'Centarus', 12.000, 60, 'Elliptical');
INSERT INTO public.galaxy VALUES (5, 'Whirlpool(M51)', 'Canes Vanatici', 23.000, 76, 'Spiral');
INSERT INTO public.galaxy VALUES (6, 'Sombrero(M104)', 'Virgo', 29.000, 50, 'Spiral');
INSERT INTO public.galaxy VALUES (7, 'Black Eye(M64)', 'Coma Berenices', 17.000, 54, 'Spiral');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 1, 0, 'Rocky', false);
INSERT INTO public.moon VALUES (2, 'Ganymede', 6, 2634, 'Icy/Rocky', false);
INSERT INTO public.moon VALUES (3, 'Titan', 10, 2575, 'Icy/Rocky', true);
INSERT INTO public.moon VALUES (4, 'Io', 6, 1821, 'Volcanic/Sulphur', false);
INSERT INTO public.moon VALUES (5, 'Europa', 6, 1561, 'Icy', true);
INSERT INTO public.moon VALUES (6, 'Enceladus', 10, 252, 'Icy', true);
INSERT INTO public.moon VALUES (7, 'Triton', 8, 1353, 'Icy/Rocky', true);
INSERT INTO public.moon VALUES (8, 'Phobos', 7, 11, 'Rocky/Carbonaceous', false);
INSERT INTO public.moon VALUES (9, 'Callisto', 6, 2410, 'Icy/Rocky', true);
INSERT INTO public.moon VALUES (10, 'Titania', 11, 788, 'Icy/Rocky', false);
INSERT INTO public.moon VALUES (11, 'Rhea', 10, 763, 'Icy/Rocky', false);
INSERT INTO public.moon VALUES (12, 'Lapetus', 10, 734, 'Icy/Rocky', false);
INSERT INTO public.moon VALUES (13, 'Oberon', 11, 761, 'Icy/Rocky', false);
INSERT INTO public.moon VALUES (14, 'Umbriel', 11, 585, 'Icy/Rocky', false);
INSERT INTO public.moon VALUES (15, 'Ariel', 11, 579, 'Icy/Rocky', false);
INSERT INTO public.moon VALUES (16, 'Dione', 10, 561, 'Icy/Rocky', true);
INSERT INTO public.moon VALUES (18, 'Miranda', 11, 235, 'Icy/Rocky', false);
INSERT INTO public.moon VALUES (19, 'Mimas', 10, 198, 'Icy', false);
INSERT INTO public.moon VALUES (20, 'Nereid', 8, 170, 'Icy/Rocky', false);
INSERT INTO public.moon VALUES (21, 'Proteus', 8, 210, 'Rocky/Irregular', false);
INSERT INTO public.moon VALUES (17, 'Tetys', 10, 531, 'Icy', false);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (6, 'Gas Giant', 4344, 317.8, 11.2, 'Largest planet in Solar System; Famous Great Red Spot storm', 1, 'Jupiter');
INSERT INTO public.planet VALUES (7, 'Terrestrial', 687, 0.11, 0.53, 'The Red Planet; focus of current robot and future human exploration', 1, 'Mars');
INSERT INTO public.planet VALUES (8, 'Ice Giant', 60225, 17.1, 3.88, 'Farthest known planet from the Sun; known for strong atmospheric winds.', 1, 'Neptune');
INSERT INTO public.planet VALUES (9, 'Terrestrial', 82125, 0.81, 0.95, 'Hottest planet in Solar System due to a runaway greenhouse effect', 1, 'Venus');
INSERT INTO public.planet VALUES (10, 'Gas Giant', 10768, 95.2, 9.45, 'Iconic system composed primarily of water ice particles', 1, 'Saturn');
INSERT INTO public.planet VALUES (11, 'Ice Giant', 30660, 14.4, 4.01, 'Ice giant that rotates on its side, resulting in extreme seasonalchanges.', 1, 'Uranus');
INSERT INTO public.planet VALUES (1, 'Terrestrial', 365, 1, 1, 'Only known planet to harbor life; liquid water on surface', 1, 'Earth');
INSERT INTO public.planet VALUES (12, 'Terrestrial', 6, 0.77, 0.92, 'One of seven rocky planets orbiting an ultracool dwarf star; located in HZ', 8, 'TRAPPIST-1e');
INSERT INTO public.planet VALUES (13, 'Gas Giant(Puffy)', 4, 153.762, 22.288, 'One of the largest known exoplanets by volume due to its extremely low density', 9, 'WASP-17b');
INSERT INTO public.planet VALUES (14, 'Super-Earth', 67, 5.6, 2.2, 'Super-Earth orbiting near or within the habitable zone of a Red Dwarf', 11, 'Gliese 581');
INSERT INTO public.planet VALUES (15, 'Mini-Neptune', 290, 11, 2.4, 'Located in the HZ;size suggests it is a ''mini-Neptune'' or potentially on ocean world.', 10, 'Kepler-22b');
INSERT INTO public.planet VALUES (16, 'Terrestrial', 11, 1.07, 1.1, 'Nearest known exoplanet to Earth; orbits its star within the habitable zone.', 7, 'Proxima b');


--
-- Data for Name: solar_system; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.solar_system VALUES (1, 'Solar System', 8, 1);
INSERT INTO public.solar_system VALUES (2, 'TRAPPIST-1', 7, 3);
INSERT INTO public.solar_system VALUES (3, 'Kepler-90', 8, 0);
INSERT INTO public.solar_system VALUES (4, 'Proxima Centuari', 3, 1);
INSERT INTO public.solar_system VALUES (5, 'Kepler-11', 6, 0);
INSERT INTO public.solar_system VALUES (6, 'Gliese 581', 4, 1);
INSERT INTO public.solar_system VALUES (7, 'Tau Ceti', 4, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 1, true, 1);
INSERT INTO public.star VALUES (2, 'Sirius A', 8.6, 2.06, false, 1);
INSERT INTO public.star VALUES (3, 'Alpha Centauri A', 4.37, 1.22, false, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 20, 764, false, 1);
INSERT INTO public.star VALUES (5, 'Rigel', 21, 79, false, 1);
INSERT INTO public.star VALUES (6, 'Vega', 2.1, 2.78, false, 1);
INSERT INTO public.star VALUES (7, 'Proxima Centauri', 0.12, 0.14, false, 1);
INSERT INTO public.star VALUES (8, 'TRAPPIST-1', 0.08, 0.12, true, 1);
INSERT INTO public.star VALUES (9, 'WASP-17', 1.25, 1.63, false, 1);
INSERT INTO public.star VALUES (10, 'Kepler-22', 0.97, 1.2, true, 1);
INSERT INTO public.star VALUES (11, 'Gliese 581', 0.31, 0.32, true, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 16, true);


--
-- Name: solar_system_solar_system_name_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.solar_system_solar_system_name_seq', 7, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 11, true);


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
-- Name: solar_system solar_system_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_pkey PRIMARY KEY (solar_system_id);


--
-- Name: solar_system solar_system_solar_system_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_solar_system_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star unique_star; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_star UNIQUE (name);


--
-- Name: star galaxy_star_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT galaxy_star_fk FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon planet_moon_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT planet_moon_fk FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet star_planet_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT star_planet_fk FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

