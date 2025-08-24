--
-- PostgreSQL database dump
--

\restrict QLlmtnt7perNJsOkFMIxyQob4J1gjRR3zB9jU8xtVAkdcoTEs5ke5qdPkE9Jmzs

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2025-08-24 12:20:14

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
-- TOC entry 217 (class 1259 OID 32781)
-- Name: products; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.products (
    "Id" integer NOT NULL,
    "Name" text NOT NULL,
    "Description" text,
    "Barcode" text NOT NULL,
    "Price" integer NOT NULL
);


ALTER TABLE public.products OWNER TO admin;

--
-- TOC entry 218 (class 1259 OID 32798)
-- Name: products_Id_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

ALTER TABLE public.products ALTER COLUMN "Id" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."products_Id_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    MAXVALUE 1000000
    CACHE 1
);


--
-- TOC entry 4789 (class 0 OID 32781)
-- Dependencies: 217
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.products ("Id", "Name", "Description", "Barcode", "Price") FROM stdin;
6	Ноутбук Lenovo	15.6-дюймовый ноутбук с процессором Intel Core i5	5901234123457	55000
7	Смартфон Samsung	Смартфон с AMOLED дисплеем 6.1", 128GB	5901234123458	33000
8	Наушники Sony	Беспроводные наушники с шумоподавлением	5901234123459	12999
9	Мышь Logitech	Беспроводная компьютерная мышь	5901234123460	2500
10	Клавиатура Razer	Механическая игровая клавиатура	5901234123461	8999
11	Монитор Dell	27-дюймовый монитор 4K UHD	5901234123462	42999
12	Флешка Kingston	USB флеш-накопитель 64GB	5901234123463	1000
13	Внешний жесткий диск	Жесткий диск 1TB USB 3.0	5901234123464	4999
14	Веб-камера	Full HD веб-камера с микрофоном	5901234123465	3500
15	Роутер TP-Link	Wi-Fi роутер dual-band	5901234123466	2999
\.


--
-- TOC entry 4797 (class 0 OID 0)
-- Dependencies: 218
-- Name: products_Id_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public."products_Id_seq"', 17, true);


--
-- TOC entry 4643 (class 2606 OID 32787)
-- Name: products Products_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT "Products_pkey" PRIMARY KEY ("Id");


--
-- TOC entry 4796 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT ALL ON SCHEMA public TO admin;


--
-- TOC entry 2044 (class 826 OID 32797)
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE admin IN SCHEMA public GRANT SELECT ON TABLES TO admin;


-- Completed on 2025-08-24 12:20:15

--
-- PostgreSQL database dump complete
--

\unrestrict QLlmtnt7perNJsOkFMIxyQob4J1gjRR3zB9jU8xtVAkdcoTEs5ke5qdPkE9Jmzs

