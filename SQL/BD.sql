--
-- PostgreSQL database dump
--

\restrict hGDbDxI3D1bUrdrOUkytFYUbMgpoxCZ5VCbOAt0mpanUNLWXxU4CXf86unWsedx

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

-- Started on 2026-05-31 14:05:41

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
-- TOC entry 2 (class 3079 OID 16491)
-- Name: unaccent; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS unaccent WITH SCHEMA public;


--
-- TOC entry 5054 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION unaccent; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION unaccent IS 'text search dictionary that removes accents';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 244 (class 1259 OID 16733)
-- Name: configuracion_web; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.configuracion_web (
    id_config integer NOT NULL,
    clave_config character varying(50) NOT NULL,
    valor_config text
);


ALTER TABLE public.configuracion_web OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 16732)
-- Name: configuracion_web_id_config_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.configuracion_web_id_config_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.configuracion_web_id_config_seq OWNER TO postgres;

--
-- TOC entry 5055 (class 0 OID 0)
-- Dependencies: 243
-- Name: configuracion_web_id_config_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.configuracion_web_id_config_seq OWNED BY public.configuracion_web.id_config;


--
-- TOC entry 233 (class 1259 OID 16608)
-- Name: control_academico; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.control_academico (
    id_control integer NOT NULL,
    id_matricula integer NOT NULL,
    fecha_clase date DEFAULT CURRENT_DATE NOT NULL,
    asistio boolean DEFAULT true NOT NULL,
    nota_evaluacion numeric(5,2),
    comentarios_profesor text
);


ALTER TABLE public.control_academico OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 16607)
-- Name: control_academico_id_control_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.control_academico_id_control_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.control_academico_id_control_seq OWNER TO postgres;

--
-- TOC entry 5056 (class 0 OID 0)
-- Dependencies: 232
-- Name: control_academico_id_control_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.control_academico_id_control_seq OWNED BY public.control_academico.id_control;


--
-- TOC entry 229 (class 1259 OID 16571)
-- Name: cursos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cursos (
    id_curso integer NOT NULL,
    nombre_curso character varying(100) NOT NULL,
    descripcion text,
    costo_estandar numeric(10,2) NOT NULL,
    estado_visibilidad boolean DEFAULT true,
    destacado_inicio boolean DEFAULT false
);


ALTER TABLE public.cursos OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 16570)
-- Name: cursos_id_curso_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.cursos_id_curso_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.cursos_id_curso_seq OWNER TO postgres;

--
-- TOC entry 5057 (class 0 OID 0)
-- Dependencies: 228
-- Name: cursos_id_curso_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.cursos_id_curso_seq OWNED BY public.cursos.id_curso;


--
-- TOC entry 221 (class 1259 OID 16499)
-- Name: departamentos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.departamentos (
    id_departamento integer NOT NULL,
    nombre character varying(255) NOT NULL,
    id bigint NOT NULL,
    encargado character varying(255),
    estado character varying(255),
    sede character varying(255)
);


ALTER TABLE public.departamentos OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16498)
-- Name: departamentos_id_departamento_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.departamentos_id_departamento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.departamentos_id_departamento_seq OWNER TO postgres;

--
-- TOC entry 5058 (class 0 OID 0)
-- Dependencies: 220
-- Name: departamentos_id_departamento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.departamentos_id_departamento_seq OWNED BY public.departamentos.id_departamento;


--
-- TOC entry 246 (class 1259 OID 16800)
-- Name: departamentos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.departamentos ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.departamentos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 237 (class 1259 OID 16646)
-- Name: eventos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.eventos (
    id_evento integer NOT NULL,
    nombre_evento character varying(150) NOT NULL,
    fecha_evento date NOT NULL,
    lugar character varying(255) NOT NULL,
    id_departamento integer NOT NULL,
    presupuesto_estimado numeric(10,2) NOT NULL,
    id bigint NOT NULL,
    estado_proyecto character varying(255),
    modelos_requeridas character varying(255),
    nombre_cliente character varying(255) NOT NULL,
    presupuesto double precision
);


ALTER TABLE public.eventos OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 16645)
-- Name: eventos_id_evento_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.eventos_id_evento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.eventos_id_evento_seq OWNER TO postgres;

--
-- TOC entry 5059 (class 0 OID 0)
-- Dependencies: 236
-- Name: eventos_id_evento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.eventos_id_evento_seq OWNED BY public.eventos.id_evento;


--
-- TOC entry 247 (class 1259 OID 16812)
-- Name: eventos_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.eventos ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.eventos_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 242 (class 1259 OID 16703)
-- Name: finanzas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.finanzas (
    id_transaccion integer NOT NULL,
    tipo_transaccion character varying(10) NOT NULL,
    monto double precision NOT NULL,
    descripcion character varying(255) NOT NULL,
    fecha_registro timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    categoria character varying(50) NOT NULL,
    id_departamento integer NOT NULL,
    id_usuario_registra integer NOT NULL,
    id_matricula_referencia integer,
    id bigint NOT NULL,
    fecha date,
    tipo character varying(255) NOT NULL
);


ALTER TABLE public.finanzas OWNER TO postgres;

--
-- TOC entry 248 (class 1259 OID 16822)
-- Name: finanzas_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.finanzas ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.finanzas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 241 (class 1259 OID 16702)
-- Name: finanzas_id_transaccion_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.finanzas_id_transaccion_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.finanzas_id_transaccion_seq OWNER TO postgres;

--
-- TOC entry 5060 (class 0 OID 0)
-- Dependencies: 241
-- Name: finanzas_id_transaccion_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.finanzas_id_transaccion_seq OWNED BY public.finanzas.id_transaccion;


--
-- TOC entry 235 (class 1259 OID 16628)
-- Name: fotos_portafolio; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fotos_portafolio (
    id_foto integer NOT NULL,
    id_usuario_modelo integer NOT NULL,
    url_foto character varying(255) NOT NULL,
    es_foto_perfil boolean DEFAULT false,
    estado_aprobacion character varying(20) DEFAULT 'PENDIENTE'::character varying,
    fecha_subida timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.fotos_portafolio OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 16627)
-- Name: fotos_portafolio_id_foto_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.fotos_portafolio_id_foto_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.fotos_portafolio_id_foto_seq OWNER TO postgres;

--
-- TOC entry 5061 (class 0 OID 0)
-- Dependencies: 234
-- Name: fotos_portafolio_id_foto_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.fotos_portafolio_id_foto_seq OWNED BY public.fotos_portafolio.id_foto;


--
-- TOC entry 231 (class 1259 OID 16585)
-- Name: matriculas_cursos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.matriculas_cursos (
    id_matricula integer NOT NULL,
    id_usuario_modelo integer NOT NULL,
    id_curso integer NOT NULL,
    monto_mensualidad_pactado numeric(10,2) NOT NULL,
    fecha_inscripcion date DEFAULT CURRENT_DATE,
    estado_materia character varying(30) DEFAULT 'Cursando'::character varying
);


ALTER TABLE public.matriculas_cursos OWNER TO postgres;

--
-- TOC entry 230 (class 1259 OID 16584)
-- Name: matriculas_cursos_id_matricula_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.matriculas_cursos_id_matricula_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.matriculas_cursos_id_matricula_seq OWNER TO postgres;

--
-- TOC entry 5062 (class 0 OID 0)
-- Dependencies: 230
-- Name: matriculas_cursos_id_matricula_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.matriculas_cursos_id_matricula_seq OWNED BY public.matriculas_cursos.id_matricula;


--
-- TOC entry 238 (class 1259 OID 16663)
-- Name: modelos_eventos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.modelos_eventos (
    id_evento integer NOT NULL,
    id_usuario_modelo integer NOT NULL
);


ALTER TABLE public.modelos_eventos OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16549)
-- Name: modelos_perfiles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.modelos_perfiles (
    id_modelo_perfil integer NOT NULL,
    id_usuario integer NOT NULL,
    fecha_nacimiento date NOT NULL,
    telefono character varying(20),
    estatura numeric(4,2) NOT NULL,
    busto integer,
    cintura integer,
    cadera integer,
    color_ojos character varying(30),
    color_cabello character varying(30),
    habilidades text,
    estado_inscripcion character varying(20) DEFAULT 'PENDIENTE'::character varying,
    mostrar_en_web boolean DEFAULT false
);


ALTER TABLE public.modelos_perfiles OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 16548)
-- Name: modelos_perfiles_id_modelo_perfil_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.modelos_perfiles_id_modelo_perfil_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.modelos_perfiles_id_modelo_perfil_seq OWNER TO postgres;

--
-- TOC entry 5063 (class 0 OID 0)
-- Dependencies: 226
-- Name: modelos_perfiles_id_modelo_perfil_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.modelos_perfiles_id_modelo_perfil_seq OWNED BY public.modelos_perfiles.id_modelo_perfil;


--
-- TOC entry 223 (class 1259 OID 16510)
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    id_rol integer NOT NULL,
    nombre_rol character varying(30) NOT NULL
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16509)
-- Name: roles_id_rol_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.roles_id_rol_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_id_rol_seq OWNER TO postgres;

--
-- TOC entry 5064 (class 0 OID 0)
-- Dependencies: 222
-- Name: roles_id_rol_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.roles_id_rol_seq OWNED BY public.roles.id_rol;


--
-- TOC entry 240 (class 1259 OID 16681)
-- Name: solicitudes_externas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.solicitudes_externas (
    id_solicitud integer NOT NULL,
    tipo_solicitud character varying(30) NOT NULL,
    nombre_contacto character varying(150) NOT NULL,
    correo_contacto character varying(100) NOT NULL,
    telefono_contacto character varying(20) NOT NULL,
    datos_json jsonb NOT NULL,
    fecha_cita_programada timestamp without time zone,
    id_departamento_cita integer,
    estado_solicitud character varying(20) DEFAULT 'PENDIENTE'::character varying,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.solicitudes_externas OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 16680)
-- Name: solicitudes_externas_id_solicitud_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.solicitudes_externas_id_solicitud_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.solicitudes_externas_id_solicitud_seq OWNER TO postgres;

--
-- TOC entry 5065 (class 0 OID 0)
-- Dependencies: 239
-- Name: solicitudes_externas_id_solicitud_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.solicitudes_externas_id_solicitud_seq OWNED BY public.solicitudes_externas.id_solicitud;


--
-- TOC entry 225 (class 1259 OID 16521)
-- Name: usuarios; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usuarios (
    id_usuario bigint NOT NULL,
    nombre_completo character varying(255) NOT NULL,
    correo_usuario character varying(255) NOT NULL,
    password_encriptada character varying(255) NOT NULL,
    id_rol integer NOT NULL,
    id_departamento integer,
    estado_usuario character varying(255) DEFAULT 'Activo'::character varying,
    fecha_creacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    id bigint NOT NULL,
    estado character varying(255)
);


ALTER TABLE public.usuarios OWNER TO postgres;

--
-- TOC entry 245 (class 1259 OID 16791)
-- Name: usuarios_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.usuarios ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.usuarios_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 224 (class 1259 OID 16520)
-- Name: usuarios_id_usuario_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.usuarios_id_usuario_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.usuarios_id_usuario_seq OWNER TO postgres;

--
-- TOC entry 5066 (class 0 OID 0)
-- Dependencies: 224
-- Name: usuarios_id_usuario_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.usuarios_id_usuario_seq OWNED BY public.usuarios.id_usuario;


--
-- TOC entry 4822 (class 2604 OID 16736)
-- Name: configuracion_web id_config; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.configuracion_web ALTER COLUMN id_config SET DEFAULT nextval('public.configuracion_web_id_config_seq'::regclass);


--
-- TOC entry 4809 (class 2604 OID 16611)
-- Name: control_academico id_control; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.control_academico ALTER COLUMN id_control SET DEFAULT nextval('public.control_academico_id_control_seq'::regclass);


--
-- TOC entry 4803 (class 2604 OID 16574)
-- Name: cursos id_curso; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cursos ALTER COLUMN id_curso SET DEFAULT nextval('public.cursos_id_curso_seq'::regclass);


--
-- TOC entry 4795 (class 2604 OID 16502)
-- Name: departamentos id_departamento; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departamentos ALTER COLUMN id_departamento SET DEFAULT nextval('public.departamentos_id_departamento_seq'::regclass);


--
-- TOC entry 4816 (class 2604 OID 16649)
-- Name: eventos id_evento; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventos ALTER COLUMN id_evento SET DEFAULT nextval('public.eventos_id_evento_seq'::regclass);


--
-- TOC entry 4820 (class 2604 OID 16706)
-- Name: finanzas id_transaccion; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.finanzas ALTER COLUMN id_transaccion SET DEFAULT nextval('public.finanzas_id_transaccion_seq'::regclass);


--
-- TOC entry 4812 (class 2604 OID 16631)
-- Name: fotos_portafolio id_foto; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fotos_portafolio ALTER COLUMN id_foto SET DEFAULT nextval('public.fotos_portafolio_id_foto_seq'::regclass);


--
-- TOC entry 4806 (class 2604 OID 16588)
-- Name: matriculas_cursos id_matricula; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.matriculas_cursos ALTER COLUMN id_matricula SET DEFAULT nextval('public.matriculas_cursos_id_matricula_seq'::regclass);


--
-- TOC entry 4800 (class 2604 OID 16552)
-- Name: modelos_perfiles id_modelo_perfil; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modelos_perfiles ALTER COLUMN id_modelo_perfil SET DEFAULT nextval('public.modelos_perfiles_id_modelo_perfil_seq'::regclass);


--
-- TOC entry 4796 (class 2604 OID 16513)
-- Name: roles id_rol; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles ALTER COLUMN id_rol SET DEFAULT nextval('public.roles_id_rol_seq'::regclass);


--
-- TOC entry 4817 (class 2604 OID 16684)
-- Name: solicitudes_externas id_solicitud; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.solicitudes_externas ALTER COLUMN id_solicitud SET DEFAULT nextval('public.solicitudes_externas_id_solicitud_seq'::regclass);


--
-- TOC entry 4797 (class 2604 OID 16748)
-- Name: usuarios id_usuario; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios ALTER COLUMN id_usuario SET DEFAULT nextval('public.usuarios_id_usuario_seq'::regclass);


--
-- TOC entry 5044 (class 0 OID 16733)
-- Dependencies: 244
-- Data for Name: configuracion_web; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.configuracion_web (id_config, clave_config, valor_config) FROM stdin;
1	BANNER_ALERTAS_TEXTO	¡Inscripciones abiertas para el ciclo Otoño-Invierno 2026! Agenda tu audición.
2	BANNER_ALERTAS_ACTIVO	TRUE
\.


--
-- TOC entry 5033 (class 0 OID 16608)
-- Dependencies: 233
-- Data for Name: control_academico; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.control_academico (id_control, id_matricula, fecha_clase, asistio, nota_evaluacion, comentarios_profesor) FROM stdin;
\.


--
-- TOC entry 5029 (class 0 OID 16571)
-- Dependencies: 229
-- Data for Name: cursos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cursos (id_curso, nombre_curso, descripcion, costo_estandar, estado_visibilidad, destacado_inicio) FROM stdin;
\.


--
-- TOC entry 5021 (class 0 OID 16499)
-- Dependencies: 221
-- Data for Name: departamentos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.departamentos (id_departamento, nombre, id, encargado, estado, sede) FROM stdin;
5	Potosí	5	\N	Activo	\N
11	La Paz	11	null	Activo	null
\.


--
-- TOC entry 5037 (class 0 OID 16646)
-- Dependencies: 237
-- Data for Name: eventos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.eventos (id_evento, nombre_evento, fecha_evento, lugar, id_departamento, presupuesto_estimado, id, estado_proyecto, modelos_requeridas, nombre_cliente, presupuesto) FROM stdin;
\.


--
-- TOC entry 5042 (class 0 OID 16703)
-- Dependencies: 242
-- Data for Name: finanzas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.finanzas (id_transaccion, tipo_transaccion, monto, descripcion, fecha_registro, categoria, id_departamento, id_usuario_registra, id_matricula_referencia, id, fecha, tipo) FROM stdin;
\.


--
-- TOC entry 5035 (class 0 OID 16628)
-- Dependencies: 235
-- Data for Name: fotos_portafolio; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fotos_portafolio (id_foto, id_usuario_modelo, url_foto, es_foto_perfil, estado_aprobacion, fecha_subida) FROM stdin;
\.


--
-- TOC entry 5031 (class 0 OID 16585)
-- Dependencies: 231
-- Data for Name: matriculas_cursos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.matriculas_cursos (id_matricula, id_usuario_modelo, id_curso, monto_mensualidad_pactado, fecha_inscripcion, estado_materia) FROM stdin;
\.


--
-- TOC entry 5038 (class 0 OID 16663)
-- Dependencies: 238
-- Data for Name: modelos_eventos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.modelos_eventos (id_evento, id_usuario_modelo) FROM stdin;
\.


--
-- TOC entry 5027 (class 0 OID 16549)
-- Dependencies: 227
-- Data for Name: modelos_perfiles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.modelos_perfiles (id_modelo_perfil, id_usuario, fecha_nacimiento, telefono, estatura, busto, cintura, cadera, color_ojos, color_cabello, habilidades, estado_inscripcion, mostrar_en_web) FROM stdin;
\.


--
-- TOC entry 5023 (class 0 OID 16510)
-- Dependencies: 223
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.roles (id_rol, nombre_rol) FROM stdin;
1	DIRECTOR
2	CODIRECTOR
3	PROFESOR
4	MODELO
\.


--
-- TOC entry 5040 (class 0 OID 16681)
-- Dependencies: 240
-- Data for Name: solicitudes_externas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.solicitudes_externas (id_solicitud, tipo_solicitud, nombre_contacto, correo_contacto, telefono_contacto, datos_json, fecha_cita_programada, id_departamento_cita, estado_solicitud, fecha_creacion) FROM stdin;
\.


--
-- TOC entry 5025 (class 0 OID 16521)
-- Dependencies: 225
-- Data for Name: usuarios; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usuarios (id_usuario, nombre_completo, correo_usuario, password_encriptada, id_rol, id_departamento, estado_usuario, fecha_creacion, id, estado) FROM stdin;
3	Director General Gold	director@topmodels.bo	admin123_encriptado	1	\N	Activo	2026-05-22 16:58:16.529204	1	\N
4	Codirector Cochabamba	cbba@topmodels.bo	cbba123_encriptado	2	\N	Activo	2026-05-22 16:58:22.979984	2	\N
5	Coach Alejandro Paz	alejandro@topmodels.bo	coach123	2	\N	Activo	2026-05-22 16:58:31.771709	3	Activo
10	545	6544@topmodels.bo	123456	2	\N	Activo	2026-05-23 20:31:28.089752	7	Activo
11	luz belen quispe	77781456@topmodels.bo	123456	2	\N	Activo	2026-05-23 21:17:49.021137	8	Activo
\.


--
-- TOC entry 5067 (class 0 OID 0)
-- Dependencies: 243
-- Name: configuracion_web_id_config_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.configuracion_web_id_config_seq', 2, true);


--
-- TOC entry 5068 (class 0 OID 0)
-- Dependencies: 232
-- Name: control_academico_id_control_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.control_academico_id_control_seq', 1, false);


--
-- TOC entry 5069 (class 0 OID 0)
-- Dependencies: 228
-- Name: cursos_id_curso_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.cursos_id_curso_seq', 1, false);


--
-- TOC entry 5070 (class 0 OID 0)
-- Dependencies: 220
-- Name: departamentos_id_departamento_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.departamentos_id_departamento_seq', 11, true);


--
-- TOC entry 5071 (class 0 OID 0)
-- Dependencies: 246
-- Name: departamentos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.departamentos_id_seq', 11, true);


--
-- TOC entry 5072 (class 0 OID 0)
-- Dependencies: 236
-- Name: eventos_id_evento_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.eventos_id_evento_seq', 13, true);


--
-- TOC entry 5073 (class 0 OID 0)
-- Dependencies: 247
-- Name: eventos_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.eventos_id_seq', 13, true);


--
-- TOC entry 5074 (class 0 OID 0)
-- Dependencies: 248
-- Name: finanzas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.finanzas_id_seq', 44, true);


--
-- TOC entry 5075 (class 0 OID 0)
-- Dependencies: 241
-- Name: finanzas_id_transaccion_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.finanzas_id_transaccion_seq', 44, true);


--
-- TOC entry 5076 (class 0 OID 0)
-- Dependencies: 234
-- Name: fotos_portafolio_id_foto_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fotos_portafolio_id_foto_seq', 1, false);


--
-- TOC entry 5077 (class 0 OID 0)
-- Dependencies: 230
-- Name: matriculas_cursos_id_matricula_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.matriculas_cursos_id_matricula_seq', 1, false);


--
-- TOC entry 5078 (class 0 OID 0)
-- Dependencies: 226
-- Name: modelos_perfiles_id_modelo_perfil_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.modelos_perfiles_id_modelo_perfil_seq', 1, false);


--
-- TOC entry 5079 (class 0 OID 0)
-- Dependencies: 222
-- Name: roles_id_rol_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.roles_id_rol_seq', 4, true);


--
-- TOC entry 5080 (class 0 OID 0)
-- Dependencies: 239
-- Name: solicitudes_externas_id_solicitud_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.solicitudes_externas_id_solicitud_seq', 1, false);


--
-- TOC entry 5081 (class 0 OID 0)
-- Dependencies: 245
-- Name: usuarios_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuarios_id_seq', 8, true);


--
-- TOC entry 5082 (class 0 OID 0)
-- Dependencies: 224
-- Name: usuarios_id_usuario_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.usuarios_id_usuario_seq', 11, true);


--
-- TOC entry 4856 (class 2606 OID 16744)
-- Name: configuracion_web configuracion_web_clave_config_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.configuracion_web
    ADD CONSTRAINT configuracion_web_clave_config_key UNIQUE (clave_config);


--
-- TOC entry 4858 (class 2606 OID 16742)
-- Name: configuracion_web configuracion_web_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.configuracion_web
    ADD CONSTRAINT configuracion_web_pkey PRIMARY KEY (id_config);


--
-- TOC entry 4844 (class 2606 OID 16621)
-- Name: control_academico control_academico_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.control_academico
    ADD CONSTRAINT control_academico_pkey PRIMARY KEY (id_control);


--
-- TOC entry 4840 (class 2606 OID 16583)
-- Name: cursos cursos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cursos
    ADD CONSTRAINT cursos_pkey PRIMARY KEY (id_curso);


--
-- TOC entry 4824 (class 2606 OID 16810)
-- Name: departamentos departamentos_nombre_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departamentos
    ADD CONSTRAINT departamentos_nombre_key UNIQUE (nombre);


--
-- TOC entry 4826 (class 2606 OID 16506)
-- Name: departamentos departamentos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.departamentos
    ADD CONSTRAINT departamentos_pkey PRIMARY KEY (id_departamento);


--
-- TOC entry 4848 (class 2606 OID 16657)
-- Name: eventos eventos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventos
    ADD CONSTRAINT eventos_pkey PRIMARY KEY (id_evento);


--
-- TOC entry 4854 (class 2606 OID 16716)
-- Name: finanzas finanzas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.finanzas
    ADD CONSTRAINT finanzas_pkey PRIMARY KEY (id_transaccion);


--
-- TOC entry 4846 (class 2606 OID 16639)
-- Name: fotos_portafolio fotos_portafolio_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fotos_portafolio
    ADD CONSTRAINT fotos_portafolio_pkey PRIMARY KEY (id_foto);


--
-- TOC entry 4842 (class 2606 OID 16596)
-- Name: matriculas_cursos matriculas_cursos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.matriculas_cursos
    ADD CONSTRAINT matriculas_cursos_pkey PRIMARY KEY (id_matricula);


--
-- TOC entry 4850 (class 2606 OID 16669)
-- Name: modelos_eventos modelos_eventos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modelos_eventos
    ADD CONSTRAINT modelos_eventos_pkey PRIMARY KEY (id_evento, id_usuario_modelo);


--
-- TOC entry 4836 (class 2606 OID 16564)
-- Name: modelos_perfiles modelos_perfiles_id_usuario_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modelos_perfiles
    ADD CONSTRAINT modelos_perfiles_id_usuario_key UNIQUE (id_usuario);


--
-- TOC entry 4838 (class 2606 OID 16562)
-- Name: modelos_perfiles modelos_perfiles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modelos_perfiles
    ADD CONSTRAINT modelos_perfiles_pkey PRIMARY KEY (id_modelo_perfil);


--
-- TOC entry 4828 (class 2606 OID 16519)
-- Name: roles roles_nombre_rol_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_nombre_rol_key UNIQUE (nombre_rol);


--
-- TOC entry 4830 (class 2606 OID 16517)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id_rol);


--
-- TOC entry 4852 (class 2606 OID 16696)
-- Name: solicitudes_externas solicitudes_externas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.solicitudes_externas
    ADD CONSTRAINT solicitudes_externas_pkey PRIMARY KEY (id_solicitud);


--
-- TOC entry 4832 (class 2606 OID 16785)
-- Name: usuarios usuarios_correo_usuario_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_correo_usuario_key UNIQUE (correo_usuario);


--
-- TOC entry 4834 (class 2606 OID 16750)
-- Name: usuarios usuarios_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_pkey PRIMARY KEY (id_usuario);


--
-- TOC entry 4864 (class 2606 OID 16622)
-- Name: control_academico control_academico_id_matricula_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.control_academico
    ADD CONSTRAINT control_academico_id_matricula_fkey FOREIGN KEY (id_matricula) REFERENCES public.matriculas_cursos(id_matricula) ON DELETE CASCADE;


--
-- TOC entry 4866 (class 2606 OID 16658)
-- Name: eventos eventos_id_departamento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.eventos
    ADD CONSTRAINT eventos_id_departamento_fkey FOREIGN KEY (id_departamento) REFERENCES public.departamentos(id_departamento) ON DELETE RESTRICT;


--
-- TOC entry 4870 (class 2606 OID 16717)
-- Name: finanzas finanzas_id_departamento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.finanzas
    ADD CONSTRAINT finanzas_id_departamento_fkey FOREIGN KEY (id_departamento) REFERENCES public.departamentos(id_departamento) ON DELETE RESTRICT;


--
-- TOC entry 4871 (class 2606 OID 16727)
-- Name: finanzas finanzas_id_matricula_referencia_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.finanzas
    ADD CONSTRAINT finanzas_id_matricula_referencia_fkey FOREIGN KEY (id_matricula_referencia) REFERENCES public.matriculas_cursos(id_matricula) ON DELETE SET NULL;


--
-- TOC entry 4872 (class 2606 OID 16772)
-- Name: finanzas finanzas_id_usuario_registra_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.finanzas
    ADD CONSTRAINT finanzas_id_usuario_registra_fkey FOREIGN KEY (id_usuario_registra) REFERENCES public.usuarios(id_usuario) ON DELETE RESTRICT;


--
-- TOC entry 4865 (class 2606 OID 16762)
-- Name: fotos_portafolio fotos_portafolio_id_usuario_modelo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fotos_portafolio
    ADD CONSTRAINT fotos_portafolio_id_usuario_modelo_fkey FOREIGN KEY (id_usuario_modelo) REFERENCES public.usuarios(id_usuario) ON DELETE CASCADE;


--
-- TOC entry 4862 (class 2606 OID 16602)
-- Name: matriculas_cursos matriculas_cursos_id_curso_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.matriculas_cursos
    ADD CONSTRAINT matriculas_cursos_id_curso_fkey FOREIGN KEY (id_curso) REFERENCES public.cursos(id_curso) ON DELETE RESTRICT;


--
-- TOC entry 4863 (class 2606 OID 16757)
-- Name: matriculas_cursos matriculas_cursos_id_usuario_modelo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.matriculas_cursos
    ADD CONSTRAINT matriculas_cursos_id_usuario_modelo_fkey FOREIGN KEY (id_usuario_modelo) REFERENCES public.usuarios(id_usuario) ON DELETE RESTRICT;


--
-- TOC entry 4867 (class 2606 OID 16670)
-- Name: modelos_eventos modelos_eventos_id_evento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modelos_eventos
    ADD CONSTRAINT modelos_eventos_id_evento_fkey FOREIGN KEY (id_evento) REFERENCES public.eventos(id_evento) ON DELETE CASCADE;


--
-- TOC entry 4868 (class 2606 OID 16767)
-- Name: modelos_eventos modelos_eventos_id_usuario_modelo_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modelos_eventos
    ADD CONSTRAINT modelos_eventos_id_usuario_modelo_fkey FOREIGN KEY (id_usuario_modelo) REFERENCES public.usuarios(id_usuario) ON DELETE CASCADE;


--
-- TOC entry 4861 (class 2606 OID 16752)
-- Name: modelos_perfiles modelos_perfiles_id_usuario_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.modelos_perfiles
    ADD CONSTRAINT modelos_perfiles_id_usuario_fkey FOREIGN KEY (id_usuario) REFERENCES public.usuarios(id_usuario) ON DELETE CASCADE;


--
-- TOC entry 4869 (class 2606 OID 16697)
-- Name: solicitudes_externas solicitudes_externas_id_departamento_cita_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.solicitudes_externas
    ADD CONSTRAINT solicitudes_externas_id_departamento_cita_fkey FOREIGN KEY (id_departamento_cita) REFERENCES public.departamentos(id_departamento) ON DELETE SET NULL;


--
-- TOC entry 4859 (class 2606 OID 16543)
-- Name: usuarios usuarios_id_departamento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_id_departamento_fkey FOREIGN KEY (id_departamento) REFERENCES public.departamentos(id_departamento) ON DELETE SET NULL;


--
-- TOC entry 4860 (class 2606 OID 16538)
-- Name: usuarios usuarios_id_rol_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usuarios
    ADD CONSTRAINT usuarios_id_rol_fkey FOREIGN KEY (id_rol) REFERENCES public.roles(id_rol) ON DELETE RESTRICT;


-- Completed on 2026-05-31 14:05:42

--
-- PostgreSQL database dump complete
--

\unrestrict hGDbDxI3D1bUrdrOUkytFYUbMgpoxCZ5VCbOAt0mpanUNLWXxU4CXf86unWsedx

