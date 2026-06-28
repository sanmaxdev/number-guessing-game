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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
    user_id integer,
    guesses integer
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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22)
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 2, 474);
INSERT INTO public.games VALUES (2, 2, 159);
INSERT INTO public.games VALUES (3, 3, 910);
INSERT INTO public.games VALUES (4, 3, 733);
INSERT INTO public.games VALUES (5, 2, 518);
INSERT INTO public.games VALUES (6, 2, 620);
INSERT INTO public.games VALUES (7, 2, 485);
INSERT INTO public.games VALUES (8, 4, 987);
INSERT INTO public.games VALUES (9, 4, 104);
INSERT INTO public.games VALUES (10, 5, 350);
INSERT INTO public.games VALUES (11, 5, 406);
INSERT INTO public.games VALUES (12, 4, 162);
INSERT INTO public.games VALUES (13, 4, 993);
INSERT INTO public.games VALUES (14, 4, 166);
INSERT INTO public.games VALUES (15, 6, 779);
INSERT INTO public.games VALUES (16, 6, 911);
INSERT INTO public.games VALUES (17, 7, 598);
INSERT INTO public.games VALUES (18, 7, 338);
INSERT INTO public.games VALUES (19, 6, 300);
INSERT INTO public.games VALUES (20, 6, 803);
INSERT INTO public.games VALUES (21, 6, 375);
INSERT INTO public.games VALUES (22, 8, 280);
INSERT INTO public.games VALUES (23, 8, 393);
INSERT INTO public.games VALUES (24, 9, 485);
INSERT INTO public.games VALUES (25, 9, 856);
INSERT INTO public.games VALUES (26, 8, 738);
INSERT INTO public.games VALUES (27, 8, 2);
INSERT INTO public.games VALUES (28, 8, 524);
INSERT INTO public.games VALUES (29, 10, 562);
INSERT INTO public.games VALUES (30, 10, 680);
INSERT INTO public.games VALUES (31, 11, 184);
INSERT INTO public.games VALUES (32, 11, 891);
INSERT INTO public.games VALUES (33, 10, 153);
INSERT INTO public.games VALUES (34, 10, 568);
INSERT INTO public.games VALUES (35, 10, 963);
INSERT INTO public.games VALUES (36, 12, 947);
INSERT INTO public.games VALUES (37, 12, 859);
INSERT INTO public.games VALUES (38, 13, 59);
INSERT INTO public.games VALUES (39, 13, 132);
INSERT INTO public.games VALUES (40, 12, 143);
INSERT INTO public.games VALUES (41, 12, 485);
INSERT INTO public.games VALUES (42, 12, 294);
INSERT INTO public.games VALUES (43, 14, 544);
INSERT INTO public.games VALUES (44, 14, 868);
INSERT INTO public.games VALUES (45, 15, 977);
INSERT INTO public.games VALUES (46, 15, 750);
INSERT INTO public.games VALUES (47, 14, 628);
INSERT INTO public.games VALUES (48, 14, 172);
INSERT INTO public.games VALUES (49, 14, 879);
INSERT INTO public.games VALUES (50, 16, 730);
INSERT INTO public.games VALUES (51, 16, 503);
INSERT INTO public.games VALUES (52, 17, 938);
INSERT INTO public.games VALUES (53, 17, 109);
INSERT INTO public.games VALUES (54, 16, 136);
INSERT INTO public.games VALUES (55, 16, 665);
INSERT INTO public.games VALUES (56, 16, 396);
INSERT INTO public.games VALUES (57, 18, 261);
INSERT INTO public.games VALUES (58, 18, 988);
INSERT INTO public.games VALUES (59, 19, 314);
INSERT INTO public.games VALUES (60, 19, 861);
INSERT INTO public.games VALUES (61, 18, 707);
INSERT INTO public.games VALUES (62, 18, 902);
INSERT INTO public.games VALUES (63, 18, 978);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'sangeeth');
INSERT INTO public.users VALUES (2, 'user_1782658787017');
INSERT INTO public.users VALUES (3, 'user_1782658787016');
INSERT INTO public.users VALUES (4, 'user_1782658793623');
INSERT INTO public.users VALUES (5, 'user_1782658793622');
INSERT INTO public.users VALUES (6, 'user_1782658836622');
INSERT INTO public.users VALUES (7, 'user_1782658836621');
INSERT INTO public.users VALUES (8, 'user_1782658843000');
INSERT INTO public.users VALUES (9, 'user_1782658842999');
INSERT INTO public.users VALUES (10, 'user_1782658884855');
INSERT INTO public.users VALUES (11, 'user_1782658884854');
INSERT INTO public.users VALUES (12, 'user_1782658920019');
INSERT INTO public.users VALUES (13, 'user_1782658920018');
INSERT INTO public.users VALUES (14, 'user_1782659023589');
INSERT INTO public.users VALUES (15, 'user_1782659023588');
INSERT INTO public.users VALUES (16, 'user_1782659032632');
INSERT INTO public.users VALUES (17, 'user_1782659032631');
INSERT INTO public.users VALUES (18, 'user_1782659089230');
INSERT INTO public.users VALUES (19, 'user_1782659089229');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 63, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 19, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

