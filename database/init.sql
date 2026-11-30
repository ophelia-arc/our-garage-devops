--
-- PostgreSQL database dump
--

\restrict 8ELbDPp9S6Ge5bGi1eY61dnhTnGHhj8D4ghYhDmOxXm4us5wjX6qrweFwDJTxyk

-- Dumped from database version 16.15 (Ubuntu 16.15-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.15 (Ubuntu 16.15-0ubuntu0.24.04.1)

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
-- Name: bookings; Type: TABLE; Schema: public; Owner: tuning_user
--

CREATE TABLE public.bookings (
    id integer NOT NULL,
    customer_name character varying(120) NOT NULL,
    phone character varying(50) NOT NULL,
    car_model character varying(120) NOT NULL,
    service_type character varying(100) NOT NULL,
    preferred_date date NOT NULL,
    notes text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.bookings OWNER TO tuning_user;

--
-- Name: bookings_id_seq; Type: SEQUENCE; Schema: public; Owner: tuning_user
--

CREATE SEQUENCE public.bookings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.bookings_id_seq OWNER TO tuning_user;

--
-- Name: bookings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: tuning_user
--

ALTER SEQUENCE public.bookings_id_seq OWNED BY public.bookings.id;


--
-- Name: orders; Type: TABLE; Schema: public; Owner: tuning_user
--

CREATE TABLE public.orders (
    id integer NOT NULL,
    product_id integer,
    product_name character varying(150),
    customer_name character varying(120) NOT NULL,
    phone character varying(50) NOT NULL,
    quantity integer DEFAULT 1 NOT NULL,
    car_model character varying(120) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.orders OWNER TO tuning_user;

--
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: tuning_user
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_seq OWNER TO tuning_user;

--
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: tuning_user
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: tuning_user
--

CREATE TABLE public.products (
    id integer NOT NULL,
    category character varying(50) NOT NULL,
    name character varying(150) NOT NULL,
    price numeric(10,2) DEFAULT 0 NOT NULL,
    image character varying(255) NOT NULL,
    stock integer DEFAULT 150 NOT NULL
);


ALTER TABLE public.products OWNER TO tuning_user;

--
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: tuning_user
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.products_id_seq OWNER TO tuning_user;

--
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: tuning_user
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- Name: tuning_services; Type: TABLE; Schema: public; Owner: tuning_user
--

CREATE TABLE public.tuning_services (
    id integer NOT NULL,
    car_model character varying(100) NOT NULL,
    stage character varying(50) NOT NULL,
    hp_gain integer NOT NULL,
    price numeric(10,2) NOT NULL
);


ALTER TABLE public.tuning_services OWNER TO tuning_user;

--
-- Name: tuning_services_id_seq; Type: SEQUENCE; Schema: public; Owner: tuning_user
--

CREATE SEQUENCE public.tuning_services_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tuning_services_id_seq OWNER TO tuning_user;

--
-- Name: tuning_services_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: tuning_user
--

ALTER SEQUENCE public.tuning_services_id_seq OWNED BY public.tuning_services.id;


--
-- Name: bookings id; Type: DEFAULT; Schema: public; Owner: tuning_user
--

ALTER TABLE ONLY public.bookings ALTER COLUMN id SET DEFAULT nextval('public.bookings_id_seq'::regclass);


--
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: tuning_user
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- Name: products id; Type: DEFAULT; Schema: public; Owner: tuning_user
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- Name: tuning_services id; Type: DEFAULT; Schema: public; Owner: tuning_user
--

ALTER TABLE ONLY public.tuning_services ALTER COLUMN id SET DEFAULT nextval('public.tuning_services_id_seq'::regclass);


--
-- Data for Name: bookings; Type: TABLE DATA; Schema: public; Owner: tuning_user
--

COPY public.bookings (id, customer_name, phone, car_model, service_type, preferred_date, notes, created_at) FROM stdin;
1	Ofelya	+994302675015	BMW 340i	Turbo Upgrade	2026-12-11	gelecem duzeldersiz	2026-11-29 14:31:50.854875
2	Nigar	+994558832425	BMW 340i	Rims & Fitment	2026-11-27	duzgun	2026-11-29 20:06:30.534508
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: tuning_user
--

COPY public.orders (id, product_id, product_name, customer_name, phone, quantity, car_model, created_at) FROM stdin;
1	1	\N	Ofelya	+994302675015	1	BMW 340i	2026-11-29 13:55:02.469992
2	1	\N	farid	88944890873	1	bmw 340i	2026-11-29 13:57:22.344101
3	27	\N	Ofelya	+994302675015	4	BMW 340i	2026-11-29 14:30:16.71052
5	13	\N	Samir	+994501001010	4	Test	2026-11-29 17:15:44.314708
6	1	G-XRace GXR55-88 0.25" Map Groove	Nigar	+994558832425	2	BMW F30	2026-11-29 18:32:16.493914
7	8	G-Series II G42-1325C Compact 73mm	Nigar	+994558832425	1	BMW F30	2026-11-29 18:32:16.493914
8	30	Scorpion Resonated 3" GPF WithBox	Nigar	+994558832425	3	BMW F30	2026-11-29 18:32:16.493914
9	18	Genuine BMW M Performance	Nigar	+994558832425	1	BMW F30	2026-11-29 18:32:16.493914
10	23	Milltek Non-Resonated 2.75" Cat	farid	88944890873	1	bmw 340i	2026-11-29 18:34:04.858962
11	28	Milltek Resonated 3" Cat-Valved	farid	88944890873	1	bmw 340i	2026-11-29 18:34:04.858962
12	1	G-XRace GXR55-88 0.25" Map Groove	Ofelya	+994302675015	1	BMW 340i	2026-11-29 19:30:46.648206
13	8	G-Series II G42-1325C Compact 73mm	Ofelya	+994302675015	1	BMW 340i	2026-11-29 19:30:46.648206
14	41	H&R coilovers	Ofelya	+994302675015	3	BMW 340i	2026-11-29 19:30:46.648206
15	34	BC Racing BR-Series Coilovers VW Golf R	Ofelya	+994302675015	1	BMW 340i	2026-11-29 19:30:46.648206
16	24	Milltek Non-Resonated 2.5" Cat	farid	88944890873	1	bmw 340i	2026-11-29 20:27:06.630961
17	3	G-Series II G25-700 54mm	Nigar	+994558832425	1	BMW F30	2026-11-30 09:43:40.5645
18	24	Milltek Non-Resonated 2.5" Cat	farid	88944890873	1	bmw 340i	2026-11-30 09:44:09.630876
19	30	Scorpion Resonated 3" GPF WithBox	Ofelya	+994302675015	1	BMW 340i	2026-11-30 09:44:12.676523
20	9	G-Series II G42-1585 79mm	Ferid	+9942861415	1	BMW 540i	2026-11-30 09:46:02.413553
21	25	Scorpion 3" Cat Back-Valved	farid	88944890873	1	bmw 340i	2026-11-30 09:46:15.725184
22	30	Scorpion Resonated 3" GPF WithBox	farid	88944890873	1	bmw 340i	2026-11-30 09:46:32.238165
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: tuning_user
--

COPY public.products (id, category, name, price, image, stock) FROM stdin;
4	turbines	G-Series II G30-825 58mm	2300.00	img/products/turbo-04.png	310
5	turbines	G-Series II G35-990 62mm	2600.00	img/products/turbo-05.png	140
7	turbines	G-Series II G42-1325C Compact 71mm	3400.00	img/products/turbo-07.png	195
10	turbines	G-XRace GXR42-72 72.9mm	3100.00	img/products/turbo-10.png	165
11	rims	Vossen LC3-02 Forged	3200.00	img/products/rims-01.png	290
12	rims	827M Alloy Wheels In Gold/Bronze	2800.00	img/products/rims-02.png	0
14	rims	Titan 7 T-S5 Forged 5 Spoke Alloy	2950.00	img/products/rims-04.png	175
15	rims	Titan 7 T-Series Forged Alloy	2900.00	img/products/rims-05.png	325
16	rims	Vossen S21-02 Alloy Wheels	3600.00	img/products/rims-06.png	150
17	rims	Genuine 826M Alloy Wheels	3100.00	img/products/rims-07.png	260
19	rims	Genuine 829M Alloy Wheels	2750.00	img/products/rims-09.png	190
20	rims	Genuine M Performance 825M	3150.00	img/products/rims-10.png	285
21	exhaust	Scorpion Non-Resonated 3" Cat Back	1450.00	img/products/exh-01.png	315
22	exhaust	Scorpion Resonated 3" GPF Back	1600.00	img/products/exh-02.png	205
26	exhaust	Scorpion 2.75" Cat Back-Valved	1950.00	img/products/exh-06.png	295
29	exhaust	Milltek Resonated 3" Cat EC-Approved	2250.00	img/products/exh-09.png	330
31	coilovers	MeisterR ZetaCRD Coilovers Mazda MX-5	1150.00	img/products/coil-01.png	270
32	coilovers	MeisterR ClubRace Coilovers Honda Civic	1350.00	img/products/coil-02.png	185
33	coilovers	MeisterR ZetaCRD Coilovers Toyota GR	1280.00	img/products/coil-03.png	300
35	coilovers	BC Racing BR-Series Coilovers Honda S2000	1250.00	img/products/coil-05.png	145
36	coilovers	BC Racing BR-Series Coilovers Porsche 911	1650.00	img/products/coil-06.png	195
27	exhaust	Scorpion 3.5" Cat Back-Valved	2300.00	img/products/exh-07.png	156
6	turbines	G-Series II G40-1000 62mm	2900.00	img/products/turbo-06.png	265
13	rims	829M Alloy Wheels In Matt Black	2650.00	img/products/rims-03.png	206
18	rims	Genuine BMW M Performance	3450.00	img/products/rims-08.png	229
23	exhaust	Milltek Non-Resonated 2.75" Cat	1550.00	img/products/exh-03.png	169
28	exhaust	Milltek Resonated 3" Cat-Valved	2400.00	img/products/exh-08.png	254
1	turbines	G-XRace GXR55-88 0.25" Map Groove	2450.00	img/products/turbo-01.png	242
8	turbines	G-Series II G42-1325C Compact 73mm	3550.00	img/products/turbo-08.png	218
34	coilovers	BC Racing BR-Series Coilovers VW Golf R	1250.00	img/products/coil-04.png	224
3	turbines	G-Series II G25-700 54mm	2100.00	img/products/turbo-03.png	179
24	exhaust	Milltek Non-Resonated 2.5" Cat	1400.00	img/products/exh-04.png	238
9	turbines	G-Series II G42-1585 79mm	3800.00	img/products/turbo-09.png	339
25	exhaust	Scorpion 3" Cat Back-Valved	2100.00	img/products/exh-05.png	134
30	exhaust	Scorpion Resonated 3" GPF WithBox	1850.00	img/products/exh-10.png	210
2	turbines	G-Series II G25-585 48mm Turbocharge	1950.00	img/products/turbo-02.png	0
37	coilovers	BC Racing BR-Series Coilovers Mercedes AMG	1550.00	img/products/coil-07.png	250
38	coilovers	Dynamic Pro Sport Coilovers Civic EP3	1050.00	img/products/coil-08.png	320
39	coilovers	Dynamic Pro Sport Coilovers Suzuki Swift	980.00	img/products/coil-09.png	280
41	coilovers	H&R coilovers	1200.00	https://www.h-r.com/wp-content/uploads/2022/11/Bild-2-3.png	12
46	coilovers	H&R coilovers v333	1300.00	https://omnium.blob.core.windows.net/scstylingproducts/29338-1/pub_images-original-29338-1_1.jpg	15
\.


--
-- Data for Name: tuning_services; Type: TABLE DATA; Schema: public; Owner: tuning_user
--

COPY public.tuning_services (id, car_model, stage, hp_gain, price) FROM stdin;
1	BMW M3 G80	Stage 1	85	650.00
2	BMW M3 G80	Stage 1	85	650.00
\.


--
-- Name: bookings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: tuning_user
--

SELECT pg_catalog.setval('public.bookings_id_seq', 2, true);


--
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: tuning_user
--

SELECT pg_catalog.setval('public.orders_id_seq', 22, true);


--
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: tuning_user
--

SELECT pg_catalog.setval('public.products_id_seq', 47, true);


--
-- Name: tuning_services_id_seq; Type: SEQUENCE SET; Schema: public; Owner: tuning_user
--

SELECT pg_catalog.setval('public.tuning_services_id_seq', 3, true);


--
-- Name: bookings bookings_pkey; Type: CONSTRAINT; Schema: public; Owner: tuning_user
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_pkey PRIMARY KEY (id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: tuning_user
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: tuning_user
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- Name: tuning_services tuning_services_pkey; Type: CONSTRAINT; Schema: public; Owner: tuning_user
--

ALTER TABLE ONLY public.tuning_services
    ADD CONSTRAINT tuning_services_pkey PRIMARY KEY (id);


--
-- Name: orders orders_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: tuning_user
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE SET NULL;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT ALL ON SCHEMA public TO tuning_user;


--
-- PostgreSQL database dump complete
--

\unrestrict 8ELbDPp9S6Ge5bGi1eY61dnhTnGHhj8D4ghYhDmOxXm4us5wjX6qrweFwDJTxyk

