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
    temperature integer,
    years numeric,
    name character varying(50),
    description text NOT NULL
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
    has_life boolean DEFAULT false NOT NULL,
    name character varying(50),
    planet_id integer,
    description text NOT NULL,
    moon_type text NOT NULL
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
    temperature integer,
    description text,
    has_life boolean DEFAULT false NOT NULL,
    name character varying(50),
    star_id integer,
    planet_type text NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_category; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_category (
    planet_category_id integer NOT NULL,
    name character varying(50) NOT NULL,
    description text NOT NULL
);


ALTER TABLE public.planet_category OWNER TO freecodecamp;

--
-- Name: planet_category_planet_category_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_category_planet_category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_category_planet_category_id_seq OWNER TO freecodecamp;

--
-- Name: planet_category_planet_category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_category_planet_category_id_seq OWNED BY public.planet_category.planet_category_id;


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
    name character varying(50),
    temperature integer NOT NULL,
    galaxy_id integer,
    description text NOT NULL,
    star_type text NOT NULL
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
-- Name: planet_category planet_category_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_category ALTER COLUMN planet_category_id SET DEFAULT nextval('public.planet_category_planet_category_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 100, 13600, 'Milky Way', 'Our home galaxy');
INSERT INTO public.galaxy VALUES (2, 120, 10000, 'Andromeda', 'Closest major galaxy');
INSERT INTO public.galaxy VALUES (3, 80, 11000, 'Sombrero', 'Bright central bulge');
INSERT INTO public.galaxy VALUES (4, 90, 11500, 'Whirlpool', 'Famous spiral galaxy with beautiful arms');
INSERT INTO public.galaxy VALUES (5, 85, 12500, 'Messier 81', 'Large spiral galaxy in Ursa Major');
INSERT INTO public.galaxy VALUES (6, 95, 9000, 'Cartwheel', 'Ring-shaped galaxy formed by collision');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, false, 'Moon', 3, 'Earth’s natural satellite', 'Rocky');
INSERT INTO public.moon VALUES (2, false, 'Phobos', 4, 'Inner moon of Mars', 'Rocky');
INSERT INTO public.moon VALUES (3, false, 'Deimos', 4, 'Outer moon of Mars', 'Rocky');
INSERT INTO public.moon VALUES (4, false, 'Io', 5, 'Most volcanic moon of Jupiter', 'Rocky');
INSERT INTO public.moon VALUES (5, false, 'Europa', 5, 'Icy moon with subsurface ocean', 'Icy');
INSERT INTO public.moon VALUES (6, false, 'Ganymede', 5, 'Largest moon in the solar system', 'Rocky');
INSERT INTO public.moon VALUES (7, false, 'Callisto', 5, 'Heavily cratered moon of Jupiter', 'Rocky');
INSERT INTO public.moon VALUES (8, false, 'Titan', 6, 'Saturn’s largest moon', 'Icy');
INSERT INTO public.moon VALUES (9, false, 'Rhea', 6, 'Second-largest moon of Saturn', 'Icy');
INSERT INTO public.moon VALUES (10, false, 'Iapetus', 6, 'Two-toned moon of Saturn', 'Rocky');
INSERT INTO public.moon VALUES (11, false, 'Dione', 6, 'Moon with bright ice cliffs', 'Icy');
INSERT INTO public.moon VALUES (12, false, 'Tethys', 6, 'Moon with large crater Odysseus', 'Icy');
INSERT INTO public.moon VALUES (13, false, 'Enceladus', 6, 'Moon with active geysers', 'Icy');
INSERT INTO public.moon VALUES (14, false, 'Miranda', 7, 'Uranus moon with extreme terrain', 'Icy');
INSERT INTO public.moon VALUES (15, false, 'Ariel', 7, 'Brightest moon of Uranus', 'Icy');
INSERT INTO public.moon VALUES (16, false, 'Umbriel', 7, 'Dark Uranian moon', 'Icy');
INSERT INTO public.moon VALUES (17, false, 'Triton', 8, 'Neptune’s largest moon', 'Icy');
INSERT INTO public.moon VALUES (18, false, 'Nereid', 8, 'Neptune moon with eccentric orbit', 'Icy');
INSERT INTO public.moon VALUES (19, false, 'Charon', 3, 'Largest moon of Pluto', 'Rocky');
INSERT INTO public.moon VALUES (20, false, 'Kerberos', 3, 'Small irregular moon of Pluto', 'Rocky');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 167, 'Closest planet to the Sun', false, 'Mercury', 1, 'Terrestrial');
INSERT INTO public.planet VALUES (2, 464, 'Hottest planet with thick atmosphere', false, 'Venus', 1, 'Terrestrial');
INSERT INTO public.planet VALUES (3, 15, 'Our home planet with life', true, 'Earth', 1, 'Terrestrial');
INSERT INTO public.planet VALUES (4, -60, 'Red planet with possible past life', false, 'Mars', 1, 'Terrestrial');
INSERT INTO public.planet VALUES (5, -108, 'Gas giant with many moons', false, 'Jupiter', 1, 'Gas Giant');
INSERT INTO public.planet VALUES (6, -139, 'Gas giant known for its rings', false, 'Saturn', 1, 'Gas Giant');
INSERT INTO public.planet VALUES (7, -195, 'Ice giant with sideways rotation', false, 'Uranus', 1, 'Ice Giant');
INSERT INTO public.planet VALUES (8, -200, 'Furthest planet, blue color', false, 'Neptune', 1, 'Ice Giant');
INSERT INTO public.planet VALUES (9, 30, 'Exoplanet orbiting Proxima Centauri', false, 'Proxima b', 5, 'Terrestrial');
INSERT INTO public.planet VALUES (10, 20, 'Exoplanet in habitable zone', false, 'Kepler-22b', 6, 'Super Earth');
INSERT INTO public.planet VALUES (11, 1300, 'First exoplanet observed transiting its star', false, 'HD 209458 b', 2, 'Gas Giant');
INSERT INTO public.planet VALUES (12, 0, 'Potentially habitable exoplanet', false, 'Gliese 581g', 3, 'Terrestrial');


--
-- Data for Name: planet_category; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_category VALUES (1, 'Terrestrial', 'Rocky planets with solid surfaces');
INSERT INTO public.planet_category VALUES (2, 'Gas Giant', 'Large planets made mostly of hydrogen and helium');
INSERT INTO public.planet_category VALUES (3, 'Ice Giant', 'Planets with icy compositions and thick atmospheres');
INSERT INTO public.planet_category VALUES (4, 'Dwarf Planet', 'Small bodies that orbit the Sun but are not dominant');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 5778, 1, 'Our solar system star', 'G-Type');
INSERT INTO public.star VALUES (2, 'Sirius', 9940, 1, 'Brightest star seen from Earth', 'A-Type');
INSERT INTO public.star VALUES (3, 'Betelgeuse', 3500, 1, 'Red supergiant nearing end of life', 'M-Type');
INSERT INTO public.star VALUES (4, 'Rigel', 12100, 2, 'Blue supergiant star in Orion', 'B-Type');
INSERT INTO public.star VALUES (5, 'Alpha Centauri A', 5790, 1, 'Closest star system to the Sun', 'G-Type');
INSERT INTO public.star VALUES (6, 'Vega', 9600, 3, 'Bright star in Lyra constellation', 'A-Type');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_category_planet_category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_category_planet_category_id_seq', 4, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: planet_category planet_category_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_category
    ADD CONSTRAINT planet_category_name_key UNIQUE (name);


--
-- Name: planet_category planet_category_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_category
    ADD CONSTRAINT planet_category_pkey PRIMARY KEY (planet_category_id);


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
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

