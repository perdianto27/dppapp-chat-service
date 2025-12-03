--
-- PostgreSQL database dump
--

\restrict 4MSV9l6aD7gSyb8VgwpMBcigBXsHLh2LJqELhBwP5crVSdZeut0EwG3PYEd7PWL

-- Dumped from database version 15.14 (Debian 15.14-1.pgdg13+1)
-- Dumped by pg_dump version 15.14 (Debian 15.14-1.pgdg13+1)

-- Started on 2025-11-12 14:32:50 UTC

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
-- TOC entry 214 (class 1259 OID 16466)
-- Name: SequelizeMeta; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."SequelizeMeta" (
    name character varying(255) NOT NULL
);


ALTER TABLE public."SequelizeMeta" OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 16483)
-- Name: chat_messages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.chat_messages (
    id integer NOT NULL,
    username character varying(100),
    message text,
    channel_type character varying(20) DEFAULT 'broadcast'::character varying NOT NULL,
    channel_name character varying(100),
    sent_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.chat_messages OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 16482)
-- Name: chat_messages_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.chat_messages_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.chat_messages_id_seq OWNER TO postgres;

--
-- TOC entry 3436 (class 0 OID 0)
-- Dependencies: 217
-- Name: chat_messages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.chat_messages_id_seq OWNED BY public.chat_messages.id;


--
-- TOC entry 216 (class 1259 OID 16472)
-- Name: weather_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.weather_data (
    id integer NOT NULL,
    city character varying(100) NOT NULL,
    temperature double precision,
    weather_desc text,
    collected_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.weather_data OWNER TO postgres;

--
-- TOC entry 215 (class 1259 OID 16471)
-- Name: weather_data_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.weather_data_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.weather_data_id_seq OWNER TO postgres;

--
-- TOC entry 3437 (class 0 OID 0)
-- Dependencies: 215
-- Name: weather_data_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.weather_data_id_seq OWNED BY public.weather_data.id;


--
-- TOC entry 3274 (class 2604 OID 16486)
-- Name: chat_messages id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_messages ALTER COLUMN id SET DEFAULT nextval('public.chat_messages_id_seq'::regclass);


--
-- TOC entry 3272 (class 2604 OID 16475)
-- Name: weather_data id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.weather_data ALTER COLUMN id SET DEFAULT nextval('public.weather_data_id_seq'::regclass);


--
-- TOC entry 3426 (class 0 OID 16466)
-- Dependencies: 214
-- Data for Name: SequelizeMeta; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."SequelizeMeta" (name) FROM stdin;
20251112130500-create-weather-data.js
20251112133500-create-chat-messages.js
\.


--
-- TOC entry 3430 (class 0 OID 16483)
-- Dependencies: 218
-- Data for Name: chat_messages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.chat_messages (id, username, message, channel_type, channel_name, sent_at) FROM stdin;
1	dara	test 1	private	perdi	2025-11-12 13:35:21.619+00
2	dara	pengumuman ada maintenance	broadcast	\N	2025-11-12 13:36:36.21+00
3	perdi	jangan lupa bayar	group	Kosan	2025-11-12 13:37:13.899+00
4	perdi	jangan bayar listrik	group	Kosan	2025-11-12 13:37:50.702+00
\.


--
-- TOC entry 3428 (class 0 OID 16472)
-- Dependencies: 216
-- Data for Name: weather_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.weather_data (id, city, temperature, weather_desc, collected_at) FROM stdin;
1	Jakarta	25.3	The temperature in Jakarta at 2025-11-12T00:00 was 25.3°C.	2025-11-12 13:45:01.063812+00
2	Jakarta	26.3	The temperature in Jakarta at 2025-11-12T01:00 was 26.3°C.	2025-11-12 13:45:01.063812+00
3	Jakarta	26.9	The temperature in Jakarta at 2025-11-12T02:00 was 26.9°C.	2025-11-12 13:45:01.063812+00
4	Jakarta	27.7	The temperature in Jakarta at 2025-11-12T03:00 was 27.7°C.	2025-11-12 13:45:01.063812+00
5	Jakarta	28.4	The temperature in Jakarta at 2025-11-12T04:00 was 28.4°C.	2025-11-12 13:45:01.063812+00
6	Jakarta	29.1	The temperature in Jakarta at 2025-11-12T05:00 was 29.1°C.	2025-11-12 13:45:01.063812+00
7	Jakarta	31.7	The temperature in Jakarta at 2025-11-12T06:00 was 31.7°C.	2025-11-12 13:45:01.063812+00
8	Jakarta	30.2	The temperature in Jakarta at 2025-11-12T07:00 was 30.2°C.	2025-11-12 13:45:01.063812+00
9	Jakarta	29.2	The temperature in Jakarta at 2025-11-12T08:00 was 29.2°C.	2025-11-12 13:45:01.063812+00
10	Jakarta	28.4	The temperature in Jakarta at 2025-11-12T09:00 was 28.4°C.	2025-11-12 13:45:01.063812+00
11	Jakarta	27.3	The temperature in Jakarta at 2025-11-12T10:00 was 27.3°C.	2025-11-12 13:45:01.063812+00
12	Jakarta	26.4	The temperature in Jakarta at 2025-11-12T11:00 was 26.4°C.	2025-11-12 13:45:01.063812+00
13	Jakarta	25.9	The temperature in Jakarta at 2025-11-12T12:00 was 25.9°C.	2025-11-12 13:45:01.063812+00
14	Jakarta	25.6	The temperature in Jakarta at 2025-11-12T13:00 was 25.6°C.	2025-11-12 13:45:01.063812+00
15	Jakarta	25.4	The temperature in Jakarta at 2025-11-12T14:00 was 25.4°C.	2025-11-12 13:45:01.063812+00
16	Jakarta	25.2	The temperature in Jakarta at 2025-11-12T15:00 was 25.2°C.	2025-11-12 13:45:01.063812+00
17	Jakarta	25	The temperature in Jakarta at 2025-11-12T16:00 was 25°C.	2025-11-12 13:45:01.063812+00
18	Jakarta	24.9	The temperature in Jakarta at 2025-11-12T17:00 was 24.9°C.	2025-11-12 13:45:01.063812+00
19	Jakarta	24.9	The temperature in Jakarta at 2025-11-12T18:00 was 24.9°C.	2025-11-12 13:45:01.063812+00
20	Jakarta	24.8	The temperature in Jakarta at 2025-11-12T19:00 was 24.8°C.	2025-11-12 13:45:01.063812+00
21	Jakarta	24.7	The temperature in Jakarta at 2025-11-12T20:00 was 24.7°C.	2025-11-12 13:45:01.063812+00
22	Jakarta	24.6	The temperature in Jakarta at 2025-11-12T21:00 was 24.6°C.	2025-11-12 13:45:01.063812+00
23	Jakarta	24.5	The temperature in Jakarta at 2025-11-12T22:00 was 24.5°C.	2025-11-12 13:45:01.063812+00
24	Jakarta	24.4	The temperature in Jakarta at 2025-11-12T23:00 was 24.4°C.	2025-11-12 13:45:01.063812+00
25	Jakarta	25.5	The temperature in Jakarta at 2025-11-13T00:00 was 25.5°C.	2025-11-12 13:45:01.063812+00
26	Jakarta	27.2	The temperature in Jakarta at 2025-11-13T01:00 was 27.2°C.	2025-11-12 13:45:01.063812+00
27	Jakarta	29	The temperature in Jakarta at 2025-11-13T02:00 was 29°C.	2025-11-12 13:45:01.063812+00
28	Jakarta	30.2	The temperature in Jakarta at 2025-11-13T03:00 was 30.2°C.	2025-11-12 13:45:01.063812+00
29	Jakarta	30.6	The temperature in Jakarta at 2025-11-13T04:00 was 30.6°C.	2025-11-12 13:45:01.063812+00
30	Jakarta	31.1	The temperature in Jakarta at 2025-11-13T05:00 was 31.1°C.	2025-11-12 13:45:01.063812+00
31	Jakarta	31.6	The temperature in Jakarta at 2025-11-13T06:00 was 31.6°C.	2025-11-12 13:45:01.063812+00
32	Jakarta	31.5	The temperature in Jakarta at 2025-11-13T07:00 was 31.5°C.	2025-11-12 13:45:01.063812+00
33	Jakarta	31	The temperature in Jakarta at 2025-11-13T08:00 was 31°C.	2025-11-12 13:45:01.063812+00
34	Jakarta	30.4	The temperature in Jakarta at 2025-11-13T09:00 was 30.4°C.	2025-11-12 13:45:01.063812+00
35	Jakarta	29.6	The temperature in Jakarta at 2025-11-13T10:00 was 29.6°C.	2025-11-12 13:45:01.063812+00
36	Jakarta	28.5	The temperature in Jakarta at 2025-11-13T11:00 was 28.5°C.	2025-11-12 13:45:01.063812+00
37	Jakarta	27.4	The temperature in Jakarta at 2025-11-13T12:00 was 27.4°C.	2025-11-12 13:45:01.063812+00
38	Jakarta	26.7	The temperature in Jakarta at 2025-11-13T13:00 was 26.7°C.	2025-11-12 13:45:01.063812+00
39	Jakarta	26.2	The temperature in Jakarta at 2025-11-13T14:00 was 26.2°C.	2025-11-12 13:45:01.063812+00
40	Jakarta	25.8	The temperature in Jakarta at 2025-11-13T15:00 was 25.8°C.	2025-11-12 13:45:01.063812+00
41	Jakarta	25.5	The temperature in Jakarta at 2025-11-13T16:00 was 25.5°C.	2025-11-12 13:45:01.063812+00
42	Jakarta	25.2	The temperature in Jakarta at 2025-11-13T17:00 was 25.2°C.	2025-11-12 13:45:01.063812+00
43	Jakarta	25	The temperature in Jakarta at 2025-11-13T18:00 was 25°C.	2025-11-12 13:45:01.063812+00
44	Jakarta	24.9	The temperature in Jakarta at 2025-11-13T19:00 was 24.9°C.	2025-11-12 13:45:01.063812+00
45	Jakarta	24.8	The temperature in Jakarta at 2025-11-13T20:00 was 24.8°C.	2025-11-12 13:45:01.063812+00
46	Jakarta	24.7	The temperature in Jakarta at 2025-11-13T21:00 was 24.7°C.	2025-11-12 13:45:01.063812+00
47	Jakarta	24.8	The temperature in Jakarta at 2025-11-13T22:00 was 24.8°C.	2025-11-12 13:45:01.063812+00
48	Jakarta	24.9	The temperature in Jakarta at 2025-11-13T23:00 was 24.9°C.	2025-11-12 13:45:01.063812+00
49	Jakarta	26.1	The temperature in Jakarta at 2025-11-14T00:00 was 26.1°C.	2025-11-12 13:45:01.063812+00
50	Jakarta	28.2	The temperature in Jakarta at 2025-11-14T01:00 was 28.2°C.	2025-11-12 13:45:01.063812+00
51	Jakarta	29.8	The temperature in Jakarta at 2025-11-14T02:00 was 29.8°C.	2025-11-12 13:45:01.063812+00
52	Jakarta	30.9	The temperature in Jakarta at 2025-11-14T03:00 was 30.9°C.	2025-11-12 13:45:01.063812+00
53	Jakarta	31.7	The temperature in Jakarta at 2025-11-14T04:00 was 31.7°C.	2025-11-12 13:45:01.063812+00
54	Jakarta	32.5	The temperature in Jakarta at 2025-11-14T05:00 was 32.5°C.	2025-11-12 13:45:01.063812+00
55	Jakarta	32.3	The temperature in Jakarta at 2025-11-14T06:00 was 32.3°C.	2025-11-12 13:45:01.063812+00
56	Jakarta	31.5	The temperature in Jakarta at 2025-11-14T07:00 was 31.5°C.	2025-11-12 13:45:01.063812+00
57	Jakarta	31	The temperature in Jakarta at 2025-11-14T08:00 was 31°C.	2025-11-12 13:45:01.063812+00
58	Jakarta	30.3	The temperature in Jakarta at 2025-11-14T09:00 was 30.3°C.	2025-11-12 13:45:01.063812+00
59	Jakarta	29.6	The temperature in Jakarta at 2025-11-14T10:00 was 29.6°C.	2025-11-12 13:45:01.063812+00
60	Jakarta	28.4	The temperature in Jakarta at 2025-11-14T11:00 was 28.4°C.	2025-11-12 13:45:01.063812+00
61	Jakarta	27.4	The temperature in Jakarta at 2025-11-14T12:00 was 27.4°C.	2025-11-12 13:45:01.063812+00
62	Jakarta	26.9	The temperature in Jakarta at 2025-11-14T13:00 was 26.9°C.	2025-11-12 13:45:01.063812+00
63	Jakarta	26.5	The temperature in Jakarta at 2025-11-14T14:00 was 26.5°C.	2025-11-12 13:45:01.063812+00
64	Jakarta	26.3	The temperature in Jakarta at 2025-11-14T15:00 was 26.3°C.	2025-11-12 13:45:01.063812+00
65	Jakarta	26.1	The temperature in Jakarta at 2025-11-14T16:00 was 26.1°C.	2025-11-12 13:45:01.063812+00
66	Jakarta	25.9	The temperature in Jakarta at 2025-11-14T17:00 was 25.9°C.	2025-11-12 13:45:01.063812+00
67	Jakarta	25.7	The temperature in Jakarta at 2025-11-14T18:00 was 25.7°C.	2025-11-12 13:45:01.063812+00
68	Jakarta	25.5	The temperature in Jakarta at 2025-11-14T19:00 was 25.5°C.	2025-11-12 13:45:01.063812+00
69	Jakarta	25.4	The temperature in Jakarta at 2025-11-14T20:00 was 25.4°C.	2025-11-12 13:45:01.063812+00
70	Jakarta	25.2	The temperature in Jakarta at 2025-11-14T21:00 was 25.2°C.	2025-11-12 13:45:01.063812+00
71	Jakarta	25	The temperature in Jakarta at 2025-11-14T22:00 was 25°C.	2025-11-12 13:45:01.063812+00
72	Jakarta	25	The temperature in Jakarta at 2025-11-14T23:00 was 25°C.	2025-11-12 13:45:01.063812+00
73	Jakarta	26.1	The temperature in Jakarta at 2025-11-15T00:00 was 26.1°C.	2025-11-12 13:45:01.063812+00
74	Jakarta	27.8	The temperature in Jakarta at 2025-11-15T01:00 was 27.8°C.	2025-11-12 13:45:01.063812+00
75	Jakarta	29.7	The temperature in Jakarta at 2025-11-15T02:00 was 29.7°C.	2025-11-12 13:45:01.063812+00
76	Jakarta	30.7	The temperature in Jakarta at 2025-11-15T03:00 was 30.7°C.	2025-11-12 13:45:01.063812+00
77	Jakarta	31.5	The temperature in Jakarta at 2025-11-15T04:00 was 31.5°C.	2025-11-12 13:45:01.063812+00
78	Jakarta	32.1	The temperature in Jakarta at 2025-11-15T05:00 was 32.1°C.	2025-11-12 13:45:01.063812+00
79	Jakarta	32	The temperature in Jakarta at 2025-11-15T06:00 was 32°C.	2025-11-12 13:45:01.063812+00
80	Jakarta	31.9	The temperature in Jakarta at 2025-11-15T07:00 was 31.9°C.	2025-11-12 13:45:01.063812+00
81	Jakarta	30.9	The temperature in Jakarta at 2025-11-15T08:00 was 30.9°C.	2025-11-12 13:45:01.063812+00
82	Jakarta	30.4	The temperature in Jakarta at 2025-11-15T09:00 was 30.4°C.	2025-11-12 13:45:01.063812+00
83	Jakarta	29.4	The temperature in Jakarta at 2025-11-15T10:00 was 29.4°C.	2025-11-12 13:45:01.063812+00
84	Jakarta	28.3	The temperature in Jakarta at 2025-11-15T11:00 was 28.3°C.	2025-11-12 13:45:01.063812+00
85	Jakarta	27.5	The temperature in Jakarta at 2025-11-15T12:00 was 27.5°C.	2025-11-12 13:45:01.063812+00
86	Jakarta	26.9	The temperature in Jakarta at 2025-11-15T13:00 was 26.9°C.	2025-11-12 13:45:01.063812+00
87	Jakarta	26.5	The temperature in Jakarta at 2025-11-15T14:00 was 26.5°C.	2025-11-12 13:45:01.063812+00
88	Jakarta	26.1	The temperature in Jakarta at 2025-11-15T15:00 was 26.1°C.	2025-11-12 13:45:01.063812+00
89	Jakarta	25.8	The temperature in Jakarta at 2025-11-15T16:00 was 25.8°C.	2025-11-12 13:45:01.063812+00
90	Jakarta	25.4	The temperature in Jakarta at 2025-11-15T17:00 was 25.4°C.	2025-11-12 13:45:01.063812+00
91	Jakarta	25.2	The temperature in Jakarta at 2025-11-15T18:00 was 25.2°C.	2025-11-12 13:45:01.063812+00
92	Jakarta	24.9	The temperature in Jakarta at 2025-11-15T19:00 was 24.9°C.	2025-11-12 13:45:01.063812+00
93	Jakarta	24.7	The temperature in Jakarta at 2025-11-15T20:00 was 24.7°C.	2025-11-12 13:45:01.063812+00
94	Jakarta	24.7	The temperature in Jakarta at 2025-11-15T21:00 was 24.7°C.	2025-11-12 13:45:01.063812+00
95	Jakarta	24.8	The temperature in Jakarta at 2025-11-15T22:00 was 24.8°C.	2025-11-12 13:45:01.063812+00
96	Jakarta	25.2	The temperature in Jakarta at 2025-11-15T23:00 was 25.2°C.	2025-11-12 13:45:01.063812+00
97	Jakarta	26	The temperature in Jakarta at 2025-11-16T00:00 was 26°C.	2025-11-12 13:45:01.063812+00
98	Jakarta	27.5	The temperature in Jakarta at 2025-11-16T01:00 was 27.5°C.	2025-11-12 13:45:01.063812+00
99	Jakarta	29.4	The temperature in Jakarta at 2025-11-16T02:00 was 29.4°C.	2025-11-12 13:45:01.063812+00
100	Jakarta	31	The temperature in Jakarta at 2025-11-16T03:00 was 31°C.	2025-11-12 13:45:01.063812+00
101	Jakarta	31.8	The temperature in Jakarta at 2025-11-16T04:00 was 31.8°C.	2025-11-12 13:45:01.063812+00
102	Jakarta	32.1	The temperature in Jakarta at 2025-11-16T05:00 was 32.1°C.	2025-11-12 13:45:01.063812+00
103	Jakarta	32.3	The temperature in Jakarta at 2025-11-16T06:00 was 32.3°C.	2025-11-12 13:45:01.063812+00
104	Jakarta	32.2	The temperature in Jakarta at 2025-11-16T07:00 was 32.2°C.	2025-11-12 13:45:01.063812+00
105	Jakarta	31.9	The temperature in Jakarta at 2025-11-16T08:00 was 31.9°C.	2025-11-12 13:45:01.063812+00
106	Jakarta	31.4	The temperature in Jakarta at 2025-11-16T09:00 was 31.4°C.	2025-11-12 13:45:01.063812+00
107	Jakarta	30.6	The temperature in Jakarta at 2025-11-16T10:00 was 30.6°C.	2025-11-12 13:45:01.063812+00
108	Jakarta	29.5	The temperature in Jakarta at 2025-11-16T11:00 was 29.5°C.	2025-11-12 13:45:01.063812+00
109	Jakarta	28.5	The temperature in Jakarta at 2025-11-16T12:00 was 28.5°C.	2025-11-12 13:45:01.063812+00
110	Jakarta	27.9	The temperature in Jakarta at 2025-11-16T13:00 was 27.9°C.	2025-11-12 13:45:01.063812+00
111	Jakarta	27.4	The temperature in Jakarta at 2025-11-16T14:00 was 27.4°C.	2025-11-12 13:45:01.063812+00
112	Jakarta	26.9	The temperature in Jakarta at 2025-11-16T15:00 was 26.9°C.	2025-11-12 13:45:01.063812+00
113	Jakarta	26.5	The temperature in Jakarta at 2025-11-16T16:00 was 26.5°C.	2025-11-12 13:45:01.063812+00
114	Jakarta	26.2	The temperature in Jakarta at 2025-11-16T17:00 was 26.2°C.	2025-11-12 13:45:01.063812+00
115	Jakarta	25.9	The temperature in Jakarta at 2025-11-16T18:00 was 25.9°C.	2025-11-12 13:45:01.063812+00
116	Jakarta	25.6	The temperature in Jakarta at 2025-11-16T19:00 was 25.6°C.	2025-11-12 13:45:01.063812+00
117	Jakarta	25.4	The temperature in Jakarta at 2025-11-16T20:00 was 25.4°C.	2025-11-12 13:45:01.063812+00
118	Jakarta	25.4	The temperature in Jakarta at 2025-11-16T21:00 was 25.4°C.	2025-11-12 13:45:01.063812+00
119	Jakarta	25.6	The temperature in Jakarta at 2025-11-16T22:00 was 25.6°C.	2025-11-12 13:45:01.063812+00
120	Jakarta	26	The temperature in Jakarta at 2025-11-16T23:00 was 26°C.	2025-11-12 13:45:01.063812+00
121	Jakarta	26.6	The temperature in Jakarta at 2025-11-17T00:00 was 26.6°C.	2025-11-12 13:45:01.063812+00
122	Jakarta	27.6	The temperature in Jakarta at 2025-11-17T01:00 was 27.6°C.	2025-11-12 13:45:01.063812+00
123	Jakarta	28.9	The temperature in Jakarta at 2025-11-17T02:00 was 28.9°C.	2025-11-12 13:45:01.063812+00
124	Jakarta	30.1	The temperature in Jakarta at 2025-11-17T03:00 was 30.1°C.	2025-11-12 13:45:01.063812+00
125	Jakarta	31.3	The temperature in Jakarta at 2025-11-17T04:00 was 31.3°C.	2025-11-12 13:45:01.063812+00
126	Jakarta	32.4	The temperature in Jakarta at 2025-11-17T05:00 was 32.4°C.	2025-11-12 13:45:01.063812+00
127	Jakarta	33.2	The temperature in Jakarta at 2025-11-17T06:00 was 33.2°C.	2025-11-12 13:45:01.063812+00
128	Jakarta	31.4	The temperature in Jakarta at 2025-11-17T07:00 was 31.4°C.	2025-11-12 13:45:01.063812+00
129	Jakarta	31.2	The temperature in Jakarta at 2025-11-17T08:00 was 31.2°C.	2025-11-12 13:45:01.063812+00
130	Jakarta	30.6	The temperature in Jakarta at 2025-11-17T09:00 was 30.6°C.	2025-11-12 13:45:01.063812+00
131	Jakarta	29.4	The temperature in Jakarta at 2025-11-17T10:00 was 29.4°C.	2025-11-12 13:45:01.063812+00
132	Jakarta	28	The temperature in Jakarta at 2025-11-17T11:00 was 28°C.	2025-11-12 13:45:01.063812+00
133	Jakarta	26.8	The temperature in Jakarta at 2025-11-17T12:00 was 26.8°C.	2025-11-12 13:45:01.063812+00
134	Jakarta	26.2	The temperature in Jakarta at 2025-11-17T13:00 was 26.2°C.	2025-11-12 13:45:01.063812+00
135	Jakarta	25.9	The temperature in Jakarta at 2025-11-17T14:00 was 25.9°C.	2025-11-12 13:45:01.063812+00
136	Jakarta	25.7	The temperature in Jakarta at 2025-11-17T15:00 was 25.7°C.	2025-11-12 13:45:01.063812+00
137	Jakarta	25.5	The temperature in Jakarta at 2025-11-17T16:00 was 25.5°C.	2025-11-12 13:45:01.063812+00
138	Jakarta	25.4	The temperature in Jakarta at 2025-11-17T17:00 was 25.4°C.	2025-11-12 13:45:01.063812+00
139	Jakarta	25.3	The temperature in Jakarta at 2025-11-17T18:00 was 25.3°C.	2025-11-12 13:45:01.063812+00
140	Jakarta	25.1	The temperature in Jakarta at 2025-11-17T19:00 was 25.1°C.	2025-11-12 13:45:01.063812+00
141	Jakarta	24.9	The temperature in Jakarta at 2025-11-17T20:00 was 24.9°C.	2025-11-12 13:45:01.063812+00
142	Jakarta	24.8	The temperature in Jakarta at 2025-11-17T21:00 was 24.8°C.	2025-11-12 13:45:01.063812+00
143	Jakarta	24.9	The temperature in Jakarta at 2025-11-17T22:00 was 24.9°C.	2025-11-12 13:45:01.063812+00
144	Jakarta	25.1	The temperature in Jakarta at 2025-11-17T23:00 was 25.1°C.	2025-11-12 13:45:01.063812+00
145	Jakarta	25.9	The temperature in Jakarta at 2025-11-18T00:00 was 25.9°C.	2025-11-12 13:45:01.063812+00
146	Jakarta	27.5	The temperature in Jakarta at 2025-11-18T01:00 was 27.5°C.	2025-11-12 13:45:01.063812+00
147	Jakarta	29.6	The temperature in Jakarta at 2025-11-18T02:00 was 29.6°C.	2025-11-12 13:45:01.063812+00
148	Jakarta	31.4	The temperature in Jakarta at 2025-11-18T03:00 was 31.4°C.	2025-11-12 13:45:01.063812+00
149	Jakarta	32.4	The temperature in Jakarta at 2025-11-18T04:00 was 32.4°C.	2025-11-12 13:45:01.063812+00
150	Jakarta	33.1	The temperature in Jakarta at 2025-11-18T05:00 was 33.1°C.	2025-11-12 13:45:01.063812+00
151	Jakarta	33.4	The temperature in Jakarta at 2025-11-18T06:00 was 33.4°C.	2025-11-12 13:45:01.063812+00
152	Jakarta	33.3	The temperature in Jakarta at 2025-11-18T07:00 was 33.3°C.	2025-11-12 13:45:01.063812+00
153	Jakarta	32.8	The temperature in Jakarta at 2025-11-18T08:00 was 32.8°C.	2025-11-12 13:45:01.063812+00
154	Jakarta	32	The temperature in Jakarta at 2025-11-18T09:00 was 32°C.	2025-11-12 13:45:01.063812+00
155	Jakarta	31	The temperature in Jakarta at 2025-11-18T10:00 was 31°C.	2025-11-12 13:45:01.063812+00
156	Jakarta	29.7	The temperature in Jakarta at 2025-11-18T11:00 was 29.7°C.	2025-11-12 13:45:01.063812+00
157	Jakarta	28.5	The temperature in Jakarta at 2025-11-18T12:00 was 28.5°C.	2025-11-12 13:45:01.063812+00
158	Jakarta	27.7	The temperature in Jakarta at 2025-11-18T13:00 was 27.7°C.	2025-11-12 13:45:01.063812+00
159	Jakarta	27	The temperature in Jakarta at 2025-11-18T14:00 was 27°C.	2025-11-12 13:45:01.063812+00
160	Jakarta	26.5	The temperature in Jakarta at 2025-11-18T15:00 was 26.5°C.	2025-11-12 13:45:01.063812+00
161	Jakarta	26	The temperature in Jakarta at 2025-11-18T16:00 was 26°C.	2025-11-12 13:45:01.063812+00
162	Jakarta	25.7	The temperature in Jakarta at 2025-11-18T17:00 was 25.7°C.	2025-11-12 13:45:01.063812+00
163	Jakarta	25.4	The temperature in Jakarta at 2025-11-18T18:00 was 25.4°C.	2025-11-12 13:45:01.063812+00
164	Jakarta	25	The temperature in Jakarta at 2025-11-18T19:00 was 25°C.	2025-11-12 13:45:01.063812+00
165	Jakarta	24.7	The temperature in Jakarta at 2025-11-18T20:00 was 24.7°C.	2025-11-12 13:45:01.063812+00
166	Jakarta	24.6	The temperature in Jakarta at 2025-11-18T21:00 was 24.6°C.	2025-11-12 13:45:01.063812+00
167	Jakarta	24.9	The temperature in Jakarta at 2025-11-18T22:00 was 24.9°C.	2025-11-12 13:45:01.063812+00
168	Jakarta	25.4	The temperature in Jakarta at 2025-11-18T23:00 was 25.4°C.	2025-11-12 13:45:01.063812+00
169	Jakarta	25.3	The temperature in Jakarta at 2025-11-12T00:00 was 25.3°C.	2025-11-12 14:15:01.121828+00
170	Jakarta	26.3	The temperature in Jakarta at 2025-11-12T01:00 was 26.3°C.	2025-11-12 14:15:01.121828+00
171	Jakarta	26.9	The temperature in Jakarta at 2025-11-12T02:00 was 26.9°C.	2025-11-12 14:15:01.121828+00
172	Jakarta	27.7	The temperature in Jakarta at 2025-11-12T03:00 was 27.7°C.	2025-11-12 14:15:01.121828+00
173	Jakarta	28.4	The temperature in Jakarta at 2025-11-12T04:00 was 28.4°C.	2025-11-12 14:15:01.121828+00
174	Jakarta	29.1	The temperature in Jakarta at 2025-11-12T05:00 was 29.1°C.	2025-11-12 14:15:01.121828+00
175	Jakarta	31.7	The temperature in Jakarta at 2025-11-12T06:00 was 31.7°C.	2025-11-12 14:15:01.121828+00
176	Jakarta	30.2	The temperature in Jakarta at 2025-11-12T07:00 was 30.2°C.	2025-11-12 14:15:01.121828+00
177	Jakarta	29.2	The temperature in Jakarta at 2025-11-12T08:00 was 29.2°C.	2025-11-12 14:15:01.121828+00
178	Jakarta	28.4	The temperature in Jakarta at 2025-11-12T09:00 was 28.4°C.	2025-11-12 14:15:01.121828+00
179	Jakarta	27.3	The temperature in Jakarta at 2025-11-12T10:00 was 27.3°C.	2025-11-12 14:15:01.121828+00
180	Jakarta	26.4	The temperature in Jakarta at 2025-11-12T11:00 was 26.4°C.	2025-11-12 14:15:01.121828+00
181	Jakarta	25.9	The temperature in Jakarta at 2025-11-12T12:00 was 25.9°C.	2025-11-12 14:15:01.121828+00
182	Jakarta	25.6	The temperature in Jakarta at 2025-11-12T13:00 was 25.6°C.	2025-11-12 14:15:01.121828+00
183	Jakarta	25.4	The temperature in Jakarta at 2025-11-12T14:00 was 25.4°C.	2025-11-12 14:15:01.121828+00
184	Jakarta	25.2	The temperature in Jakarta at 2025-11-12T15:00 was 25.2°C.	2025-11-12 14:15:01.121828+00
185	Jakarta	25	The temperature in Jakarta at 2025-11-12T16:00 was 25°C.	2025-11-12 14:15:01.121828+00
186	Jakarta	24.9	The temperature in Jakarta at 2025-11-12T17:00 was 24.9°C.	2025-11-12 14:15:01.121828+00
187	Jakarta	24.9	The temperature in Jakarta at 2025-11-12T18:00 was 24.9°C.	2025-11-12 14:15:01.121828+00
188	Jakarta	24.8	The temperature in Jakarta at 2025-11-12T19:00 was 24.8°C.	2025-11-12 14:15:01.121828+00
189	Jakarta	24.7	The temperature in Jakarta at 2025-11-12T20:00 was 24.7°C.	2025-11-12 14:15:01.121828+00
190	Jakarta	24.6	The temperature in Jakarta at 2025-11-12T21:00 was 24.6°C.	2025-11-12 14:15:01.121828+00
191	Jakarta	24.5	The temperature in Jakarta at 2025-11-12T22:00 was 24.5°C.	2025-11-12 14:15:01.121828+00
192	Jakarta	24.4	The temperature in Jakarta at 2025-11-12T23:00 was 24.4°C.	2025-11-12 14:15:01.121828+00
193	Jakarta	25.5	The temperature in Jakarta at 2025-11-13T00:00 was 25.5°C.	2025-11-12 14:15:01.121828+00
194	Jakarta	27.2	The temperature in Jakarta at 2025-11-13T01:00 was 27.2°C.	2025-11-12 14:15:01.121828+00
195	Jakarta	29	The temperature in Jakarta at 2025-11-13T02:00 was 29°C.	2025-11-12 14:15:01.121828+00
196	Jakarta	30.2	The temperature in Jakarta at 2025-11-13T03:00 was 30.2°C.	2025-11-12 14:15:01.121828+00
197	Jakarta	30.6	The temperature in Jakarta at 2025-11-13T04:00 was 30.6°C.	2025-11-12 14:15:01.121828+00
198	Jakarta	31.1	The temperature in Jakarta at 2025-11-13T05:00 was 31.1°C.	2025-11-12 14:15:01.121828+00
199	Jakarta	31.6	The temperature in Jakarta at 2025-11-13T06:00 was 31.6°C.	2025-11-12 14:15:01.121828+00
200	Jakarta	31.5	The temperature in Jakarta at 2025-11-13T07:00 was 31.5°C.	2025-11-12 14:15:01.121828+00
201	Jakarta	31	The temperature in Jakarta at 2025-11-13T08:00 was 31°C.	2025-11-12 14:15:01.121828+00
202	Jakarta	30.4	The temperature in Jakarta at 2025-11-13T09:00 was 30.4°C.	2025-11-12 14:15:01.121828+00
203	Jakarta	29.6	The temperature in Jakarta at 2025-11-13T10:00 was 29.6°C.	2025-11-12 14:15:01.121828+00
204	Jakarta	28.5	The temperature in Jakarta at 2025-11-13T11:00 was 28.5°C.	2025-11-12 14:15:01.121828+00
205	Jakarta	27.4	The temperature in Jakarta at 2025-11-13T12:00 was 27.4°C.	2025-11-12 14:15:01.121828+00
206	Jakarta	26.7	The temperature in Jakarta at 2025-11-13T13:00 was 26.7°C.	2025-11-12 14:15:01.121828+00
207	Jakarta	26.2	The temperature in Jakarta at 2025-11-13T14:00 was 26.2°C.	2025-11-12 14:15:01.121828+00
208	Jakarta	25.8	The temperature in Jakarta at 2025-11-13T15:00 was 25.8°C.	2025-11-12 14:15:01.121828+00
209	Jakarta	25.5	The temperature in Jakarta at 2025-11-13T16:00 was 25.5°C.	2025-11-12 14:15:01.121828+00
210	Jakarta	25.2	The temperature in Jakarta at 2025-11-13T17:00 was 25.2°C.	2025-11-12 14:15:01.121828+00
211	Jakarta	25	The temperature in Jakarta at 2025-11-13T18:00 was 25°C.	2025-11-12 14:15:01.121828+00
212	Jakarta	24.9	The temperature in Jakarta at 2025-11-13T19:00 was 24.9°C.	2025-11-12 14:15:01.121828+00
213	Jakarta	24.8	The temperature in Jakarta at 2025-11-13T20:00 was 24.8°C.	2025-11-12 14:15:01.121828+00
214	Jakarta	24.7	The temperature in Jakarta at 2025-11-13T21:00 was 24.7°C.	2025-11-12 14:15:01.121828+00
215	Jakarta	24.8	The temperature in Jakarta at 2025-11-13T22:00 was 24.8°C.	2025-11-12 14:15:01.121828+00
216	Jakarta	24.9	The temperature in Jakarta at 2025-11-13T23:00 was 24.9°C.	2025-11-12 14:15:01.121828+00
217	Jakarta	26.1	The temperature in Jakarta at 2025-11-14T00:00 was 26.1°C.	2025-11-12 14:15:01.121828+00
218	Jakarta	28.2	The temperature in Jakarta at 2025-11-14T01:00 was 28.2°C.	2025-11-12 14:15:01.121828+00
219	Jakarta	29.8	The temperature in Jakarta at 2025-11-14T02:00 was 29.8°C.	2025-11-12 14:15:01.121828+00
220	Jakarta	30.9	The temperature in Jakarta at 2025-11-14T03:00 was 30.9°C.	2025-11-12 14:15:01.121828+00
221	Jakarta	31.7	The temperature in Jakarta at 2025-11-14T04:00 was 31.7°C.	2025-11-12 14:15:01.121828+00
222	Jakarta	32.5	The temperature in Jakarta at 2025-11-14T05:00 was 32.5°C.	2025-11-12 14:15:01.121828+00
223	Jakarta	32.3	The temperature in Jakarta at 2025-11-14T06:00 was 32.3°C.	2025-11-12 14:15:01.121828+00
224	Jakarta	31.5	The temperature in Jakarta at 2025-11-14T07:00 was 31.5°C.	2025-11-12 14:15:01.121828+00
225	Jakarta	31	The temperature in Jakarta at 2025-11-14T08:00 was 31°C.	2025-11-12 14:15:01.121828+00
226	Jakarta	30.3	The temperature in Jakarta at 2025-11-14T09:00 was 30.3°C.	2025-11-12 14:15:01.121828+00
227	Jakarta	29.6	The temperature in Jakarta at 2025-11-14T10:00 was 29.6°C.	2025-11-12 14:15:01.121828+00
228	Jakarta	28.4	The temperature in Jakarta at 2025-11-14T11:00 was 28.4°C.	2025-11-12 14:15:01.121828+00
229	Jakarta	27.4	The temperature in Jakarta at 2025-11-14T12:00 was 27.4°C.	2025-11-12 14:15:01.121828+00
230	Jakarta	26.9	The temperature in Jakarta at 2025-11-14T13:00 was 26.9°C.	2025-11-12 14:15:01.121828+00
231	Jakarta	26.5	The temperature in Jakarta at 2025-11-14T14:00 was 26.5°C.	2025-11-12 14:15:01.121828+00
232	Jakarta	26.3	The temperature in Jakarta at 2025-11-14T15:00 was 26.3°C.	2025-11-12 14:15:01.121828+00
233	Jakarta	26.1	The temperature in Jakarta at 2025-11-14T16:00 was 26.1°C.	2025-11-12 14:15:01.121828+00
234	Jakarta	25.9	The temperature in Jakarta at 2025-11-14T17:00 was 25.9°C.	2025-11-12 14:15:01.121828+00
235	Jakarta	25.7	The temperature in Jakarta at 2025-11-14T18:00 was 25.7°C.	2025-11-12 14:15:01.121828+00
236	Jakarta	25.5	The temperature in Jakarta at 2025-11-14T19:00 was 25.5°C.	2025-11-12 14:15:01.121828+00
237	Jakarta	25.4	The temperature in Jakarta at 2025-11-14T20:00 was 25.4°C.	2025-11-12 14:15:01.121828+00
238	Jakarta	25.2	The temperature in Jakarta at 2025-11-14T21:00 was 25.2°C.	2025-11-12 14:15:01.121828+00
239	Jakarta	25	The temperature in Jakarta at 2025-11-14T22:00 was 25°C.	2025-11-12 14:15:01.121828+00
240	Jakarta	25	The temperature in Jakarta at 2025-11-14T23:00 was 25°C.	2025-11-12 14:15:01.121828+00
241	Jakarta	26.1	The temperature in Jakarta at 2025-11-15T00:00 was 26.1°C.	2025-11-12 14:15:01.121828+00
242	Jakarta	27.8	The temperature in Jakarta at 2025-11-15T01:00 was 27.8°C.	2025-11-12 14:15:01.121828+00
243	Jakarta	29.7	The temperature in Jakarta at 2025-11-15T02:00 was 29.7°C.	2025-11-12 14:15:01.121828+00
244	Jakarta	30.7	The temperature in Jakarta at 2025-11-15T03:00 was 30.7°C.	2025-11-12 14:15:01.121828+00
245	Jakarta	31.5	The temperature in Jakarta at 2025-11-15T04:00 was 31.5°C.	2025-11-12 14:15:01.121828+00
246	Jakarta	32.1	The temperature in Jakarta at 2025-11-15T05:00 was 32.1°C.	2025-11-12 14:15:01.121828+00
247	Jakarta	32	The temperature in Jakarta at 2025-11-15T06:00 was 32°C.	2025-11-12 14:15:01.121828+00
248	Jakarta	31.9	The temperature in Jakarta at 2025-11-15T07:00 was 31.9°C.	2025-11-12 14:15:01.121828+00
249	Jakarta	30.9	The temperature in Jakarta at 2025-11-15T08:00 was 30.9°C.	2025-11-12 14:15:01.121828+00
250	Jakarta	30.4	The temperature in Jakarta at 2025-11-15T09:00 was 30.4°C.	2025-11-12 14:15:01.121828+00
251	Jakarta	29.4	The temperature in Jakarta at 2025-11-15T10:00 was 29.4°C.	2025-11-12 14:15:01.121828+00
252	Jakarta	28.3	The temperature in Jakarta at 2025-11-15T11:00 was 28.3°C.	2025-11-12 14:15:01.121828+00
253	Jakarta	27.5	The temperature in Jakarta at 2025-11-15T12:00 was 27.5°C.	2025-11-12 14:15:01.121828+00
254	Jakarta	26.9	The temperature in Jakarta at 2025-11-15T13:00 was 26.9°C.	2025-11-12 14:15:01.121828+00
255	Jakarta	26.5	The temperature in Jakarta at 2025-11-15T14:00 was 26.5°C.	2025-11-12 14:15:01.121828+00
256	Jakarta	26.1	The temperature in Jakarta at 2025-11-15T15:00 was 26.1°C.	2025-11-12 14:15:01.121828+00
257	Jakarta	25.8	The temperature in Jakarta at 2025-11-15T16:00 was 25.8°C.	2025-11-12 14:15:01.121828+00
258	Jakarta	25.4	The temperature in Jakarta at 2025-11-15T17:00 was 25.4°C.	2025-11-12 14:15:01.121828+00
259	Jakarta	25.2	The temperature in Jakarta at 2025-11-15T18:00 was 25.2°C.	2025-11-12 14:15:01.121828+00
260	Jakarta	24.9	The temperature in Jakarta at 2025-11-15T19:00 was 24.9°C.	2025-11-12 14:15:01.121828+00
261	Jakarta	24.7	The temperature in Jakarta at 2025-11-15T20:00 was 24.7°C.	2025-11-12 14:15:01.121828+00
262	Jakarta	24.7	The temperature in Jakarta at 2025-11-15T21:00 was 24.7°C.	2025-11-12 14:15:01.121828+00
263	Jakarta	24.8	The temperature in Jakarta at 2025-11-15T22:00 was 24.8°C.	2025-11-12 14:15:01.121828+00
264	Jakarta	25.2	The temperature in Jakarta at 2025-11-15T23:00 was 25.2°C.	2025-11-12 14:15:01.121828+00
265	Jakarta	26	The temperature in Jakarta at 2025-11-16T00:00 was 26°C.	2025-11-12 14:15:01.121828+00
266	Jakarta	27.5	The temperature in Jakarta at 2025-11-16T01:00 was 27.5°C.	2025-11-12 14:15:01.121828+00
267	Jakarta	29.4	The temperature in Jakarta at 2025-11-16T02:00 was 29.4°C.	2025-11-12 14:15:01.121828+00
268	Jakarta	31	The temperature in Jakarta at 2025-11-16T03:00 was 31°C.	2025-11-12 14:15:01.121828+00
269	Jakarta	31.8	The temperature in Jakarta at 2025-11-16T04:00 was 31.8°C.	2025-11-12 14:15:01.121828+00
270	Jakarta	32.1	The temperature in Jakarta at 2025-11-16T05:00 was 32.1°C.	2025-11-12 14:15:01.121828+00
271	Jakarta	32.3	The temperature in Jakarta at 2025-11-16T06:00 was 32.3°C.	2025-11-12 14:15:01.121828+00
272	Jakarta	32.2	The temperature in Jakarta at 2025-11-16T07:00 was 32.2°C.	2025-11-12 14:15:01.121828+00
273	Jakarta	31.9	The temperature in Jakarta at 2025-11-16T08:00 was 31.9°C.	2025-11-12 14:15:01.121828+00
274	Jakarta	31.4	The temperature in Jakarta at 2025-11-16T09:00 was 31.4°C.	2025-11-12 14:15:01.121828+00
275	Jakarta	30.6	The temperature in Jakarta at 2025-11-16T10:00 was 30.6°C.	2025-11-12 14:15:01.121828+00
276	Jakarta	29.5	The temperature in Jakarta at 2025-11-16T11:00 was 29.5°C.	2025-11-12 14:15:01.121828+00
277	Jakarta	28.5	The temperature in Jakarta at 2025-11-16T12:00 was 28.5°C.	2025-11-12 14:15:01.121828+00
278	Jakarta	27.9	The temperature in Jakarta at 2025-11-16T13:00 was 27.9°C.	2025-11-12 14:15:01.121828+00
279	Jakarta	27.4	The temperature in Jakarta at 2025-11-16T14:00 was 27.4°C.	2025-11-12 14:15:01.121828+00
280	Jakarta	26.9	The temperature in Jakarta at 2025-11-16T15:00 was 26.9°C.	2025-11-12 14:15:01.121828+00
281	Jakarta	26.5	The temperature in Jakarta at 2025-11-16T16:00 was 26.5°C.	2025-11-12 14:15:01.121828+00
282	Jakarta	26.2	The temperature in Jakarta at 2025-11-16T17:00 was 26.2°C.	2025-11-12 14:15:01.121828+00
283	Jakarta	25.9	The temperature in Jakarta at 2025-11-16T18:00 was 25.9°C.	2025-11-12 14:15:01.121828+00
284	Jakarta	25.6	The temperature in Jakarta at 2025-11-16T19:00 was 25.6°C.	2025-11-12 14:15:01.121828+00
285	Jakarta	25.4	The temperature in Jakarta at 2025-11-16T20:00 was 25.4°C.	2025-11-12 14:15:01.121828+00
286	Jakarta	25.4	The temperature in Jakarta at 2025-11-16T21:00 was 25.4°C.	2025-11-12 14:15:01.121828+00
287	Jakarta	25.6	The temperature in Jakarta at 2025-11-16T22:00 was 25.6°C.	2025-11-12 14:15:01.121828+00
288	Jakarta	26	The temperature in Jakarta at 2025-11-16T23:00 was 26°C.	2025-11-12 14:15:01.121828+00
289	Jakarta	26.6	The temperature in Jakarta at 2025-11-17T00:00 was 26.6°C.	2025-11-12 14:15:01.121828+00
290	Jakarta	27.6	The temperature in Jakarta at 2025-11-17T01:00 was 27.6°C.	2025-11-12 14:15:01.121828+00
291	Jakarta	28.9	The temperature in Jakarta at 2025-11-17T02:00 was 28.9°C.	2025-11-12 14:15:01.121828+00
292	Jakarta	30.1	The temperature in Jakarta at 2025-11-17T03:00 was 30.1°C.	2025-11-12 14:15:01.121828+00
293	Jakarta	31.3	The temperature in Jakarta at 2025-11-17T04:00 was 31.3°C.	2025-11-12 14:15:01.121828+00
294	Jakarta	32.4	The temperature in Jakarta at 2025-11-17T05:00 was 32.4°C.	2025-11-12 14:15:01.121828+00
295	Jakarta	33.2	The temperature in Jakarta at 2025-11-17T06:00 was 33.2°C.	2025-11-12 14:15:01.121828+00
296	Jakarta	31.4	The temperature in Jakarta at 2025-11-17T07:00 was 31.4°C.	2025-11-12 14:15:01.121828+00
297	Jakarta	31.2	The temperature in Jakarta at 2025-11-17T08:00 was 31.2°C.	2025-11-12 14:15:01.121828+00
298	Jakarta	30.6	The temperature in Jakarta at 2025-11-17T09:00 was 30.6°C.	2025-11-12 14:15:01.121828+00
299	Jakarta	29.4	The temperature in Jakarta at 2025-11-17T10:00 was 29.4°C.	2025-11-12 14:15:01.121828+00
300	Jakarta	28	The temperature in Jakarta at 2025-11-17T11:00 was 28°C.	2025-11-12 14:15:01.121828+00
301	Jakarta	26.8	The temperature in Jakarta at 2025-11-17T12:00 was 26.8°C.	2025-11-12 14:15:01.121828+00
302	Jakarta	26.2	The temperature in Jakarta at 2025-11-17T13:00 was 26.2°C.	2025-11-12 14:15:01.121828+00
303	Jakarta	25.9	The temperature in Jakarta at 2025-11-17T14:00 was 25.9°C.	2025-11-12 14:15:01.121828+00
304	Jakarta	25.7	The temperature in Jakarta at 2025-11-17T15:00 was 25.7°C.	2025-11-12 14:15:01.121828+00
305	Jakarta	25.5	The temperature in Jakarta at 2025-11-17T16:00 was 25.5°C.	2025-11-12 14:15:01.121828+00
306	Jakarta	25.4	The temperature in Jakarta at 2025-11-17T17:00 was 25.4°C.	2025-11-12 14:15:01.121828+00
307	Jakarta	25.3	The temperature in Jakarta at 2025-11-17T18:00 was 25.3°C.	2025-11-12 14:15:01.121828+00
308	Jakarta	25.1	The temperature in Jakarta at 2025-11-17T19:00 was 25.1°C.	2025-11-12 14:15:01.121828+00
309	Jakarta	24.9	The temperature in Jakarta at 2025-11-17T20:00 was 24.9°C.	2025-11-12 14:15:01.121828+00
310	Jakarta	24.8	The temperature in Jakarta at 2025-11-17T21:00 was 24.8°C.	2025-11-12 14:15:01.121828+00
311	Jakarta	24.9	The temperature in Jakarta at 2025-11-17T22:00 was 24.9°C.	2025-11-12 14:15:01.121828+00
312	Jakarta	25.1	The temperature in Jakarta at 2025-11-17T23:00 was 25.1°C.	2025-11-12 14:15:01.121828+00
313	Jakarta	25.9	The temperature in Jakarta at 2025-11-18T00:00 was 25.9°C.	2025-11-12 14:15:01.121828+00
314	Jakarta	27.5	The temperature in Jakarta at 2025-11-18T01:00 was 27.5°C.	2025-11-12 14:15:01.121828+00
315	Jakarta	29.6	The temperature in Jakarta at 2025-11-18T02:00 was 29.6°C.	2025-11-12 14:15:01.121828+00
316	Jakarta	31.4	The temperature in Jakarta at 2025-11-18T03:00 was 31.4°C.	2025-11-12 14:15:01.121828+00
317	Jakarta	32.4	The temperature in Jakarta at 2025-11-18T04:00 was 32.4°C.	2025-11-12 14:15:01.121828+00
318	Jakarta	33.1	The temperature in Jakarta at 2025-11-18T05:00 was 33.1°C.	2025-11-12 14:15:01.121828+00
319	Jakarta	33.4	The temperature in Jakarta at 2025-11-18T06:00 was 33.4°C.	2025-11-12 14:15:01.121828+00
320	Jakarta	33.3	The temperature in Jakarta at 2025-11-18T07:00 was 33.3°C.	2025-11-12 14:15:01.121828+00
321	Jakarta	32.8	The temperature in Jakarta at 2025-11-18T08:00 was 32.8°C.	2025-11-12 14:15:01.121828+00
322	Jakarta	32	The temperature in Jakarta at 2025-11-18T09:00 was 32°C.	2025-11-12 14:15:01.121828+00
323	Jakarta	31	The temperature in Jakarta at 2025-11-18T10:00 was 31°C.	2025-11-12 14:15:01.121828+00
324	Jakarta	29.7	The temperature in Jakarta at 2025-11-18T11:00 was 29.7°C.	2025-11-12 14:15:01.121828+00
325	Jakarta	28.5	The temperature in Jakarta at 2025-11-18T12:00 was 28.5°C.	2025-11-12 14:15:01.121828+00
326	Jakarta	27.7	The temperature in Jakarta at 2025-11-18T13:00 was 27.7°C.	2025-11-12 14:15:01.121828+00
327	Jakarta	27	The temperature in Jakarta at 2025-11-18T14:00 was 27°C.	2025-11-12 14:15:01.121828+00
328	Jakarta	26.5	The temperature in Jakarta at 2025-11-18T15:00 was 26.5°C.	2025-11-12 14:15:01.121828+00
329	Jakarta	26	The temperature in Jakarta at 2025-11-18T16:00 was 26°C.	2025-11-12 14:15:01.121828+00
330	Jakarta	25.7	The temperature in Jakarta at 2025-11-18T17:00 was 25.7°C.	2025-11-12 14:15:01.121828+00
331	Jakarta	25.4	The temperature in Jakarta at 2025-11-18T18:00 was 25.4°C.	2025-11-12 14:15:01.121828+00
332	Jakarta	25	The temperature in Jakarta at 2025-11-18T19:00 was 25°C.	2025-11-12 14:15:01.121828+00
333	Jakarta	24.7	The temperature in Jakarta at 2025-11-18T20:00 was 24.7°C.	2025-11-12 14:15:01.121828+00
334	Jakarta	24.6	The temperature in Jakarta at 2025-11-18T21:00 was 24.6°C.	2025-11-12 14:15:01.121828+00
335	Jakarta	24.9	The temperature in Jakarta at 2025-11-18T22:00 was 24.9°C.	2025-11-12 14:15:01.121828+00
336	Jakarta	25.4	The temperature in Jakarta at 2025-11-18T23:00 was 25.4°C.	2025-11-12 14:15:01.121828+00
367	Jakarta	25.3	The temperature in Jakarta at 2025-11-12T00:00 was 25.3°C.	2025-11-12 14:30:01.505992+00
368	Jakarta	26.3	The temperature in Jakarta at 2025-11-12T01:00 was 26.3°C.	2025-11-12 14:30:01.505992+00
369	Jakarta	26.9	The temperature in Jakarta at 2025-11-12T02:00 was 26.9°C.	2025-11-12 14:30:01.505992+00
370	Jakarta	27.7	The temperature in Jakarta at 2025-11-12T03:00 was 27.7°C.	2025-11-12 14:30:01.505992+00
371	Jakarta	28.4	The temperature in Jakarta at 2025-11-12T04:00 was 28.4°C.	2025-11-12 14:30:01.505992+00
372	Jakarta	29.1	The temperature in Jakarta at 2025-11-12T05:00 was 29.1°C.	2025-11-12 14:30:01.505992+00
373	Jakarta	31.7	The temperature in Jakarta at 2025-11-12T06:00 was 31.7°C.	2025-11-12 14:30:01.505992+00
374	Jakarta	30.2	The temperature in Jakarta at 2025-11-12T07:00 was 30.2°C.	2025-11-12 14:30:01.505992+00
375	Jakarta	29.2	The temperature in Jakarta at 2025-11-12T08:00 was 29.2°C.	2025-11-12 14:30:01.505992+00
376	Jakarta	28.4	The temperature in Jakarta at 2025-11-12T09:00 was 28.4°C.	2025-11-12 14:30:01.505992+00
377	Jakarta	27.3	The temperature in Jakarta at 2025-11-12T10:00 was 27.3°C.	2025-11-12 14:30:01.505992+00
378	Jakarta	26.4	The temperature in Jakarta at 2025-11-12T11:00 was 26.4°C.	2025-11-12 14:30:01.505992+00
379	Jakarta	25.9	The temperature in Jakarta at 2025-11-12T12:00 was 25.9°C.	2025-11-12 14:30:01.505992+00
380	Jakarta	25.6	The temperature in Jakarta at 2025-11-12T13:00 was 25.6°C.	2025-11-12 14:30:01.505992+00
381	Jakarta	25.4	The temperature in Jakarta at 2025-11-12T14:00 was 25.4°C.	2025-11-12 14:30:01.505992+00
382	Jakarta	25.2	The temperature in Jakarta at 2025-11-12T15:00 was 25.2°C.	2025-11-12 14:30:01.505992+00
383	Jakarta	25	The temperature in Jakarta at 2025-11-12T16:00 was 25°C.	2025-11-12 14:30:01.505992+00
384	Jakarta	24.9	The temperature in Jakarta at 2025-11-12T17:00 was 24.9°C.	2025-11-12 14:30:01.505992+00
385	Jakarta	24.9	The temperature in Jakarta at 2025-11-12T18:00 was 24.9°C.	2025-11-12 14:30:01.505992+00
386	Jakarta	24.8	The temperature in Jakarta at 2025-11-12T19:00 was 24.8°C.	2025-11-12 14:30:01.505992+00
387	Jakarta	24.7	The temperature in Jakarta at 2025-11-12T20:00 was 24.7°C.	2025-11-12 14:30:01.505992+00
388	Jakarta	24.6	The temperature in Jakarta at 2025-11-12T21:00 was 24.6°C.	2025-11-12 14:30:01.505992+00
389	Jakarta	24.5	The temperature in Jakarta at 2025-11-12T22:00 was 24.5°C.	2025-11-12 14:30:01.505992+00
390	Jakarta	24.4	The temperature in Jakarta at 2025-11-12T23:00 was 24.4°C.	2025-11-12 14:30:01.505992+00
391	Jakarta	25.5	The temperature in Jakarta at 2025-11-13T00:00 was 25.5°C.	2025-11-12 14:30:01.505992+00
392	Jakarta	27.2	The temperature in Jakarta at 2025-11-13T01:00 was 27.2°C.	2025-11-12 14:30:01.505992+00
393	Jakarta	29	The temperature in Jakarta at 2025-11-13T02:00 was 29°C.	2025-11-12 14:30:01.505992+00
394	Jakarta	30.2	The temperature in Jakarta at 2025-11-13T03:00 was 30.2°C.	2025-11-12 14:30:01.505992+00
395	Jakarta	30.6	The temperature in Jakarta at 2025-11-13T04:00 was 30.6°C.	2025-11-12 14:30:01.505992+00
396	Jakarta	31.1	The temperature in Jakarta at 2025-11-13T05:00 was 31.1°C.	2025-11-12 14:30:01.505992+00
397	Jakarta	31.6	The temperature in Jakarta at 2025-11-13T06:00 was 31.6°C.	2025-11-12 14:30:01.505992+00
398	Jakarta	31.5	The temperature in Jakarta at 2025-11-13T07:00 was 31.5°C.	2025-11-12 14:30:01.505992+00
399	Jakarta	31	The temperature in Jakarta at 2025-11-13T08:00 was 31°C.	2025-11-12 14:30:01.505992+00
400	Jakarta	30.4	The temperature in Jakarta at 2025-11-13T09:00 was 30.4°C.	2025-11-12 14:30:01.505992+00
401	Jakarta	29.6	The temperature in Jakarta at 2025-11-13T10:00 was 29.6°C.	2025-11-12 14:30:01.505992+00
402	Jakarta	28.5	The temperature in Jakarta at 2025-11-13T11:00 was 28.5°C.	2025-11-12 14:30:01.505992+00
403	Jakarta	27.4	The temperature in Jakarta at 2025-11-13T12:00 was 27.4°C.	2025-11-12 14:30:01.505992+00
404	Jakarta	26.7	The temperature in Jakarta at 2025-11-13T13:00 was 26.7°C.	2025-11-12 14:30:01.505992+00
405	Jakarta	26.2	The temperature in Jakarta at 2025-11-13T14:00 was 26.2°C.	2025-11-12 14:30:01.505992+00
406	Jakarta	25.8	The temperature in Jakarta at 2025-11-13T15:00 was 25.8°C.	2025-11-12 14:30:01.505992+00
407	Jakarta	25.5	The temperature in Jakarta at 2025-11-13T16:00 was 25.5°C.	2025-11-12 14:30:01.505992+00
408	Jakarta	25.2	The temperature in Jakarta at 2025-11-13T17:00 was 25.2°C.	2025-11-12 14:30:01.505992+00
409	Jakarta	25	The temperature in Jakarta at 2025-11-13T18:00 was 25°C.	2025-11-12 14:30:01.505992+00
410	Jakarta	24.9	The temperature in Jakarta at 2025-11-13T19:00 was 24.9°C.	2025-11-12 14:30:01.505992+00
411	Jakarta	24.8	The temperature in Jakarta at 2025-11-13T20:00 was 24.8°C.	2025-11-12 14:30:01.505992+00
412	Jakarta	24.7	The temperature in Jakarta at 2025-11-13T21:00 was 24.7°C.	2025-11-12 14:30:01.505992+00
413	Jakarta	24.8	The temperature in Jakarta at 2025-11-13T22:00 was 24.8°C.	2025-11-12 14:30:01.505992+00
414	Jakarta	24.9	The temperature in Jakarta at 2025-11-13T23:00 was 24.9°C.	2025-11-12 14:30:01.505992+00
415	Jakarta	26.1	The temperature in Jakarta at 2025-11-14T00:00 was 26.1°C.	2025-11-12 14:30:01.505992+00
416	Jakarta	28.2	The temperature in Jakarta at 2025-11-14T01:00 was 28.2°C.	2025-11-12 14:30:01.505992+00
417	Jakarta	29.8	The temperature in Jakarta at 2025-11-14T02:00 was 29.8°C.	2025-11-12 14:30:01.505992+00
418	Jakarta	30.9	The temperature in Jakarta at 2025-11-14T03:00 was 30.9°C.	2025-11-12 14:30:01.505992+00
419	Jakarta	31.7	The temperature in Jakarta at 2025-11-14T04:00 was 31.7°C.	2025-11-12 14:30:01.505992+00
420	Jakarta	32.5	The temperature in Jakarta at 2025-11-14T05:00 was 32.5°C.	2025-11-12 14:30:01.505992+00
421	Jakarta	32.3	The temperature in Jakarta at 2025-11-14T06:00 was 32.3°C.	2025-11-12 14:30:01.505992+00
422	Jakarta	31.5	The temperature in Jakarta at 2025-11-14T07:00 was 31.5°C.	2025-11-12 14:30:01.505992+00
423	Jakarta	31	The temperature in Jakarta at 2025-11-14T08:00 was 31°C.	2025-11-12 14:30:01.505992+00
424	Jakarta	30.3	The temperature in Jakarta at 2025-11-14T09:00 was 30.3°C.	2025-11-12 14:30:01.505992+00
425	Jakarta	29.6	The temperature in Jakarta at 2025-11-14T10:00 was 29.6°C.	2025-11-12 14:30:01.505992+00
426	Jakarta	28.4	The temperature in Jakarta at 2025-11-14T11:00 was 28.4°C.	2025-11-12 14:30:01.505992+00
427	Jakarta	27.4	The temperature in Jakarta at 2025-11-14T12:00 was 27.4°C.	2025-11-12 14:30:01.505992+00
428	Jakarta	26.9	The temperature in Jakarta at 2025-11-14T13:00 was 26.9°C.	2025-11-12 14:30:01.505992+00
429	Jakarta	26.5	The temperature in Jakarta at 2025-11-14T14:00 was 26.5°C.	2025-11-12 14:30:01.505992+00
430	Jakarta	26.3	The temperature in Jakarta at 2025-11-14T15:00 was 26.3°C.	2025-11-12 14:30:01.505992+00
431	Jakarta	26.1	The temperature in Jakarta at 2025-11-14T16:00 was 26.1°C.	2025-11-12 14:30:01.505992+00
432	Jakarta	25.9	The temperature in Jakarta at 2025-11-14T17:00 was 25.9°C.	2025-11-12 14:30:01.505992+00
433	Jakarta	25.7	The temperature in Jakarta at 2025-11-14T18:00 was 25.7°C.	2025-11-12 14:30:01.505992+00
434	Jakarta	25.5	The temperature in Jakarta at 2025-11-14T19:00 was 25.5°C.	2025-11-12 14:30:01.505992+00
435	Jakarta	25.4	The temperature in Jakarta at 2025-11-14T20:00 was 25.4°C.	2025-11-12 14:30:01.505992+00
436	Jakarta	25.2	The temperature in Jakarta at 2025-11-14T21:00 was 25.2°C.	2025-11-12 14:30:01.505992+00
437	Jakarta	25	The temperature in Jakarta at 2025-11-14T22:00 was 25°C.	2025-11-12 14:30:01.505992+00
438	Jakarta	25	The temperature in Jakarta at 2025-11-14T23:00 was 25°C.	2025-11-12 14:30:01.505992+00
439	Jakarta	26.1	The temperature in Jakarta at 2025-11-15T00:00 was 26.1°C.	2025-11-12 14:30:01.505992+00
440	Jakarta	27.8	The temperature in Jakarta at 2025-11-15T01:00 was 27.8°C.	2025-11-12 14:30:01.505992+00
441	Jakarta	29.7	The temperature in Jakarta at 2025-11-15T02:00 was 29.7°C.	2025-11-12 14:30:01.505992+00
442	Jakarta	30.7	The temperature in Jakarta at 2025-11-15T03:00 was 30.7°C.	2025-11-12 14:30:01.505992+00
443	Jakarta	31.5	The temperature in Jakarta at 2025-11-15T04:00 was 31.5°C.	2025-11-12 14:30:01.505992+00
444	Jakarta	32.1	The temperature in Jakarta at 2025-11-15T05:00 was 32.1°C.	2025-11-12 14:30:01.505992+00
445	Jakarta	32	The temperature in Jakarta at 2025-11-15T06:00 was 32°C.	2025-11-12 14:30:01.505992+00
446	Jakarta	31.9	The temperature in Jakarta at 2025-11-15T07:00 was 31.9°C.	2025-11-12 14:30:01.505992+00
447	Jakarta	30.9	The temperature in Jakarta at 2025-11-15T08:00 was 30.9°C.	2025-11-12 14:30:01.505992+00
448	Jakarta	30.4	The temperature in Jakarta at 2025-11-15T09:00 was 30.4°C.	2025-11-12 14:30:01.505992+00
449	Jakarta	29.4	The temperature in Jakarta at 2025-11-15T10:00 was 29.4°C.	2025-11-12 14:30:01.505992+00
450	Jakarta	28.3	The temperature in Jakarta at 2025-11-15T11:00 was 28.3°C.	2025-11-12 14:30:01.505992+00
451	Jakarta	27.5	The temperature in Jakarta at 2025-11-15T12:00 was 27.5°C.	2025-11-12 14:30:01.505992+00
452	Jakarta	26.9	The temperature in Jakarta at 2025-11-15T13:00 was 26.9°C.	2025-11-12 14:30:01.505992+00
453	Jakarta	26.5	The temperature in Jakarta at 2025-11-15T14:00 was 26.5°C.	2025-11-12 14:30:01.505992+00
454	Jakarta	26.1	The temperature in Jakarta at 2025-11-15T15:00 was 26.1°C.	2025-11-12 14:30:01.505992+00
455	Jakarta	25.8	The temperature in Jakarta at 2025-11-15T16:00 was 25.8°C.	2025-11-12 14:30:01.505992+00
456	Jakarta	25.4	The temperature in Jakarta at 2025-11-15T17:00 was 25.4°C.	2025-11-12 14:30:01.505992+00
457	Jakarta	25.2	The temperature in Jakarta at 2025-11-15T18:00 was 25.2°C.	2025-11-12 14:30:01.505992+00
458	Jakarta	24.9	The temperature in Jakarta at 2025-11-15T19:00 was 24.9°C.	2025-11-12 14:30:01.505992+00
459	Jakarta	24.7	The temperature in Jakarta at 2025-11-15T20:00 was 24.7°C.	2025-11-12 14:30:01.505992+00
460	Jakarta	24.7	The temperature in Jakarta at 2025-11-15T21:00 was 24.7°C.	2025-11-12 14:30:01.505992+00
461	Jakarta	24.8	The temperature in Jakarta at 2025-11-15T22:00 was 24.8°C.	2025-11-12 14:30:01.505992+00
462	Jakarta	25.2	The temperature in Jakarta at 2025-11-15T23:00 was 25.2°C.	2025-11-12 14:30:01.505992+00
463	Jakarta	26	The temperature in Jakarta at 2025-11-16T00:00 was 26°C.	2025-11-12 14:30:01.505992+00
464	Jakarta	27.5	The temperature in Jakarta at 2025-11-16T01:00 was 27.5°C.	2025-11-12 14:30:01.505992+00
465	Jakarta	29.4	The temperature in Jakarta at 2025-11-16T02:00 was 29.4°C.	2025-11-12 14:30:01.505992+00
466	Jakarta	31	The temperature in Jakarta at 2025-11-16T03:00 was 31°C.	2025-11-12 14:30:01.505992+00
467	Jakarta	31.8	The temperature in Jakarta at 2025-11-16T04:00 was 31.8°C.	2025-11-12 14:30:01.505992+00
468	Jakarta	32.1	The temperature in Jakarta at 2025-11-16T05:00 was 32.1°C.	2025-11-12 14:30:01.505992+00
469	Jakarta	32.3	The temperature in Jakarta at 2025-11-16T06:00 was 32.3°C.	2025-11-12 14:30:01.505992+00
470	Jakarta	32.2	The temperature in Jakarta at 2025-11-16T07:00 was 32.2°C.	2025-11-12 14:30:01.505992+00
471	Jakarta	31.9	The temperature in Jakarta at 2025-11-16T08:00 was 31.9°C.	2025-11-12 14:30:01.505992+00
472	Jakarta	31.4	The temperature in Jakarta at 2025-11-16T09:00 was 31.4°C.	2025-11-12 14:30:01.505992+00
473	Jakarta	30.6	The temperature in Jakarta at 2025-11-16T10:00 was 30.6°C.	2025-11-12 14:30:01.505992+00
474	Jakarta	29.5	The temperature in Jakarta at 2025-11-16T11:00 was 29.5°C.	2025-11-12 14:30:01.505992+00
475	Jakarta	28.5	The temperature in Jakarta at 2025-11-16T12:00 was 28.5°C.	2025-11-12 14:30:01.505992+00
476	Jakarta	27.9	The temperature in Jakarta at 2025-11-16T13:00 was 27.9°C.	2025-11-12 14:30:01.505992+00
477	Jakarta	27.4	The temperature in Jakarta at 2025-11-16T14:00 was 27.4°C.	2025-11-12 14:30:01.505992+00
478	Jakarta	26.9	The temperature in Jakarta at 2025-11-16T15:00 was 26.9°C.	2025-11-12 14:30:01.505992+00
479	Jakarta	26.5	The temperature in Jakarta at 2025-11-16T16:00 was 26.5°C.	2025-11-12 14:30:01.505992+00
480	Jakarta	26.2	The temperature in Jakarta at 2025-11-16T17:00 was 26.2°C.	2025-11-12 14:30:01.505992+00
481	Jakarta	25.9	The temperature in Jakarta at 2025-11-16T18:00 was 25.9°C.	2025-11-12 14:30:01.505992+00
482	Jakarta	25.6	The temperature in Jakarta at 2025-11-16T19:00 was 25.6°C.	2025-11-12 14:30:01.505992+00
483	Jakarta	25.4	The temperature in Jakarta at 2025-11-16T20:00 was 25.4°C.	2025-11-12 14:30:01.505992+00
484	Jakarta	25.4	The temperature in Jakarta at 2025-11-16T21:00 was 25.4°C.	2025-11-12 14:30:01.505992+00
485	Jakarta	25.6	The temperature in Jakarta at 2025-11-16T22:00 was 25.6°C.	2025-11-12 14:30:01.505992+00
486	Jakarta	26	The temperature in Jakarta at 2025-11-16T23:00 was 26°C.	2025-11-12 14:30:01.505992+00
487	Jakarta	26.6	The temperature in Jakarta at 2025-11-17T00:00 was 26.6°C.	2025-11-12 14:30:01.505992+00
488	Jakarta	27.6	The temperature in Jakarta at 2025-11-17T01:00 was 27.6°C.	2025-11-12 14:30:01.505992+00
489	Jakarta	28.9	The temperature in Jakarta at 2025-11-17T02:00 was 28.9°C.	2025-11-12 14:30:01.505992+00
490	Jakarta	30.1	The temperature in Jakarta at 2025-11-17T03:00 was 30.1°C.	2025-11-12 14:30:01.505992+00
491	Jakarta	31.3	The temperature in Jakarta at 2025-11-17T04:00 was 31.3°C.	2025-11-12 14:30:01.505992+00
492	Jakarta	32.4	The temperature in Jakarta at 2025-11-17T05:00 was 32.4°C.	2025-11-12 14:30:01.505992+00
493	Jakarta	33.2	The temperature in Jakarta at 2025-11-17T06:00 was 33.2°C.	2025-11-12 14:30:01.505992+00
494	Jakarta	31.4	The temperature in Jakarta at 2025-11-17T07:00 was 31.4°C.	2025-11-12 14:30:01.505992+00
495	Jakarta	31.2	The temperature in Jakarta at 2025-11-17T08:00 was 31.2°C.	2025-11-12 14:30:01.505992+00
496	Jakarta	30.6	The temperature in Jakarta at 2025-11-17T09:00 was 30.6°C.	2025-11-12 14:30:01.505992+00
497	Jakarta	29.4	The temperature in Jakarta at 2025-11-17T10:00 was 29.4°C.	2025-11-12 14:30:01.505992+00
498	Jakarta	28	The temperature in Jakarta at 2025-11-17T11:00 was 28°C.	2025-11-12 14:30:01.505992+00
499	Jakarta	26.8	The temperature in Jakarta at 2025-11-17T12:00 was 26.8°C.	2025-11-12 14:30:01.505992+00
500	Jakarta	26.2	The temperature in Jakarta at 2025-11-17T13:00 was 26.2°C.	2025-11-12 14:30:01.505992+00
501	Jakarta	25.9	The temperature in Jakarta at 2025-11-17T14:00 was 25.9°C.	2025-11-12 14:30:01.505992+00
502	Jakarta	25.7	The temperature in Jakarta at 2025-11-17T15:00 was 25.7°C.	2025-11-12 14:30:01.505992+00
503	Jakarta	25.5	The temperature in Jakarta at 2025-11-17T16:00 was 25.5°C.	2025-11-12 14:30:01.505992+00
504	Jakarta	25.4	The temperature in Jakarta at 2025-11-17T17:00 was 25.4°C.	2025-11-12 14:30:01.505992+00
505	Jakarta	25.3	The temperature in Jakarta at 2025-11-17T18:00 was 25.3°C.	2025-11-12 14:30:01.505992+00
506	Jakarta	25.1	The temperature in Jakarta at 2025-11-17T19:00 was 25.1°C.	2025-11-12 14:30:01.505992+00
507	Jakarta	24.9	The temperature in Jakarta at 2025-11-17T20:00 was 24.9°C.	2025-11-12 14:30:01.505992+00
508	Jakarta	24.8	The temperature in Jakarta at 2025-11-17T21:00 was 24.8°C.	2025-11-12 14:30:01.505992+00
509	Jakarta	24.9	The temperature in Jakarta at 2025-11-17T22:00 was 24.9°C.	2025-11-12 14:30:01.505992+00
510	Jakarta	25.1	The temperature in Jakarta at 2025-11-17T23:00 was 25.1°C.	2025-11-12 14:30:01.505992+00
511	Jakarta	25.9	The temperature in Jakarta at 2025-11-18T00:00 was 25.9°C.	2025-11-12 14:30:01.505992+00
512	Jakarta	27.5	The temperature in Jakarta at 2025-11-18T01:00 was 27.5°C.	2025-11-12 14:30:01.505992+00
513	Jakarta	29.6	The temperature in Jakarta at 2025-11-18T02:00 was 29.6°C.	2025-11-12 14:30:01.505992+00
514	Jakarta	31.4	The temperature in Jakarta at 2025-11-18T03:00 was 31.4°C.	2025-11-12 14:30:01.505992+00
515	Jakarta	32.4	The temperature in Jakarta at 2025-11-18T04:00 was 32.4°C.	2025-11-12 14:30:01.505992+00
516	Jakarta	33.1	The temperature in Jakarta at 2025-11-18T05:00 was 33.1°C.	2025-11-12 14:30:01.505992+00
517	Jakarta	33.4	The temperature in Jakarta at 2025-11-18T06:00 was 33.4°C.	2025-11-12 14:30:01.505992+00
518	Jakarta	33.3	The temperature in Jakarta at 2025-11-18T07:00 was 33.3°C.	2025-11-12 14:30:01.505992+00
519	Jakarta	32.8	The temperature in Jakarta at 2025-11-18T08:00 was 32.8°C.	2025-11-12 14:30:01.505992+00
520	Jakarta	32	The temperature in Jakarta at 2025-11-18T09:00 was 32°C.	2025-11-12 14:30:01.505992+00
521	Jakarta	31	The temperature in Jakarta at 2025-11-18T10:00 was 31°C.	2025-11-12 14:30:01.505992+00
522	Jakarta	29.7	The temperature in Jakarta at 2025-11-18T11:00 was 29.7°C.	2025-11-12 14:30:01.505992+00
523	Jakarta	28.5	The temperature in Jakarta at 2025-11-18T12:00 was 28.5°C.	2025-11-12 14:30:01.505992+00
524	Jakarta	27.7	The temperature in Jakarta at 2025-11-18T13:00 was 27.7°C.	2025-11-12 14:30:01.505992+00
525	Jakarta	27	The temperature in Jakarta at 2025-11-18T14:00 was 27°C.	2025-11-12 14:30:01.505992+00
526	Jakarta	26.5	The temperature in Jakarta at 2025-11-18T15:00 was 26.5°C.	2025-11-12 14:30:01.505992+00
527	Jakarta	26	The temperature in Jakarta at 2025-11-18T16:00 was 26°C.	2025-11-12 14:30:01.505992+00
528	Jakarta	25.7	The temperature in Jakarta at 2025-11-18T17:00 was 25.7°C.	2025-11-12 14:30:01.505992+00
529	Jakarta	25.4	The temperature in Jakarta at 2025-11-18T18:00 was 25.4°C.	2025-11-12 14:30:01.505992+00
530	Jakarta	25	The temperature in Jakarta at 2025-11-18T19:00 was 25°C.	2025-11-12 14:30:01.505992+00
531	Jakarta	24.7	The temperature in Jakarta at 2025-11-18T20:00 was 24.7°C.	2025-11-12 14:30:01.505992+00
532	Jakarta	24.6	The temperature in Jakarta at 2025-11-18T21:00 was 24.6°C.	2025-11-12 14:30:01.505992+00
533	Jakarta	24.9	The temperature in Jakarta at 2025-11-18T22:00 was 24.9°C.	2025-11-12 14:30:01.505992+00
534	Jakarta	25.4	The temperature in Jakarta at 2025-11-18T23:00 was 25.4°C.	2025-11-12 14:30:01.505992+00
\.


--
-- TOC entry 3438 (class 0 OID 0)
-- Dependencies: 217
-- Name: chat_messages_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.chat_messages_id_seq', 4, true);


--
-- TOC entry 3439 (class 0 OID 0)
-- Dependencies: 215
-- Name: weather_data_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.weather_data_id_seq', 534, true);


--
-- TOC entry 3278 (class 2606 OID 16470)
-- Name: SequelizeMeta SequelizeMeta_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."SequelizeMeta"
    ADD CONSTRAINT "SequelizeMeta_pkey" PRIMARY KEY (name);


--
-- TOC entry 3283 (class 2606 OID 16492)
-- Name: chat_messages chat_messages_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chat_messages
    ADD CONSTRAINT chat_messages_pkey PRIMARY KEY (id);


--
-- TOC entry 3281 (class 2606 OID 16480)
-- Name: weather_data weather_data_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.weather_data
    ADD CONSTRAINT weather_data_pkey PRIMARY KEY (id);


--
-- TOC entry 3279 (class 1259 OID 16481)
-- Name: idx_weather_city_collectedat; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_weather_city_collectedat ON public.weather_data USING btree (city, collected_at);


-- Completed on 2025-11-12 14:32:50 UTC

--
-- PostgreSQL database dump complete
--

\unrestrict 4MSV9l6aD7gSyb8VgwpMBcigBXsHLh2LJqELhBwP5crVSdZeut0EwG3PYEd7PWL

