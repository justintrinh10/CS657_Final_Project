--
-- PostgreSQL database dump
--

\restrict r2ri9PonBXHSe3SfSJvBxWJWGlJs7YqF7r4H7Nzo5ZTojt472hRFycJIfrgHExe

-- Dumped from database version 18.7 (Homebrew)
-- Dumped by pg_dump version 18.7 (Homebrew)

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: dietary_restrictions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dietary_restrictions (
    dietary_id integer NOT NULL,
    name character varying(128) NOT NULL,
    description character varying(256)
);


--
-- Name: dietary_restrictions_dietary_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.dietary_restrictions ALTER COLUMN dietary_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.dietary_restrictions_dietary_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ingredient; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ingredient (
    ingredient_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description character varying(256),
    price numeric(10,2),
    calories integer
);


--
-- Name: ingredient_dietary_restrictions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ingredient_dietary_restrictions (
    ingredient_id integer NOT NULL,
    dietary_id integer NOT NULL
);


--
-- Name: ingredient_ingredient_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.ingredient ALTER COLUMN ingredient_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.ingredient_ingredient_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: pantry; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pantry (
    pantry_id integer NOT NULL,
    user_id integer
);


--
-- Name: pantry_entry; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pantry_entry (
    pantry_id integer NOT NULL,
    ingredient_id integer NOT NULL,
    quantity numeric(10,2) NOT NULL,
    units character varying(64)
);


--
-- Name: pantry_pantry_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.pantry ALTER COLUMN pantry_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.pantry_pantry_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: recipe; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.recipe (
    recipe_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description character varying(256),
    procedure_steps text,
    total_time interval,
    servings integer,
    cuisine character varying(64),
    difficulty character varying(32)
);


--
-- Name: recipe_ingredient_requirement; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.recipe_ingredient_requirement (
    recipe_id integer NOT NULL,
    ingredient_id integer NOT NULL,
    quantity numeric(10,2) NOT NULL,
    units character varying(64)
);


--
-- Name: recipe_recipe_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.recipe ALTER COLUMN recipe_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.recipe_recipe_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: user_dietary_restrictions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_dietary_restrictions (
    user_id integer NOT NULL,
    dietary_id integer NOT NULL
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    username character varying(50) NOT NULL,
    password_hash character varying(100) NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.users ALTER COLUMN user_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.users_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: wishlist; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.wishlist (
    wishlist_id integer NOT NULL,
    user_id integer,
    create_time timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: wishlist_entry; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.wishlist_entry (
    wishlist_id integer NOT NULL,
    recipe_id integer NOT NULL,
    quantity integer DEFAULT 1 NOT NULL
);


--
-- Name: wishlist_wishlist_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.wishlist ALTER COLUMN wishlist_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.wishlist_wishlist_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dietary_restrictions dietary_restrictions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dietary_restrictions
    ADD CONSTRAINT dietary_restrictions_pkey PRIMARY KEY (dietary_id);


--
-- Name: ingredient_dietary_restrictions ingredient_dietary_restrictions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ingredient_dietary_restrictions
    ADD CONSTRAINT ingredient_dietary_restrictions_pkey PRIMARY KEY (ingredient_id, dietary_id);


--
-- Name: ingredient ingredient_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ingredient
    ADD CONSTRAINT ingredient_pkey PRIMARY KEY (ingredient_id);


--
-- Name: pantry_entry pantry_entry_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pantry_entry
    ADD CONSTRAINT pantry_entry_pkey PRIMARY KEY (pantry_id, ingredient_id);


--
-- Name: pantry pantry_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pantry
    ADD CONSTRAINT pantry_pkey PRIMARY KEY (pantry_id);


--
-- Name: pantry pantry_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pantry
    ADD CONSTRAINT pantry_user_id_key UNIQUE (user_id);


--
-- Name: recipe_ingredient_requirement recipe_ingredient_requirement_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recipe_ingredient_requirement
    ADD CONSTRAINT recipe_ingredient_requirement_pkey PRIMARY KEY (recipe_id, ingredient_id);


--
-- Name: recipe recipe_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recipe
    ADD CONSTRAINT recipe_pkey PRIMARY KEY (recipe_id);


--
-- Name: user_dietary_restrictions user_dietary_restrictions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_dietary_restrictions
    ADD CONSTRAINT user_dietary_restrictions_pkey PRIMARY KEY (user_id, dietary_id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: wishlist_entry wishlist_entry_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wishlist_entry
    ADD CONSTRAINT wishlist_entry_pkey PRIMARY KEY (wishlist_id, recipe_id);


--
-- Name: wishlist wishlist_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wishlist
    ADD CONSTRAINT wishlist_pkey PRIMARY KEY (wishlist_id);


--
-- Name: ingredient_dietary_restrictions ingredient_dietary_restrictions_dietary_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ingredient_dietary_restrictions
    ADD CONSTRAINT ingredient_dietary_restrictions_dietary_id_fkey FOREIGN KEY (dietary_id) REFERENCES public.dietary_restrictions(dietary_id) ON DELETE CASCADE;


--
-- Name: ingredient_dietary_restrictions ingredient_dietary_restrictions_ingredient_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ingredient_dietary_restrictions
    ADD CONSTRAINT ingredient_dietary_restrictions_ingredient_id_fkey FOREIGN KEY (ingredient_id) REFERENCES public.ingredient(ingredient_id) ON DELETE CASCADE;


--
-- Name: pantry_entry pantry_entry_ingredient_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pantry_entry
    ADD CONSTRAINT pantry_entry_ingredient_id_fkey FOREIGN KEY (ingredient_id) REFERENCES public.ingredient(ingredient_id) ON DELETE RESTRICT;


--
-- Name: pantry_entry pantry_entry_pantry_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pantry_entry
    ADD CONSTRAINT pantry_entry_pantry_id_fkey FOREIGN KEY (pantry_id) REFERENCES public.pantry(pantry_id) ON DELETE CASCADE;


--
-- Name: pantry pantry_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pantry
    ADD CONSTRAINT pantry_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- Name: recipe_ingredient_requirement recipe_ingredient_requirement_ingredient_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recipe_ingredient_requirement
    ADD CONSTRAINT recipe_ingredient_requirement_ingredient_id_fkey FOREIGN KEY (ingredient_id) REFERENCES public.ingredient(ingredient_id) ON DELETE RESTRICT;


--
-- Name: recipe_ingredient_requirement recipe_ingredient_requirement_recipe_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recipe_ingredient_requirement
    ADD CONSTRAINT recipe_ingredient_requirement_recipe_id_fkey FOREIGN KEY (recipe_id) REFERENCES public.recipe(recipe_id) ON DELETE CASCADE;


--
-- Name: user_dietary_restrictions user_dietary_restrictions_dietary_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_dietary_restrictions
    ADD CONSTRAINT user_dietary_restrictions_dietary_id_fkey FOREIGN KEY (dietary_id) REFERENCES public.dietary_restrictions(dietary_id) ON DELETE CASCADE;


--
-- Name: user_dietary_restrictions user_dietary_restrictions_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_dietary_restrictions
    ADD CONSTRAINT user_dietary_restrictions_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- Name: wishlist_entry wishlist_entry_recipe_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wishlist_entry
    ADD CONSTRAINT wishlist_entry_recipe_id_fkey FOREIGN KEY (recipe_id) REFERENCES public.recipe(recipe_id) ON DELETE CASCADE;


--
-- Name: wishlist_entry wishlist_entry_wishlist_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wishlist_entry
    ADD CONSTRAINT wishlist_entry_wishlist_id_fkey FOREIGN KEY (wishlist_id) REFERENCES public.wishlist(wishlist_id) ON DELETE CASCADE;


--
-- Name: wishlist wishlist_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wishlist
    ADD CONSTRAINT wishlist_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict r2ri9PonBXHSe3SfSJvBxWJWGlJs7YqF7r4H7Nzo5ZTojt472hRFycJIfrgHExe

