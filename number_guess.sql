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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer DEFAULT 0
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
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1770413120636', 0, 0);
INSERT INTO public.users VALUES (2, 'user_1770413120635', 0, 0);
INSERT INTO public.users VALUES (3, 'user_1770413226605', 0, 0);
INSERT INTO public.users VALUES (4, 'user_1770413226604', 0, 0);
INSERT INTO public.users VALUES (5, 'user_1770413708039', 0, 0);
INSERT INTO public.users VALUES (6, 'user_1770413708038', 0, 0);
INSERT INTO public.users VALUES (8, 'user_1770414140233', 2, 321);
INSERT INTO public.users VALUES (18, 'user_1770415628256', 2, 306);
INSERT INTO public.users VALUES (7, 'user_1770414140234', 5, 471);
INSERT INTO public.users VALUES (17, 'user_1770415628257', 5, 51);
INSERT INTO public.users VALUES (10, 'user_1770414173018', 2, 310);
INSERT INTO public.users VALUES (9, 'user_1770414173019', 5, 86);
INSERT INTO public.users VALUES (20, 'user_1770415823388', 2, 90);
INSERT INTO public.users VALUES (12, 'user_1770414507811', 2, 111);
INSERT INTO public.users VALUES (19, 'user_1770415823389', 5, 13);
INSERT INTO public.users VALUES (11, 'user_1770414507812', 5, 91);
INSERT INTO public.users VALUES (14, 'user_1770414796500', 2, 396);
INSERT INTO public.users VALUES (22, 'user_1770417346622', 2, 809);
INSERT INTO public.users VALUES (13, 'user_1770414796501', 5, 19);
INSERT INTO public.users VALUES (21, 'user_1770417346623', 5, 45);
INSERT INTO public.users VALUES (16, 'user_1770415199108', 2, 644);
INSERT INTO public.users VALUES (15, 'user_1770415199109', 5, 57);
INSERT INTO public.users VALUES (24, 'user_1770418489094', 2, 72);
INSERT INTO public.users VALUES (23, 'user_1770418489095', 5, 564);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 24, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

