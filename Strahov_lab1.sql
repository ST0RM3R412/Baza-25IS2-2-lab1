--
-- PostgreSQL database dump
--

\restrict phQ0iNPIhPle4Qv0DgYK8WeuWkNO1pYoJVYRoaOsNDOaIwQQTccqZZZKbpgSNsI

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.4

-- Started on 2026-12-07 18:47:41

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
-- TOC entry 219 (class 1259 OID 34863)
-- Name: strahovGroups16; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."strahovGroups16" (
    "Group_number" character varying(20) NOT NULL,
    "Max_students" integer NOT NULL,
    "Faculty_ID" integer NOT NULL,
    "Curator" text NOT NULL
);


ALTER TABLE public."strahovGroups16" OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 34875)
-- Name: strahovStudents16; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."strahovStudents16" (
    "Student_ID" integer NOT NULL,
    "Last_name" character varying(50) NOT NULL,
    "First_name" character varying(50) NOT NULL,
    "Middle_name" character varying(50) NOT NULL,
    "Birth_date" date NOT NULL,
    "Address" text,
    "Phone" character varying(20),
    "Group_number" character varying(20) NOT NULL
);


ALTER TABLE public."strahovStudents16" OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 34874)
-- Name: strahovStudents16_Student_ID_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."strahovStudents16_Student_ID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."strahovStudents16_Student_ID_seq" OWNER TO postgres;

--
-- TOC entry 4919 (class 0 OID 0)
-- Dependencies: 220
-- Name: strahovStudents16_Student_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."strahovStudents16_Student_ID_seq" OWNED BY public."strahovStudents16"."Student_ID";


--
-- TOC entry 4759 (class 2604 OID 34878)
-- Name: strahovStudents16 Student_ID; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."strahovStudents16" ALTER COLUMN "Student_ID" SET DEFAULT nextval('public."strahovStudents16_Student_ID_seq"'::regclass);


--
-- TOC entry 4911 (class 0 OID 34863)
-- Dependencies: 219
-- Data for Name: strahovGroups16; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."strahovGroups16" ("Group_number", "Max_students", "Faculty_ID", "Curator") FROM stdin;
ИС-21	30	1	Иванов Иван Иванович
ИС-22	28	1	Петрова Анна Сергеевна
ПР-21	25	2	Сидоров Алексей Петрович
ПР-22	30	2	Кузнецова Елена Викторовна
ВБ-21	25	3	Смирнов Дмитрий Олегович
ВБ-22	26	3	Волкова Мария Андреевна
КБ-21	22	4	Морозов Сергей Николаевич
КБ-22	24	4	Новикова Ольга Павловна
АС-21	30	1	Федоров Павел Игоревич
АС-22	28	2	Соколова Татьяна Владимировна
\.


--
-- TOC entry 4913 (class 0 OID 34875)
-- Dependencies: 221
-- Data for Name: strahovStudents16; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."strahovStudents16" ("Student_ID", "Last_name", "First_name", "Middle_name", "Birth_date", "Address", "Phone", "Group_number") FROM stdin;
6	Алексеев	Артем	Сергеевич	2005-02-14	г. Москва, ул. Мира, 12	+79001112233	ИС-21
7	Борисова	Алина	Дмитриевна	2005-06-20	г. Москва, ул. Ленина, 45	+79001112234	ИС-21
8	Васильев	Максим	Олегович	2004-11-03	г. Химки, ул. Строителей, 8	+79001112235	ИС-22
9	Григорьева	Дарья	Александровна	2005-09-12	г. Москва, пр. Вернадского, 10	+79001112236	ПР-21
10	Данилов	Кирилл	Денисович	2005-01-25	г. Мытищи, ул. Центральная, 3	+79001112237	ПР-22
11	Егорова	София	Ивановна	2004-12-30	г. Москва, ул. Садовая, 19	+79001112238	ВБ-21
12	Жуков	Никита	Павлович	2005-04-18	г. Люберцы, Октябрьский пр., 5	+79001112239	ВБ-22
13	Зайцева	Виктория	Андреевна	2005-08-07	г. Москва, ул. Тверская, 22	+79001112240	КБ-21
14	Ильин	Егор	Викторович	2004-10-15	г. Одинцово, ул. Молодежная, 11	+79001112241	АС-21
15	Карпова	Полина	Николаевна	2005-05-09	г. Москва, ул. Профсоюзная, 34	+79001112242	АС-22
\.


--
-- TOC entry 4920 (class 0 OID 0)
-- Dependencies: 220
-- Name: strahovStudents16_Student_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."strahovStudents16_Student_ID_seq"', 15, true);


--
-- TOC entry 4761 (class 2606 OID 34873)
-- Name: strahovGroups16 strahovGroups16_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."strahovGroups16"
    ADD CONSTRAINT "strahovGroups16_pkey" PRIMARY KEY ("Group_number");


--
-- TOC entry 4763 (class 2606 OID 34888)
-- Name: strahovStudents16 strahovStudents16_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."strahovStudents16"
    ADD CONSTRAINT "strahovStudents16_pkey" PRIMARY KEY ("Student_ID");


-- Completed on 2026-12-07 18:47:42

--
-- PostgreSQL database dump complete
--

\unrestrict phQ0iNPIhPle4Qv0DgYK8WeuWkNO1pYoJVYRoaOsNDOaIwQQTccqZZZKbpgSNsI

