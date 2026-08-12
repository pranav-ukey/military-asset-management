--
-- PostgreSQL database dump
--

\restrict BejzIFYprxTk2g6quDeI5VtaShcexNPO6fhApBejRfUdV4YeUWNJDCuxWLfs8tU

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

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

--
-- Name: AuditAction; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."AuditAction" AS ENUM (
    'PURCHASE',
    'TRANSFER',
    'ASSIGNMENT',
    'EXPENDITURE'
);


ALTER TYPE public."AuditAction" OWNER TO postgres;

--
-- Name: EquipmentCategory; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."EquipmentCategory" AS ENUM (
    'WEAPON',
    'VEHICLE',
    'AMMUNITION'
);


ALTER TYPE public."EquipmentCategory" OWNER TO postgres;

--
-- Name: Role; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."Role" AS ENUM (
    'ADMIN',
    'BASE_COMMANDER',
    'LOGISTICS_OFFICER'
);


ALTER TYPE public."Role" OWNER TO postgres;

--
-- Name: TransferStatus; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."TransferStatus" AS ENUM (
    'PENDING',
    'IN_TRANSIT',
    'COMPLETED'
);


ALTER TYPE public."TransferStatus" OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: Asset; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Asset" (
    id integer NOT NULL,
    "baseId" integer NOT NULL,
    "equipmentTypeId" integer NOT NULL,
    quantity integer DEFAULT 0 NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "updatedAt" timestamp(3) without time zone NOT NULL
);


ALTER TABLE public."Asset" OWNER TO postgres;

--
-- Name: Asset_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Asset_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Asset_id_seq" OWNER TO postgres;

--
-- Name: Asset_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Asset_id_seq" OWNED BY public."Asset".id;


--
-- Name: Assignment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Assignment" (
    id integer NOT NULL,
    "baseId" integer NOT NULL,
    "equipmentTypeId" integer NOT NULL,
    "personnelName" text NOT NULL,
    quantity integer NOT NULL,
    "assignedBy" integer NOT NULL,
    date timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Assignment" OWNER TO postgres;

--
-- Name: Assignment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Assignment_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Assignment_id_seq" OWNER TO postgres;

--
-- Name: Assignment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Assignment_id_seq" OWNED BY public."Assignment".id;


--
-- Name: AuditLog; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."AuditLog" (
    id integer NOT NULL,
    "userId" integer,
    action public."AuditAction" NOT NULL,
    details text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."AuditLog" OWNER TO postgres;

--
-- Name: AuditLog_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."AuditLog_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."AuditLog_id_seq" OWNER TO postgres;

--
-- Name: AuditLog_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."AuditLog_id_seq" OWNED BY public."AuditLog".id;


--
-- Name: Base; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Base" (
    id integer NOT NULL,
    name text NOT NULL,
    location text NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Base" OWNER TO postgres;

--
-- Name: Base_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Base_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Base_id_seq" OWNER TO postgres;

--
-- Name: Base_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Base_id_seq" OWNED BY public."Base".id;


--
-- Name: EquipmentType; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."EquipmentType" (
    id integer NOT NULL,
    name text NOT NULL,
    category public."EquipmentCategory" NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."EquipmentType" OWNER TO postgres;

--
-- Name: EquipmentType_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."EquipmentType_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."EquipmentType_id_seq" OWNER TO postgres;

--
-- Name: EquipmentType_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."EquipmentType_id_seq" OWNED BY public."EquipmentType".id;


--
-- Name: Expenditure; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Expenditure" (
    id integer NOT NULL,
    "baseId" integer NOT NULL,
    "equipmentTypeId" integer NOT NULL,
    quantity integer NOT NULL,
    date timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "recordedBy" integer NOT NULL
);


ALTER TABLE public."Expenditure" OWNER TO postgres;

--
-- Name: Expenditure_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Expenditure_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Expenditure_id_seq" OWNER TO postgres;

--
-- Name: Expenditure_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Expenditure_id_seq" OWNED BY public."Expenditure".id;


--
-- Name: Purchase; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Purchase" (
    id integer NOT NULL,
    "baseId" integer NOT NULL,
    "equipmentTypeId" integer NOT NULL,
    quantity integer NOT NULL,
    date timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "createdBy" integer NOT NULL,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."Purchase" OWNER TO postgres;

--
-- Name: Purchase_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Purchase_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Purchase_id_seq" OWNER TO postgres;

--
-- Name: Purchase_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Purchase_id_seq" OWNED BY public."Purchase".id;


--
-- Name: Transfer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Transfer" (
    id integer NOT NULL,
    "sourceBaseId" integer NOT NULL,
    "destinationBaseId" integer NOT NULL,
    "equipmentTypeId" integer NOT NULL,
    quantity integer NOT NULL,
    status public."TransferStatus" DEFAULT 'COMPLETED'::public."TransferStatus" NOT NULL,
    "timestamp" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    "initiatedBy" integer NOT NULL
);


ALTER TABLE public."Transfer" OWNER TO postgres;

--
-- Name: Transfer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."Transfer_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."Transfer_id_seq" OWNER TO postgres;

--
-- Name: Transfer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."Transfer_id_seq" OWNED BY public."Transfer".id;


--
-- Name: User; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."User" (
    id integer NOT NULL,
    username text NOT NULL,
    "passwordHash" text NOT NULL,
    role public."Role" NOT NULL,
    "baseId" integer,
    "createdAt" timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public."User" OWNER TO postgres;

--
-- Name: User_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public."User_id_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public."User_id_seq" OWNER TO postgres;

--
-- Name: User_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public."User_id_seq" OWNED BY public."User".id;


--
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


ALTER TABLE public._prisma_migrations OWNER TO postgres;

--
-- Name: Asset id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Asset" ALTER COLUMN id SET DEFAULT nextval('public."Asset_id_seq"'::regclass);


--
-- Name: Assignment id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Assignment" ALTER COLUMN id SET DEFAULT nextval('public."Assignment_id_seq"'::regclass);


--
-- Name: AuditLog id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AuditLog" ALTER COLUMN id SET DEFAULT nextval('public."AuditLog_id_seq"'::regclass);


--
-- Name: Base id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Base" ALTER COLUMN id SET DEFAULT nextval('public."Base_id_seq"'::regclass);


--
-- Name: EquipmentType id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."EquipmentType" ALTER COLUMN id SET DEFAULT nextval('public."EquipmentType_id_seq"'::regclass);


--
-- Name: Expenditure id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Expenditure" ALTER COLUMN id SET DEFAULT nextval('public."Expenditure_id_seq"'::regclass);


--
-- Name: Purchase id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Purchase" ALTER COLUMN id SET DEFAULT nextval('public."Purchase_id_seq"'::regclass);


--
-- Name: Transfer id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Transfer" ALTER COLUMN id SET DEFAULT nextval('public."Transfer_id_seq"'::regclass);


--
-- Name: User id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."User" ALTER COLUMN id SET DEFAULT nextval('public."User_id_seq"'::regclass);


--
-- Data for Name: Asset; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Asset" (id, "baseId", "equipmentTypeId", quantity, "createdAt", "updatedAt") FROM stdin;
2	2	1	4	2026-08-12 15:42:46.921	2026-08-12 15:42:46.921
1	1	1	2	2026-08-12 15:33:04.588	2026-08-12 15:54:00.055
\.


--
-- Data for Name: Assignment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Assignment" (id, "baseId", "equipmentTypeId", "personnelName", quantity, "assignedBy", date) FROM stdin;
1	1	1	Soldier One	2	1	2026-08-12 15:54:00.045
\.


--
-- Data for Name: AuditLog; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."AuditLog" (id, "userId", action, details, "createdAt") FROM stdin;
1	1	PURCHASE	Purchased 10 items of equipment type 1 for base 1	2026-08-12 15:33:04.604
2	1	TRANSFER	Transferred 4 items of equipment type 1 from base 1 to base 2	2026-08-12 15:42:46.925
3	1	EXPENDITURE	Expended 2 items of equipment type 1	2026-08-12 15:52:45.622
4	1	ASSIGNMENT	Assigned 2 items to Soldier One	2026-08-12 15:54:00.057
\.


--
-- Data for Name: Base; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Base" (id, name, location, "createdAt") FROM stdin;
1	Fort Alpha	Location Alpha	2026-08-12 15:15:02.927
2	Fort Bravo	Location Bravo	2026-08-12 15:15:02.992
\.


--
-- Data for Name: EquipmentType; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."EquipmentType" (id, name, category, "createdAt") FROM stdin;
1	M4 Carbine	WEAPON	2026-08-12 15:15:03.003
2	Humvee	VEHICLE	2026-08-12 15:15:03.003
3	5.56mm Ammo	AMMUNITION	2026-08-12 15:15:03.003
\.


--
-- Data for Name: Expenditure; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Expenditure" (id, "baseId", "equipmentTypeId", quantity, date, "recordedBy") FROM stdin;
1	1	1	2	2026-08-12 15:52:45.608	1
\.


--
-- Data for Name: Purchase; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Purchase" (id, "baseId", "equipmentTypeId", quantity, date, "createdBy", "createdAt") FROM stdin;
1	1	1	10	2026-08-12 15:33:04.51	1	2026-08-12 15:33:04.51
\.


--
-- Data for Name: Transfer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Transfer" (id, "sourceBaseId", "destinationBaseId", "equipmentTypeId", quantity, status, "timestamp", "initiatedBy") FROM stdin;
1	1	2	1	4	COMPLETED	2026-08-12 15:42:46.882	1
\.


--
-- Data for Name: User; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."User" (id, username, "passwordHash", role, "baseId", "createdAt") FROM stdin;
1	admin_user	$2b$10$L8BKXxj6OQfKvOosX9pjNOBHQeALHBPFrZ5dWf5GP.JKjRhnIe/v2	ADMIN	\N	2026-08-12 15:15:03.268
2	commander_alpha	$2b$10$m2Hgg07Cmz00qXunS.p0x.RJKqFchDE1ExBCz2iZPx.M2Ag7vmUKO	BASE_COMMANDER	1	2026-08-12 15:15:03.268
3	logistics_officer	$2b$10$xAXL6tV0X8gKVxOHIpNG.eqpgs/VPBdmyfjEJsLE6Dklds9pgIDDO	LOGISTICS_OFFICER	1	2026-08-12 15:15:03.268
\.


--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
b8f434f0-e182-46c7-9062-900c7dcde6de	28038a167bf8e79a1f2d72f29170e7ae5bd0c646266dfa01a2f8100c62fe70c4	2026-08-12 20:21:11.339095+05:30	20260812145111_init	\N	\N	2026-08-12 20:21:11.178779+05:30	1
\.


--
-- Name: Asset_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Asset_id_seq"', 2, true);


--
-- Name: Assignment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Assignment_id_seq"', 1, true);


--
-- Name: AuditLog_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."AuditLog_id_seq"', 4, true);


--
-- Name: Base_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Base_id_seq"', 2, true);


--
-- Name: EquipmentType_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."EquipmentType_id_seq"', 3, true);


--
-- Name: Expenditure_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Expenditure_id_seq"', 1, true);


--
-- Name: Purchase_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Purchase_id_seq"', 1, true);


--
-- Name: Transfer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."Transfer_id_seq"', 1, true);


--
-- Name: User_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."User_id_seq"', 3, true);


--
-- Name: Asset Asset_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Asset"
    ADD CONSTRAINT "Asset_pkey" PRIMARY KEY (id);


--
-- Name: Assignment Assignment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Assignment"
    ADD CONSTRAINT "Assignment_pkey" PRIMARY KEY (id);


--
-- Name: AuditLog AuditLog_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AuditLog"
    ADD CONSTRAINT "AuditLog_pkey" PRIMARY KEY (id);


--
-- Name: Base Base_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Base"
    ADD CONSTRAINT "Base_pkey" PRIMARY KEY (id);


--
-- Name: EquipmentType EquipmentType_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."EquipmentType"
    ADD CONSTRAINT "EquipmentType_pkey" PRIMARY KEY (id);


--
-- Name: Expenditure Expenditure_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Expenditure"
    ADD CONSTRAINT "Expenditure_pkey" PRIMARY KEY (id);


--
-- Name: Purchase Purchase_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Purchase"
    ADD CONSTRAINT "Purchase_pkey" PRIMARY KEY (id);


--
-- Name: Transfer Transfer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Transfer"
    ADD CONSTRAINT "Transfer_pkey" PRIMARY KEY (id);


--
-- Name: User User_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_pkey" PRIMARY KEY (id);


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: Asset_baseId_equipmentTypeId_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "Asset_baseId_equipmentTypeId_key" ON public."Asset" USING btree ("baseId", "equipmentTypeId");


--
-- Name: Asset_baseId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Asset_baseId_idx" ON public."Asset" USING btree ("baseId");


--
-- Name: Asset_equipmentTypeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Asset_equipmentTypeId_idx" ON public."Asset" USING btree ("equipmentTypeId");


--
-- Name: Assignment_baseId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Assignment_baseId_idx" ON public."Assignment" USING btree ("baseId");


--
-- Name: Assignment_date_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Assignment_date_idx" ON public."Assignment" USING btree (date);


--
-- Name: Assignment_equipmentTypeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Assignment_equipmentTypeId_idx" ON public."Assignment" USING btree ("equipmentTypeId");


--
-- Name: AuditLog_createdAt_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "AuditLog_createdAt_idx" ON public."AuditLog" USING btree ("createdAt");


--
-- Name: AuditLog_userId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "AuditLog_userId_idx" ON public."AuditLog" USING btree ("userId");


--
-- Name: Expenditure_baseId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Expenditure_baseId_idx" ON public."Expenditure" USING btree ("baseId");


--
-- Name: Expenditure_date_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Expenditure_date_idx" ON public."Expenditure" USING btree (date);


--
-- Name: Expenditure_equipmentTypeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Expenditure_equipmentTypeId_idx" ON public."Expenditure" USING btree ("equipmentTypeId");


--
-- Name: Purchase_baseId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Purchase_baseId_idx" ON public."Purchase" USING btree ("baseId");


--
-- Name: Purchase_createdAt_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Purchase_createdAt_idx" ON public."Purchase" USING btree ("createdAt");


--
-- Name: Purchase_equipmentTypeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Purchase_equipmentTypeId_idx" ON public."Purchase" USING btree ("equipmentTypeId");


--
-- Name: Transfer_destinationBaseId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Transfer_destinationBaseId_idx" ON public."Transfer" USING btree ("destinationBaseId");


--
-- Name: Transfer_equipmentTypeId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Transfer_equipmentTypeId_idx" ON public."Transfer" USING btree ("equipmentTypeId");


--
-- Name: Transfer_sourceBaseId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Transfer_sourceBaseId_idx" ON public."Transfer" USING btree ("sourceBaseId");


--
-- Name: Transfer_timestamp_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "Transfer_timestamp_idx" ON public."Transfer" USING btree ("timestamp");


--
-- Name: User_baseId_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "User_baseId_idx" ON public."User" USING btree ("baseId");


--
-- Name: User_username_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX "User_username_key" ON public."User" USING btree (username);


--
-- Name: Asset Asset_baseId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Asset"
    ADD CONSTRAINT "Asset_baseId_fkey" FOREIGN KEY ("baseId") REFERENCES public."Base"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Asset Asset_equipmentTypeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Asset"
    ADD CONSTRAINT "Asset_equipmentTypeId_fkey" FOREIGN KEY ("equipmentTypeId") REFERENCES public."EquipmentType"(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: Assignment Assignment_assignedBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Assignment"
    ADD CONSTRAINT "Assignment_assignedBy_fkey" FOREIGN KEY ("assignedBy") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Assignment Assignment_baseId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Assignment"
    ADD CONSTRAINT "Assignment_baseId_fkey" FOREIGN KEY ("baseId") REFERENCES public."Base"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Assignment Assignment_equipmentTypeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Assignment"
    ADD CONSTRAINT "Assignment_equipmentTypeId_fkey" FOREIGN KEY ("equipmentTypeId") REFERENCES public."EquipmentType"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: AuditLog AuditLog_userId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AuditLog"
    ADD CONSTRAINT "AuditLog_userId_fkey" FOREIGN KEY ("userId") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: Expenditure Expenditure_baseId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Expenditure"
    ADD CONSTRAINT "Expenditure_baseId_fkey" FOREIGN KEY ("baseId") REFERENCES public."Base"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Expenditure Expenditure_equipmentTypeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Expenditure"
    ADD CONSTRAINT "Expenditure_equipmentTypeId_fkey" FOREIGN KEY ("equipmentTypeId") REFERENCES public."EquipmentType"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Expenditure Expenditure_recordedBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Expenditure"
    ADD CONSTRAINT "Expenditure_recordedBy_fkey" FOREIGN KEY ("recordedBy") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Purchase Purchase_baseId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Purchase"
    ADD CONSTRAINT "Purchase_baseId_fkey" FOREIGN KEY ("baseId") REFERENCES public."Base"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Purchase Purchase_createdBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Purchase"
    ADD CONSTRAINT "Purchase_createdBy_fkey" FOREIGN KEY ("createdBy") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Purchase Purchase_equipmentTypeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Purchase"
    ADD CONSTRAINT "Purchase_equipmentTypeId_fkey" FOREIGN KEY ("equipmentTypeId") REFERENCES public."EquipmentType"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Transfer Transfer_destinationBaseId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Transfer"
    ADD CONSTRAINT "Transfer_destinationBaseId_fkey" FOREIGN KEY ("destinationBaseId") REFERENCES public."Base"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Transfer Transfer_equipmentTypeId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Transfer"
    ADD CONSTRAINT "Transfer_equipmentTypeId_fkey" FOREIGN KEY ("equipmentTypeId") REFERENCES public."EquipmentType"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Transfer Transfer_initiatedBy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Transfer"
    ADD CONSTRAINT "Transfer_initiatedBy_fkey" FOREIGN KEY ("initiatedBy") REFERENCES public."User"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: Transfer Transfer_sourceBaseId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Transfer"
    ADD CONSTRAINT "Transfer_sourceBaseId_fkey" FOREIGN KEY ("sourceBaseId") REFERENCES public."Base"(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: User User_baseId_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."User"
    ADD CONSTRAINT "User_baseId_fkey" FOREIGN KEY ("baseId") REFERENCES public."Base"(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--

\unrestrict BejzIFYprxTk2g6quDeI5VtaShcexNPO6fhApBejRfUdV4YeUWNJDCuxWLfs8tU

