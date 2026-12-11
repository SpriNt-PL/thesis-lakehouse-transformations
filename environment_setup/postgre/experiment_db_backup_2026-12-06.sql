--
-- PostgreSQL database dump
--

\restrict RTfHfoGQsOBDw00wkIRFhNkF6oeef1P8npIoUlBg2uZZ946JTV9kqOv7kC7lcJi

-- Dumped from database version 15.18 (Debian 15.18-1.pgdg13+1)
-- Dumped by pg_dump version 15.18 (Debian 15.18-1.pgdg13+1)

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

ALTER TABLE IF EXISTS ONLY public.participation DROP CONSTRAINT IF EXISTS participation_sessionid_fkey;
ALTER TABLE IF EXISTS ONLY public.participation DROP CONSTRAINT IF EXISTS participation_participantid_fkey;
ALTER TABLE IF EXISTS ONLY public.participation DROP CONSTRAINT IF EXISTS fk_participation_station_code;
ALTER TABLE IF EXISTS ONLY public.station DROP CONSTRAINT IF EXISTS station_pkey;
ALTER TABLE IF EXISTS ONLY public.session DROP CONSTRAINT IF EXISTS session_pkey;
ALTER TABLE IF EXISTS ONLY public.participation DROP CONSTRAINT IF EXISTS participation_pkey;
ALTER TABLE IF EXISTS ONLY public.participant DROP CONSTRAINT IF EXISTS participant_pkey;
ALTER TABLE IF EXISTS public.session ALTER COLUMN sessionid DROP DEFAULT;
ALTER TABLE IF EXISTS public.participant ALTER COLUMN participantid DROP DEFAULT;
DROP TABLE IF EXISTS public.station;
DROP SEQUENCE IF EXISTS public.session_sessionid_seq;
DROP TABLE IF EXISTS public.session;
DROP TABLE IF EXISTS public.participation;
DROP SEQUENCE IF EXISTS public.participant_participantid_seq;
DROP TABLE IF EXISTS public.participant;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: participant; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.participant (
    participantid integer NOT NULL,
    name character varying(100) NOT NULL,
    birthday date,
    gender character varying(20)
);


ALTER TABLE public.participant OWNER TO admin;

--
-- Name: participant_participantid_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.participant_participantid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.participant_participantid_seq OWNER TO admin;

--
-- Name: participant_participantid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.participant_participantid_seq OWNED BY public.participant.participantid;


--
-- Name: participation; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.participation (
    participationid character varying(50) NOT NULL,
    participantid integer,
    sessionid integer,
    station_code character varying(10),
    status character varying(20) DEFAULT 'STOPPED'::character varying,
    sensor_name character varying(50)
);


ALTER TABLE public.participation OWNER TO admin;

--
-- Name: session; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.session (
    sessionid integer NOT NULL,
    location character varying(100),
    experiment_type character varying(100),
    start_time timestamp without time zone,
    end_time timestamp without time zone
);


ALTER TABLE public.session OWNER TO admin;

--
-- Name: session_sessionid_seq; Type: SEQUENCE; Schema: public; Owner: admin
--

CREATE SEQUENCE public.session_sessionid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.session_sessionid_seq OWNER TO admin;

--
-- Name: session_sessionid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: admin
--

ALTER SEQUENCE public.session_sessionid_seq OWNED BY public.session.sessionid;


--
-- Name: station; Type: TABLE; Schema: public; Owner: admin
--

CREATE TABLE public.station (
    station_code character varying(10) NOT NULL,
    active boolean DEFAULT true,
    last_seen timestamp without time zone DEFAULT now()
);


ALTER TABLE public.station OWNER TO admin;

--
-- Name: participant participantid; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.participant ALTER COLUMN participantid SET DEFAULT nextval('public.participant_participantid_seq'::regclass);


--
-- Name: session sessionid; Type: DEFAULT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.session ALTER COLUMN sessionid SET DEFAULT nextval('public.session_sessionid_seq'::regclass);


--
-- Data for Name: participant; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.participant (participantid, name, birthday, gender) FROM stdin;
6	John Book	2005-07-30	Female
7	Batman	1945-10-10	Female
8	Szymon Wisniewski	2004-11-24	Male
9	Jakub Tarnawski	2004-02-16	Male
10	Anna Radosz	1998-02-17	Female
11	TEST PARTICIPANT	2009-07-02	Female
12	Szymon Skarbek	2003-11-19	Male
\.


--
-- Data for Name: participation; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.participation (participationid, participantid, sessionid, station_code, status, sensor_name) FROM stdin;
part_10_sess_29_st_s1	10	29	s1	STOPPED	Shimmer_C1D2
part_9_sess_29_st_s2	9	29	s2	STOPPED	Shimmer_87F3
part_10_sess_30_st_s1	10	30	s1	STOPPED	Shimmer_ABA6
part_9_sess_30_st_s2	9	30	s2	STOPPED	Shimmer_87F3
part_8_sess_33_st_s1	8	33	s1	STOPPED	Shimmer_ABA6
part_9_sess_33_st_s2	9	33	s2	STOPPED	Shimmer_87F3
part_8_sess_34_st_s1	8	34	s1	STOPPED	Shimmer_ABA6
part_10_sess_34_st_s2	10	34	s2	STOPPED	Shimmer_87F3
part_8_sess_35_st_s1	8	35	s1	STOPPED	Shimmer_ABA6
part_12_sess_35_st_s2	12	35	s2	STOPPED	Shimmer_87F3
part_10_sess_36_st_s1	10	36	s1	STOPPED	Shimmer_ABA6
part_9_sess_36_st_s2	9	36	s2	STOPPED	Shimmer_87F3
part_12_sess_37_st_s1	12	37	s1	STOPPED	Shimmer_ABA6
part_9_sess_37_st_s2	9	37	s2	STOPPED	Shimmer_87F3
part_12_sess_38_st_s1	12	38	s1	STOPPED	Shimmer_ABA6
part_6_sess_19_st_s1	6	19	s1	STOPPED	Shimmer_ABA6
part_6_sess_20_st_s1	6	20	s1	STOPPED	Shimmer_ABA6
part_6_sess_21_st_s1	6	21	s1	STOPPED	Shimmer_ABA6
part_7_sess_21_st_s2	7	21	s2	STOPPED	Shimmer_87F3
part_7_sess_22_st_s1	7	22	s1	STOPPED	Shimmer_C1D2
part_7_sess_23_st_s1	7	23	s1	STOPPED	Shimmer_ABA6
part_6_sess_23_st_s2	6	23	s2	STOPPED	Shimmer_87F3
part_7_sess_24_st_s1	7	24	s1	STOPPED	Shimmer_ABA6
part_6_sess_24_st_s2	6	24	s2	STOPPED	Shimmer_87F3
part_6_sess_25_st_s1	6	25	s1	STOPPED	Shimmer_ABA6
part_7_sess_25_st_s2	7	25	s2	STOPPED	Shimmer_87F3
part_9_sess_26_st_s1	9	26	s1	STOPPED	Shimmer_87F3
part_8_sess_26_st_s3	8	26	s3	STOPPED	Shimmer_ABA6
part_8_sess_27_st_s1	8	27	s1	STOPPED	Shimmer_ABA6
part_9_sess_27_st_s2	9	27	s2	STOPPED	Shimmer_87F3
part_8_sess_28_st_s1	8	28	s1	STOPPED	Shimmer_ABA6
part_9_sess_28_st_s2	9	28	s2	STOPPED	Shimmer_87F3
part_10_sess_38_st_s2	10	38	s2	STOPPED	Shimmer_87F3
\.


--
-- Data for Name: session; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.session (sessionid, location, experiment_type, start_time, end_time) FROM stdin;
19	SD	SD	2026-11-18 11:43:33.753372	2026-11-18 11:51:25.090505
20	SD	SD	2026-11-18 11:51:47.720839	2026-11-18 11:54:40.313701
21	Politechnika Gdanska Lab	exp1	2026-11-18 12:14:38.303875	2026-11-18 12:15:54.983557
22	Politechnika Gdanska Lab	exp1	2026-11-28 19:54:43.782438	2026-11-28 19:55:16.483435
23	Politechnika Gdanska Lab	exp1	2026-12-01 16:11:57.639672	2026-12-01 16:16:59.507922
24	SD	SD	2026-12-01 17:05:01.920574	2026-12-01 17:05:23.674323
25	Politechnika Gdanska Lab	exp1	2026-12-01 17:11:08.709141	2026-12-01 17:12:39.372025
26	Gdansk	Last_test	2026-12-02 13:33:17.511616	2026-12-02 13:34:42.403785
27	Gdansk	Last_test_2	2026-12-02 14:34:41.106	2026-12-02 14:37:55.990868
28	Gdansk	Last_test_3	2026-12-02 15:12:03.796857	2026-12-02 15:12:42.324564
29	GuT	Telling Jokes Validation	2026-12-03 09:24:08.723154	2026-12-03 09:31:39.350804
30	GuT_lab	eXPERIMENT1	2026-12-03 10:53:31.615412	2026-12-03 10:55:59.056642
33	GuT	Pair_One	2026-12-04 21:49:16.722498	2026-12-04 21:50:29.077204
34	GuT	Pair_Two	2026-12-04 21:50:41.218879	2026-12-04 21:51:38.514181
35	GuT	Pair_Three	2026-12-04 21:52:42.730917	2026-12-04 21:54:36.682743
36	GuT	Pair_Four	2026-12-04 22:05:18.69155	2026-12-04 22:06:09.609306
37	GuT	Pair_Five	2026-12-04 22:06:26.332257	2026-12-04 22:07:56.397435
38	GuT	Pair_Six	2026-12-04 22:09:10.720291	2026-12-04 22:10:17.699769
\.


--
-- Data for Name: station; Type: TABLE DATA; Schema: public; Owner: admin
--

COPY public.station (station_code, active, last_seen) FROM stdin;
s1	t	2026-12-05 02:59:12.644251
s2	t	2026-12-04 21:19:48.47459
s4	f	2026-11-01 10:43:08.51234
s3	t	2026-12-02 12:38:46.073243
\.


--
-- Name: participant_participantid_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.participant_participantid_seq', 12, true);


--
-- Name: session_sessionid_seq; Type: SEQUENCE SET; Schema: public; Owner: admin
--

SELECT pg_catalog.setval('public.session_sessionid_seq', 38, true);


--
-- Name: participant participant_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.participant
    ADD CONSTRAINT participant_pkey PRIMARY KEY (participantid);


--
-- Name: participation participation_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.participation
    ADD CONSTRAINT participation_pkey PRIMARY KEY (participationid);


--
-- Name: session session_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.session
    ADD CONSTRAINT session_pkey PRIMARY KEY (sessionid);


--
-- Name: station station_pkey; Type: CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.station
    ADD CONSTRAINT station_pkey PRIMARY KEY (station_code);


--
-- Name: participation fk_participation_station_code; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.participation
    ADD CONSTRAINT fk_participation_station_code FOREIGN KEY (station_code) REFERENCES public.station(station_code) ON UPDATE CASCADE;


--
-- Name: participation participation_participantid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.participation
    ADD CONSTRAINT participation_participantid_fkey FOREIGN KEY (participantid) REFERENCES public.participant(participantid);


--
-- Name: participation participation_sessionid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: admin
--

ALTER TABLE ONLY public.participation
    ADD CONSTRAINT participation_sessionid_fkey FOREIGN KEY (sessionid) REFERENCES public.session(sessionid);


--
-- PostgreSQL database dump complete
--

\unrestrict RTfHfoGQsOBDw00wkIRFhNkF6oeef1P8npIoUlBg2uZZ946JTV9kqOv7kC7lcJi

