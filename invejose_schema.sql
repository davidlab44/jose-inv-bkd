--
-- PostgreSQL database dump
--

-- Dumped from database version 16.8 (Debian 16.8-1.pgdg120+1)
-- Dumped by pg_dump version 16.8 (Debian 16.8-1.pgdg120+1)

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

--
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: category; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.category (
    id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: category_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.category_id_seq OWNED BY public.category.id;


--
-- Name: catum; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.catum (
    id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: catum_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.catum_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: catum_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.catum_id_seq OWNED BY public.catum.id;


--
-- Name: cc; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cc (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: cc_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cc_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cc_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cc_id_seq OWNED BY public.cc.id;


--
-- Name: our_services; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.our_services (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: our_services_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.our_services_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: our_services_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.our_services_id_seq OWNED BY public.our_services.id;


--
-- Name: pch_purchase; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pch_purchase (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: pch_purchase_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.pch_purchase_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pch_purchase_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.pch_purchase_id_seq OWNED BY public.pch_purchase.id;


--
-- Name: prodren; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.prodren (
    id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: prodren_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.prodren_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: prodren_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.prodren_id_seq OWNED BY public.prodren.id;


--
-- Name: prodrex; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.prodrex (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: prodrex_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.prodrex_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: prodrex_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.prodrex_id_seq OWNED BY public.prodrex.id;


--
-- Name: prodrexlg; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.prodrexlg (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: prodrexlg_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.prodrexlg_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: prodrexlg_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.prodrexlg_id_seq OWNED BY public.prodrexlg.id;


--
-- Name: product; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.product (
    id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL,
    ext_id integer
);


--
-- Name: product_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.product_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: product_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.product_id_seq OWNED BY public.product.id;


--
-- Name: registros_json; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.registros_json (
    id integer NOT NULL,
    creado_en timestamp with time zone DEFAULT now(),
    datos jsonb NOT NULL
);


--
-- Name: registros_json_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.registros_json_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: registros_json_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.registros_json_id_seq OWNED BY public.registros_json.id;


--
-- Name: ren; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ren (
    id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: ren_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ren_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ren_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ren_id_seq OWNED BY public.ren.id;


--
-- Name: replenishment_glp_prices; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.replenishment_glp_prices (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: replenishment_glp_prices_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.replenishment_glp_prices_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: replenishment_glp_prices_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.replenishment_glp_prices_id_seq OWNED BY public.replenishment_glp_prices.id;


--
-- Name: replenishment_gpl_prices; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.replenishment_gpl_prices (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: replenishment_gpl_prices_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.replenishment_gpl_prices_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: replenishment_gpl_prices_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.replenishment_gpl_prices_id_seq OWNED BY public.replenishment_gpl_prices.id;


--
-- Name: replenishment_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.replenishment_items (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: replenishment_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.replenishment_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: replenishment_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.replenishment_items_id_seq OWNED BY public.replenishment_items.id;


--
-- Name: replenishment_locations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.replenishment_locations (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: replenishment_locations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.replenishment_locations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: replenishment_locations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.replenishment_locations_id_seq OWNED BY public.replenishment_locations.id;


--
-- Name: replenishment_replenishment; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.replenishment_replenishment (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: replenishment_replenishment_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.replenishment_replenishment_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: replenishment_replenishment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.replenishment_replenishment_id_seq OWNED BY public.replenishment_replenishment.id;


--
-- Name: rex; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rex (
    id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL,
    state text,
    updated_at timestamp with time zone DEFAULT now()
);


--
-- Name: rex_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.rex_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: rex_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.rex_id_seq OWNED BY public.rex.id;


--
-- Name: rexlg; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rexlg (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: rexlg_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.rexlg_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: rexlg_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.rexlg_id_seq OWNED BY public.rexlg.id;


--
-- Name: ship; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ship (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: ship_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.ship_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ship_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.ship_id_seq OWNED BY public.ship.id;


--
-- Name: task; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.task (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: task_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.task_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: task_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.task_id_seq OWNED BY public.task.id;


--
-- Name: task_lgc; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.task_lgc (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: task_lgc_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.task_lgc_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: task_lgc_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.task_lgc_id_seq OWNED BY public.task_lgc.id;


--
-- Name: um; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.um (
    id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: um_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.um_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: um_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.um_id_seq OWNED BY public.um.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL,
    ext_id integer
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: withdrawn; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.withdrawn (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: withdrawn_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.withdrawn_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: withdrawn_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.withdrawn_id_seq OWNED BY public.withdrawn.id;


--
-- Name: wo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.wo (
    id integer NOT NULL,
    ext_id integer,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    data jsonb NOT NULL
);


--
-- Name: wo_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.wo_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: wo_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.wo_id_seq OWNED BY public.wo.id;


--
-- Name: category id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.category ALTER COLUMN id SET DEFAULT nextval('public.category_id_seq'::regclass);


--
-- Name: catum id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.catum ALTER COLUMN id SET DEFAULT nextval('public.catum_id_seq'::regclass);


--
-- Name: cc id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cc ALTER COLUMN id SET DEFAULT nextval('public.cc_id_seq'::regclass);


--
-- Name: our_services id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.our_services ALTER COLUMN id SET DEFAULT nextval('public.our_services_id_seq'::regclass);


--
-- Name: pch_purchase id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pch_purchase ALTER COLUMN id SET DEFAULT nextval('public.pch_purchase_id_seq'::regclass);


--
-- Name: prodren id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.prodren ALTER COLUMN id SET DEFAULT nextval('public.prodren_id_seq'::regclass);


--
-- Name: prodrex id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.prodrex ALTER COLUMN id SET DEFAULT nextval('public.prodrex_id_seq'::regclass);


--
-- Name: prodrexlg id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.prodrexlg ALTER COLUMN id SET DEFAULT nextval('public.prodrexlg_id_seq'::regclass);


--
-- Name: product id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product ALTER COLUMN id SET DEFAULT nextval('public.product_id_seq'::regclass);


--
-- Name: registros_json id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.registros_json ALTER COLUMN id SET DEFAULT nextval('public.registros_json_id_seq'::regclass);


--
-- Name: ren id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ren ALTER COLUMN id SET DEFAULT nextval('public.ren_id_seq'::regclass);


--
-- Name: replenishment_glp_prices id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.replenishment_glp_prices ALTER COLUMN id SET DEFAULT nextval('public.replenishment_glp_prices_id_seq'::regclass);


--
-- Name: replenishment_gpl_prices id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.replenishment_gpl_prices ALTER COLUMN id SET DEFAULT nextval('public.replenishment_gpl_prices_id_seq'::regclass);


--
-- Name: replenishment_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.replenishment_items ALTER COLUMN id SET DEFAULT nextval('public.replenishment_items_id_seq'::regclass);


--
-- Name: replenishment_locations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.replenishment_locations ALTER COLUMN id SET DEFAULT nextval('public.replenishment_locations_id_seq'::regclass);


--
-- Name: replenishment_replenishment id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.replenishment_replenishment ALTER COLUMN id SET DEFAULT nextval('public.replenishment_replenishment_id_seq'::regclass);


--
-- Name: rex id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rex ALTER COLUMN id SET DEFAULT nextval('public.rex_id_seq'::regclass);


--
-- Name: rexlg id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rexlg ALTER COLUMN id SET DEFAULT nextval('public.rexlg_id_seq'::regclass);


--
-- Name: ship id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ship ALTER COLUMN id SET DEFAULT nextval('public.ship_id_seq'::regclass);


--
-- Name: task id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.task ALTER COLUMN id SET DEFAULT nextval('public.task_id_seq'::regclass);


--
-- Name: task_lgc id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.task_lgc ALTER COLUMN id SET DEFAULT nextval('public.task_lgc_id_seq'::regclass);


--
-- Name: um id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.um ALTER COLUMN id SET DEFAULT nextval('public.um_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: withdrawn id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.withdrawn ALTER COLUMN id SET DEFAULT nextval('public.withdrawn_id_seq'::regclass);


--
-- Name: wo id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wo ALTER COLUMN id SET DEFAULT nextval('public.wo_id_seq'::regclass);


--
-- Name: category category_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_pkey PRIMARY KEY (id);


--
-- Name: catum catum_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.catum
    ADD CONSTRAINT catum_pkey PRIMARY KEY (id);


--
-- Name: cc cc_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cc
    ADD CONSTRAINT cc_pkey PRIMARY KEY (id);


--
-- Name: our_services our_services_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.our_services
    ADD CONSTRAINT our_services_pkey PRIMARY KEY (id);


--
-- Name: pch_purchase pch_purchase_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pch_purchase
    ADD CONSTRAINT pch_purchase_pkey PRIMARY KEY (id);


--
-- Name: prodren prodren_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.prodren
    ADD CONSTRAINT prodren_pkey PRIMARY KEY (id);


--
-- Name: prodrex prodrex_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.prodrex
    ADD CONSTRAINT prodrex_pkey PRIMARY KEY (id);


--
-- Name: prodrexlg prodrexlg_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.prodrexlg
    ADD CONSTRAINT prodrexlg_pkey PRIMARY KEY (id);


--
-- Name: product product_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_pkey PRIMARY KEY (id);


--
-- Name: registros_json registros_json_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.registros_json
    ADD CONSTRAINT registros_json_pkey PRIMARY KEY (id);


--
-- Name: ren ren_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ren
    ADD CONSTRAINT ren_pkey PRIMARY KEY (id);


--
-- Name: replenishment_glp_prices replenishment_glp_prices_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.replenishment_glp_prices
    ADD CONSTRAINT replenishment_glp_prices_pkey PRIMARY KEY (id);


--
-- Name: replenishment_gpl_prices replenishment_gpl_prices_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.replenishment_gpl_prices
    ADD CONSTRAINT replenishment_gpl_prices_pkey PRIMARY KEY (id);


--
-- Name: replenishment_items replenishment_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.replenishment_items
    ADD CONSTRAINT replenishment_items_pkey PRIMARY KEY (id);


--
-- Name: replenishment_locations replenishment_locations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.replenishment_locations
    ADD CONSTRAINT replenishment_locations_pkey PRIMARY KEY (id);


--
-- Name: replenishment_replenishment replenishment_replenishment_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.replenishment_replenishment
    ADD CONSTRAINT replenishment_replenishment_pkey PRIMARY KEY (id);


--
-- Name: rex rex_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rex
    ADD CONSTRAINT rex_pkey PRIMARY KEY (id);


--
-- Name: rexlg rexlg_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rexlg
    ADD CONSTRAINT rexlg_pkey PRIMARY KEY (id);


--
-- Name: ship ship_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ship
    ADD CONSTRAINT ship_pkey PRIMARY KEY (id);


--
-- Name: task_lgc task_lgc_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.task_lgc
    ADD CONSTRAINT task_lgc_pkey PRIMARY KEY (id);


--
-- Name: task task_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.task
    ADD CONSTRAINT task_pkey PRIMARY KEY (id);


--
-- Name: um um_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.um
    ADD CONSTRAINT um_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: withdrawn withdrawn_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.withdrawn
    ADD CONSTRAINT withdrawn_pkey PRIMARY KEY (id);


--
-- Name: wo wo_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.wo
    ADD CONSTRAINT wo_pkey PRIMARY KEY (id);


--
-- Name: cc trg_cc_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_cc_updated_at BEFORE UPDATE ON public.cc FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: our_services trg_our_services_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_our_services_updated_at BEFORE UPDATE ON public.our_services FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: pch_purchase trg_pch_purchase_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_pch_purchase_updated_at BEFORE UPDATE ON public.pch_purchase FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: prodrex trg_prodrex_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_prodrex_updated_at BEFORE UPDATE ON public.prodrex FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: prodrexlg trg_prodrexlg_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_prodrexlg_updated_at BEFORE UPDATE ON public.prodrexlg FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: replenishment_glp_prices trg_replenishment_glp_prices_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_replenishment_glp_prices_updated_at BEFORE UPDATE ON public.replenishment_glp_prices FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: replenishment_gpl_prices trg_replenishment_gpl_prices_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_replenishment_gpl_prices_updated_at BEFORE UPDATE ON public.replenishment_gpl_prices FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: replenishment_items trg_replenishment_items_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_replenishment_items_updated_at BEFORE UPDATE ON public.replenishment_items FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: replenishment_locations trg_replenishment_locations_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_replenishment_locations_updated_at BEFORE UPDATE ON public.replenishment_locations FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: replenishment_replenishment trg_replenishment_replenishment_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_replenishment_replenishment_updated_at BEFORE UPDATE ON public.replenishment_replenishment FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: rexlg trg_rexlg_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_rexlg_updated_at BEFORE UPDATE ON public.rexlg FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: ship trg_ship_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_ship_updated_at BEFORE UPDATE ON public.ship FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: task_lgc trg_task_lgc_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_task_lgc_updated_at BEFORE UPDATE ON public.task_lgc FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: task trg_task_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_task_updated_at BEFORE UPDATE ON public.task FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: withdrawn trg_withdrawn_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_withdrawn_updated_at BEFORE UPDATE ON public.withdrawn FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- Name: wo trg_wo_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_wo_updated_at BEFORE UPDATE ON public.wo FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();


--
-- PostgreSQL database dump complete
--

