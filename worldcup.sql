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

DROP DATABASE worldcup;
--
-- Name: worldcup; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    year integer NOT NULL,
    round character varying(30) NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: teams; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.teams (
    name character varying(30) NOT NULL,
    team_id integer NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: teams team_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (65, 2018, 'Final', 73, 74, 4, 2);
INSERT INTO public.games VALUES (66, 2018, 'Third Place', 75, 76, 2, 0);
INSERT INTO public.games VALUES (67, 2018, 'Semi-Final', 74, 76, 2, 1);
INSERT INTO public.games VALUES (68, 2018, 'Semi-Final', 73, 75, 1, 0);
INSERT INTO public.games VALUES (69, 2018, 'Quarter-Final', 74, 77, 3, 2);
INSERT INTO public.games VALUES (70, 2018, 'Quarter-Final', 76, 78, 2, 0);
INSERT INTO public.games VALUES (71, 2018, 'Quarter-Final', 75, 79, 2, 1);
INSERT INTO public.games VALUES (72, 2018, 'Quarter-Final', 73, 80, 2, 0);
INSERT INTO public.games VALUES (73, 2018, 'Eighth-Final', 76, 81, 2, 1);
INSERT INTO public.games VALUES (74, 2018, 'Eighth-Final', 78, 82, 1, 0);
INSERT INTO public.games VALUES (75, 2018, 'Eighth-Final', 75, 83, 3, 2);
INSERT INTO public.games VALUES (76, 2018, 'Eighth-Final', 79, 84, 2, 0);
INSERT INTO public.games VALUES (77, 2018, 'Eighth-Final', 74, 85, 2, 1);
INSERT INTO public.games VALUES (78, 2018, 'Eighth-Final', 77, 86, 2, 1);
INSERT INTO public.games VALUES (79, 2018, 'Eighth-Final', 80, 87, 2, 1);
INSERT INTO public.games VALUES (80, 2018, 'Eighth-Final', 73, 88, 4, 3);
INSERT INTO public.games VALUES (81, 2014, 'Final', 89, 88, 1, 0);
INSERT INTO public.games VALUES (82, 2014, 'Third Place', 90, 79, 3, 0);
INSERT INTO public.games VALUES (83, 2014, 'Semi-Final', 88, 90, 1, 0);
INSERT INTO public.games VALUES (84, 2014, 'Semi-Final', 89, 79, 7, 1);
INSERT INTO public.games VALUES (85, 2014, 'Quarter-Final', 90, 91, 1, 0);
INSERT INTO public.games VALUES (86, 2014, 'Quarter-Final', 88, 75, 1, 0);
INSERT INTO public.games VALUES (87, 2014, 'Quarter-Final', 79, 81, 2, 1);
INSERT INTO public.games VALUES (88, 2014, 'Quarter-Final', 89, 73, 1, 0);
INSERT INTO public.games VALUES (89, 2014, 'Eighth-Final', 79, 92, 2, 1);
INSERT INTO public.games VALUES (90, 2014, 'Eighth-Final', 81, 80, 2, 0);
INSERT INTO public.games VALUES (91, 2014, 'Eighth-Final', 73, 93, 2, 0);
INSERT INTO public.games VALUES (92, 2014, 'Eighth-Final', 89, 94, 2, 1);
INSERT INTO public.games VALUES (93, 2014, 'Eighth-Final', 90, 84, 2, 1);
INSERT INTO public.games VALUES (94, 2014, 'Eighth-Final', 91, 95, 2, 1);
INSERT INTO public.games VALUES (95, 2014, 'Eighth-Final', 88, 82, 1, 0);
INSERT INTO public.games VALUES (96, 2014, 'Eighth-Final', 75, 96, 2, 1);


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES ('France', 73);
INSERT INTO public.teams VALUES ('Croatia', 74);
INSERT INTO public.teams VALUES ('Belgium', 75);
INSERT INTO public.teams VALUES ('England', 76);
INSERT INTO public.teams VALUES ('Russia', 77);
INSERT INTO public.teams VALUES ('Sweden', 78);
INSERT INTO public.teams VALUES ('Brazil', 79);
INSERT INTO public.teams VALUES ('Uruguay', 80);
INSERT INTO public.teams VALUES ('Colombia', 81);
INSERT INTO public.teams VALUES ('Switzerland', 82);
INSERT INTO public.teams VALUES ('Japan', 83);
INSERT INTO public.teams VALUES ('Mexico', 84);
INSERT INTO public.teams VALUES ('Denmark', 85);
INSERT INTO public.teams VALUES ('Spain', 86);
INSERT INTO public.teams VALUES ('Portugal', 87);
INSERT INTO public.teams VALUES ('Argentina', 88);
INSERT INTO public.teams VALUES ('Germany', 89);
INSERT INTO public.teams VALUES ('Netherlands', 90);
INSERT INTO public.teams VALUES ('Costa Rica', 91);
INSERT INTO public.teams VALUES ('Chile', 92);
INSERT INTO public.teams VALUES ('Nigeria', 93);
INSERT INTO public.teams VALUES ('Algeria', 94);
INSERT INTO public.teams VALUES ('Greece', 95);
INSERT INTO public.teams VALUES ('United States', 96);


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 96, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 96, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: teams teams_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_name_key UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: games games_opponent_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_opponent_id_fkey FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);


--
-- Name: games games_winner_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_winner_id_fkey FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--

