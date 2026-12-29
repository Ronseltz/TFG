drop table if exists public.proxecto;
drop table if exists public.usuario;
drop table if exists public.campaña;
drop table if exists public.doante;
drop table if exists public.doazon;
drop table if exists public.voluntario;
drop table if exists public.competencia;
drop table if exists public.participacion;
drop table if exists public.beneficia;
drop table if exists public.canle;

-- taboa proxecto
create table public.proxecto (
    codigo character varying(5) primary key,
    nome character varying(50),
    estado character varying(15),
    sector character varying(15),
    alcance character varying(15),
    pais character varying(15),
    ca character varying(15),
    provincia character varying(15),
    municipio character varying(15),
    datainir timestamp, 
    datafinr timestamp,
    datainip timestamp, 
    datafinp timestamp,
    presuposto integer,
    gastofinal integer
);

-- taboa usuario
create table public.usuario (
    codigo serial primary key,
    dni character varying(15) not null unique,
    nome character varying(50),
    email character varying(50),
    nacionalidade character varying(50),
    telefono character varying(20),
    direccion character varying(80),
    datarexistro timestamp
);

-- taboa campaña
create table public.campaña (
    codigo character varying(5) primary key,
    nome character varying(50),
    dataini timestamp, 
    datafin timestamp,
    canle character varying(15)
);

-- taboa doante
create table public.doante (
    codigo character varying(5) primary key,
    cifnif character varying(15) not null unique,
    nomerazonsocial character varying(50),
    email character varying(50),
    telefono character varying(20),
    tipo character varying(10),
    sector character varying(20),
    pais character varying(15),
    ca character varying(15),
    provincia character varying(15),
    municipio character varying(15),
    dataalta timestamp,
    databaixa timestamp
);

-- taboa doazon
create table public.doazon (
    codigo character varying(5) primary key,
    canle character varying(10),
    metodopago character varying(15),
    cantidade integer,
    data timestamp,  
    codigodoante character varying(50),
    codigocampaña character varying(50),
    codigoproxecto character varying(50),
    foreign key (codigodoante) references public.doante(codigo),
    foreign key (codigocampaña) references public.campaña(codigo),
    foreign key (codigoproxecto) references public.proxecto(codigo)
);

-- taboa voluntario
create table public.voluntario (
    codigo serial primary key,
    dni character varying(15) not null unique,
    nome character varying(50),
    email character varying(50),
    telefono character varying(20),
    datanacemento timestamp, 
    pais character varying(15),
    ca character varying(15),
    provincia character varying(15),
    municipio character varying(15),
    sexo character varying(15),
    dispoñibilidade character varying(25),
    dataalta timestamp,
    databaixa timestamp
);

-- taboa competencia
create table public.competencia (
    codigo serial primary key,
    dni character varying(10),
    competencia character varying(15),
    foreign key (dni) references public.voluntario(dni)
);

-- taboa participacion
create table public.participacion (
    codigo serial primary key,
    dnivoluntario character varying(50),
    dataini timestamp,  
    datafin timestamp, 
    numerohoras integer,
    codigoproxecto character varying(50),
    codigocampaña character varying(50),
    foreign key (dnivoluntario) references public.voluntario(dni),
    foreign key (codigoproxecto) references public.proxecto(codigo),
    foreign key (codigocampaña) references public.campaña(codigo)
);

-- taboa beneficia
create table public.beneficia (
    codigo serial primary key,
    codigoproxecto character varying(10),
    dniusuario character varying(15),
    foreign key (codigoproxecto) references public.proxecto(codigo),
    foreign key (dniusuario) references public.usuario(dni)
);

-- taboa canle
create table public.canle (
    codigo serial primary key,
    codigocampaña character varying(10),
    canle character varying(15),
    foreign key (codigocampaña) references public.campaña(codigo)
);

alter table public.proxecto
    owner to myuser;
alter table public.usuario
    owner to myuser;
alter table public.campaña
    owner to myuser;
alter table public.doante
    owner to myuser;
alter table public.doazon
    owner to myuser;
alter table public.voluntario
    owner to myuser;
alter table public.competencia
    owner to myuser;
alter table public.participacion
    owner to myuser;
alter table public.beneficia
    owner to myuser;
alter table public.canle
    owner to myuser;
