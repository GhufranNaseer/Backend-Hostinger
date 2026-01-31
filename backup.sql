--
-- PostgreSQL database dump
--

\restrict 56k4EhJKr5jRIrgQdv7Dg5NGw4sGKCmfR9xh1ItJgvLcOjHRudtmgIxNkCrO5uL

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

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
-- Name: Role; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public."Role" AS ENUM (
    'ADMIN',
    'DEPARTMENT_USER'
);


ALTER TYPE public."Role" OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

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
-- Name: assignments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.assignments (
    id text NOT NULL,
    task_id text NOT NULL,
    user_id text,
    department_id text,
    assigned_by text NOT NULL,
    assigned_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.assignments OWNER TO postgres;

--
-- Name: departments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.departments (
    id text NOT NULL,
    name text NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.departments OWNER TO postgres;

--
-- Name: events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.events (
    id text NOT NULL,
    name text NOT NULL,
    description text,
    event_date timestamp(3) without time zone NOT NULL,
    created_by text NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.events OWNER TO postgres;

--
-- Name: tasks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tasks (
    id text NOT NULL,
    event_id text NOT NULL,
    s_no integer NOT NULL,
    task_name text NOT NULL,
    description text NOT NULL,
    department_name text NOT NULL,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.tasks OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id text NOT NULL,
    email text NOT NULL,
    password_hash text NOT NULL,
    name text NOT NULL,
    role public."Role" DEFAULT 'DEPARTMENT_USER'::public."Role" NOT NULL,
    department_id text,
    created_at timestamp(3) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp(3) without time zone NOT NULL
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
5a61a0d3-7456-4c09-aa6e-e9140ed2518e	de44918e08b8b221932f7a1c86076a585ecbc0c3a123694a8673d3c02d2d2890	2026-01-29 17:58:18.286179+05	20260126175718_init	\N	\N	2026-01-29 17:58:18.265855+05	1
1a80e924-60ab-4432-8b33-c4d51c319610	a2f3b215b140a515c9f533209da7bd1a4e143fa4bd10924c047106328364b8a6	2026-01-29 17:58:18.933642+05	20260129125818_init	\N	\N	2026-01-29 17:58:18.92848+05	1
\.


--
-- Data for Name: assignments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.assignments (id, task_id, user_id, department_id, assigned_by, assigned_at) FROM stdin;
32137727-8b67-42a5-8e23-9cf889d2da64	1337d1b2-0735-4c9a-8245-69f35d1581a1	\N	18977510-1ef0-4d5f-8653-0073034c3761	0bd3348e-43a9-4497-b092-44b1c230ec0a	2026-01-29 13:05:24.145
d4b46384-788e-479e-8da5-497c687aaf97	1337d1b2-0735-4c9a-8245-69f35d1581a1	6e5b85d0-7060-4182-8bbd-f0bd65bf9957	\N	0bd3348e-43a9-4497-b092-44b1c230ec0a	2026-01-29 13:06:21.329
ee79736a-3630-46b7-b664-cebf68f8ac61	5db3790e-5238-4f52-945a-8cd7eef62df2	6e5b85d0-7060-4182-8bbd-f0bd65bf9957	\N	0bd3348e-43a9-4497-b092-44b1c230ec0a	2026-01-29 13:06:44.194
6b69d7f3-5f25-4a65-a4c5-2035d109bcbc	a1c98a99-f6f5-40b0-ae32-5943dbd13f95	\N	d7c5b1df-7693-41a4-9026-76d9f0181066	0bd3348e-43a9-4497-b092-44b1c230ec0a	2026-01-29 13:46:56.425
7f5b198f-f259-4ad5-a649-dc50766bfb61	6d9586a3-3712-4b23-9866-d1ad4c452f3b	\N	01a1472a-32c4-44e8-8ca4-fff4f0066140	0bd3348e-43a9-4497-b092-44b1c230ec0a	2026-01-29 14:24:08.109
\.


--
-- Data for Name: departments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.departments (id, name, created_at) FROM stdin;
18977510-1ef0-4d5f-8653-0073034c3761	Technical	2026-01-29 12:58:27.865
b10ed0d9-c69d-4637-9b28-b990bf3c9ea6	Logistics	2026-01-29 12:58:27.872
d7c5b1df-7693-41a4-9026-76d9f0181066	Operations	2026-01-29 12:58:27.874
01a1472a-32c4-44e8-8ca4-fff4f0066140	HR	2026-01-29 18:34:26.303
\.


--
-- Data for Name: events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.events (id, name, description, event_date, created_by, created_at, updated_at) FROM stdin;
649326a8-b1cb-4299-b81b-929787044a80	IDEAS	Exhibition	2026-02-18 00:00:00	0bd3348e-43a9-4497-b092-44b1c230ec0a	2026-01-29 13:01:56.653	2026-01-29 13:01:56.653
\.


--
-- Data for Name: tasks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tasks (id, event_id, s_no, task_name, description, department_name, created_at) FROM stdin;
a1c98a99-f6f5-40b0-ae32-5943dbd13f95	649326a8-b1cb-4299-b81b-929787044a80	1	Stall Design Approval	Final stall design approval from client	Design	2026-01-29 13:02:53.853
6d9586a3-3712-4b23-9866-d1ad4c452f3b	649326a8-b1cb-4299-b81b-929787044a80	2	Venue Booking Confirmation	Confirm venue booking and payment	Operations	2026-01-29 13:02:53.853
4c484f20-2892-404c-9b4e-047d580b911a	649326a8-b1cb-4299-b81b-929787044a80	3	Electrical Layout Planning	Prepare electrical layout for exhibition hall	Technical	2026-01-29 13:02:53.853
a93ae9a1-9d66-48e8-a302-0cf9e61abdd3	649326a8-b1cb-4299-b81b-929787044a80	4	Printing of Banners	Print event banners and flex material	Marketing	2026-01-29 13:02:53.853
fa6867d7-1508-49e6-805f-519605a673e3	649326a8-b1cb-4299-b81b-929787044a80	5	Vendor Coordination	Coordinate with fabrication vendors	Procurement	2026-01-29 13:02:53.853
1337d1b2-0735-4c9a-8245-69f35d1581a1	649326a8-b1cb-4299-b81b-929787044a80	6	Internet Setup	Arrange internet and networking at venue	IT	2026-01-29 13:02:53.853
5db3790e-5238-4f52-945a-8cd7eef62df2	649326a8-b1cb-4299-b81b-929787044a80	7	Sound System Arrangement	Setup speakers and microphones	Technical	2026-01-29 13:02:53.853
b8d3b4e6-65b1-4b67-b309-e2e6efbe03d2	649326a8-b1cb-4299-b81b-929787044a80	8	Registration Desk Setup	Setup registration counters and staff	Operations	2026-01-29 13:02:53.853
6d1ddb5e-d3a3-4f51-961c-c2126ebd1a97	649326a8-b1cb-4299-b81b-929787044a80	9	Security Arrangement	Arrange security guards for event	Administration	2026-01-29 13:02:53.853
89eccec3-3e41-4696-82e9-cae7495e42d3	649326a8-b1cb-4299-b81b-929787044a80	10	Event Day Reporting	Prepare event day execution report	Management	2026-01-29 13:02:53.853
78e816c7-2214-4f3b-bd96-c3e121b118ef	649326a8-b1cb-4299-b81b-929787044a80	1	Stall Design Approval	Final stall design approval from client	Design	2026-01-29 15:12:43.136
72e63379-4db1-4c69-ae0a-d5a3283ef7a1	649326a8-b1cb-4299-b81b-929787044a80	2	Venue Booking Confirmation	Confirm venue booking and payment	Operations	2026-01-29 15:12:43.136
1eecd9b7-d3e1-4b1f-abfa-25b8e566902e	649326a8-b1cb-4299-b81b-929787044a80	3	Electrical Layout Planning	Prepare electrical layout for exhibition hall	Technical	2026-01-29 15:12:43.136
d670fad0-1a4a-4dcc-a5f8-92f3e72a7b43	649326a8-b1cb-4299-b81b-929787044a80	4	Printing of Banners	Print event banners and flex material	Marketing	2026-01-29 15:12:43.136
8d168301-ce37-498f-8a27-e93b43680ce0	649326a8-b1cb-4299-b81b-929787044a80	5	Vendor Coordination	Coordinate with fabrication vendors	Procurement	2026-01-29 15:12:43.136
dbedc7bb-afe9-43b6-b186-78b804c8390c	649326a8-b1cb-4299-b81b-929787044a80	6	Internet Setup	Arrange internet and networking at venue	IT	2026-01-29 15:12:43.136
62261634-0722-4c5b-9896-a986d1bf6a55	649326a8-b1cb-4299-b81b-929787044a80	7	Sound System Arrangement	Setup speakers and microphones	Technical	2026-01-29 15:12:43.136
49e218f4-3e32-426e-914a-4b973f21a9a8	649326a8-b1cb-4299-b81b-929787044a80	8	Registration Desk Setup	Setup registration counters and staff	Operations	2026-01-29 15:12:43.136
b11fcfbf-9828-4c20-8d8d-0fe0ffc39074	649326a8-b1cb-4299-b81b-929787044a80	9	Security Arrangement	Arrange security guards for event	Administration	2026-01-29 15:12:43.136
f1630e0c-e916-4b0d-b3fa-991d8ac26e4e	649326a8-b1cb-4299-b81b-929787044a80	10	Event Day Reporting	Prepare event day execution report	Management	2026-01-29 15:12:43.136
ff3c7d0e-01a2-43fe-8dee-3133fa7d2fb8	649326a8-b1cb-4299-b81b-929787044a80	1	Stall Design Approval	Final stall design approval from client	Design	2026-01-29 15:13:54.063
e4a30b86-b1fd-410e-8da0-830e12d3ea00	649326a8-b1cb-4299-b81b-929787044a80	2	Venue Booking Confirmation	Confirm venue booking and payment	Operations	2026-01-29 15:13:54.063
0bfbef65-ad88-4f87-afde-fd30f499aa68	649326a8-b1cb-4299-b81b-929787044a80	3	Electrical Layout Planning	Prepare electrical layout for exhibition hall	Technical	2026-01-29 15:13:54.063
3afac8ae-6079-4f07-b1c4-6ec73ef07b4e	649326a8-b1cb-4299-b81b-929787044a80	4	Printing of Banners	Print event banners and flex material	Marketing	2026-01-29 15:13:54.063
a9373d6c-f59e-4472-af98-1c363a784840	649326a8-b1cb-4299-b81b-929787044a80	5	Vendor Coordination	Coordinate with fabrication vendors	Procurement	2026-01-29 15:13:54.063
df809cf8-cadc-46dc-bf69-fba89de3725a	649326a8-b1cb-4299-b81b-929787044a80	6	Internet Setup	Arrange internet and networking at venue	IT	2026-01-29 15:13:54.063
da2a225b-0a9e-4a9d-b7d5-b4d724496eb8	649326a8-b1cb-4299-b81b-929787044a80	7	Sound System Arrangement	Setup speakers and microphones	Technical	2026-01-29 15:13:54.063
cb7b0d96-be15-445d-aab6-1c5bc9535951	649326a8-b1cb-4299-b81b-929787044a80	8	Registration Desk Setup	Setup registration counters and staff	Operations	2026-01-29 15:13:54.063
1f4316c3-47e6-4027-b587-1eee7fa9ea15	649326a8-b1cb-4299-b81b-929787044a80	9	Security Arrangement	Arrange security guards for event	Administration	2026-01-29 15:13:54.063
b77c0428-1af8-474b-b015-201ccf579df0	649326a8-b1cb-4299-b81b-929787044a80	10	Event Day Reporting	Prepare event day execution report	Management	2026-01-29 15:13:54.063
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, email, password_hash, name, role, department_id, created_at, updated_at) FROM stdin;
0bd3348e-43a9-4497-b092-44b1c230ec0a	admin@badarexpo.com	$2a$10$/C5aRgxCQGub54SgF6XXH.sH5NoQm4v2e26v/KYx6GFDoegOoqCg2	Admin User	ADMIN	\N	2026-01-29 12:58:27.957	2026-01-29 12:58:27.957
6e5b85d0-7060-4182-8bbd-f0bd65bf9957	tech@badarexpo.com	$2a$10$k6KoZf5x6bPnUIP6wAcLeOXty/XiXYVqYofdJ/4HhbFL8qn/lmGHC	Technical Department User	DEPARTMENT_USER	18977510-1ef0-4d5f-8653-0073034c3761	2026-01-29 12:58:28.037	2026-01-29 12:58:28.037
bccc86da-39fc-440a-b3fe-9f8147e558df	logistics@badarexpo.com	$2a$10$t5ZG3ZoQF80C2fP72fzahuhUIBasUAJ8/.4XqXgcKpngztmBYhcUa	Logistics Department User	DEPARTMENT_USER	b10ed0d9-c69d-4637-9b28-b990bf3c9ea6	2026-01-29 12:58:28.111	2026-01-29 12:58:28.111
e07eefd8-8e70-42d4-8825-268f123b2a3c	operations@badarexpo.com	$2a$10$ygmdEF/ZdR8Ky2vYXl/DDe1V8EEwJkflTuxb0Nt1QbDGBvYpTkzhG	Operations Department User	DEPARTMENT_USER	d7c5b1df-7693-41a4-9026-76d9f0181066	2026-01-29 12:58:28.184	2026-01-29 12:58:28.184
0fcd50ba-961e-432d-888b-873bae48ae09	hr@badarexpo.com	$2b$12$36KiYINnN7I9mlHAwKFBGuwvatP7Ho6uvQRRNZupwKt5spE.UA5jW	HR	DEPARTMENT_USER	01a1472a-32c4-44e8-8ca4-fff4f0066140	2026-01-29 19:14:49.924	2026-01-29 19:14:49.924
e132be06-f6cb-4e7f-9338-4a74fe855c60	HR@badarexpo.com	$2a$10$GrxAa8vGTFYqVrSsbHZOKemseFTT27FqpLTlxDpCL83.zMqx2lvSa	HR Department User	DEPARTMENT_USER	01a1472a-32c4-44e8-8ca4-fff4f0066140	2026-01-29 18:38:49.426	2026-01-29 18:38:49.426
\.


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: assignments assignments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assignments
    ADD CONSTRAINT assignments_pkey PRIMARY KEY (id);


--
-- Name: departments departments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_pkey PRIMARY KEY (id);


--
-- Name: events events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events
    ADD CONSTRAINT events_pkey PRIMARY KEY (id);


--
-- Name: tasks tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: assignments_department_id_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX assignments_department_id_idx ON public.assignments USING btree (department_id);


--
-- Name: assignments_task_id_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX assignments_task_id_idx ON public.assignments USING btree (task_id);


--
-- Name: assignments_user_id_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX assignments_user_id_idx ON public.assignments USING btree (user_id);


--
-- Name: departments_name_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX departments_name_key ON public.departments USING btree (name);


--
-- Name: tasks_event_id_idx; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX tasks_event_id_idx ON public.tasks USING btree (event_id);


--
-- Name: users_email_key; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX users_email_key ON public.users USING btree (email);


--
-- Name: assignments assignments_assigned_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assignments
    ADD CONSTRAINT assignments_assigned_by_fkey FOREIGN KEY (assigned_by) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: assignments assignments_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assignments
    ADD CONSTRAINT assignments_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: assignments assignments_task_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assignments
    ADD CONSTRAINT assignments_task_id_fkey FOREIGN KEY (task_id) REFERENCES public.tasks(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: assignments assignments_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assignments
    ADD CONSTRAINT assignments_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: events events_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events
    ADD CONSTRAINT events_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.users(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: tasks tasks_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.events(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: users users_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--

\unrestrict 56k4EhJKr5jRIrgQdv7Dg5NGw4sGKCmfR9xh1ItJgvLcOjHRudtmgIxNkCrO5uL

