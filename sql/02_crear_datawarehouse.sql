drop table if exists public.dimvoluntario cascade;
drop table if exists public.dimcompetencia cascade;
drop table if exists public.dimcampaña cascade;
drop table if exists public.dimcanle cascade;
drop table if exists public.dimdoante cascade;
drop table if exists public.dimdata cascade;
drop table if exists public.dimlugar cascade;
drop table if exists public.dimproxecto cascade;
drop table if exists public.dimjunk cascade;
drop table if exists public.feitoparticipacion;
drop table if exists public.feitodoazon;
drop table if exists public.feitoinicioproxecto;
drop table if exists public.feitofinproxecto;

-- taboa voluntario
create table public.dimvoluntario (
    codigovoluntario serial primary key,
    dni character varying(9),
    nome character varying(50),
    sexo character varying(15),
    idade character varying(10), 
    antiguidade character varying(10), 
    pais character varying(30),
    ca character varying(30),
    provincia character varying(30),
    municipio character varying(30),
    valido_dende date,
    valido_ata date,
    numversion numeric(3,0),
    versionactual boolean
);

-- taboa competencia
create table public.dimcompetencia (
    codigovoluntario integer,
    competencia character varying(30),
    foreign key (codigovoluntario) references public.dimvoluntario(codigovoluntario),
    peso decimal(4,3)
);

-- taboa campaña
create table public.dimcampaña (
    codigocampaña serial primary key,
    codigo character varying(5),
    nome character varying(50),
    dataini date, 
    mes_ano varchar(30),
    mes integer,
    ano integer
);

-- taboa canle
create table public.dimcanle (
    codigocampaña integer,
    canle character varying(15),
    foreign key (codigocampaña) references public.dimcampaña(codigocampaña),
    peso decimal(4,3)
);

-- taboa doante
create table public.dimdoante (
    codigodoante serial primary key,
    codigo character varying(5),    
    nomerazonsocial character varying(50),
    cifnif character varying(15),
    sector character varying(20),
    antiguidade character varying(10), 
    pais character varying(30),
    ca character varying(30),
    provincia character varying(30),
    municipio character varying(30),
    valido_dende date,
    valido_ata date,
    numversion numeric(3,0),
    versionactual boolean
);

--taboa data
create table public.dimdata (
    datacompleta date primary key,
    dia_semana character varying(10),
    fin_semana character varying(2),
    dia_mes integer,
    mes_ano character varying(10),
    trimestre character varying(2),
    trimestre_ano character varying(10),
    ano integer
);

--taboa lugar
create table public.dimlugar (
    codigolugar serial primary key,
    pais character varying(30),
    ca character varying(30),
    provincia character varying(30),
    municipio character varying(30)
);

-- taboa proxecto
create table public.dimproxecto (
    codigoproxecto serial primary key,
    codigo character varying(5),
    nome character varying(50),
    sector character varying(20),
    alcance character varying(20),
    anoini integer
);

--taboa junk
create table public.dimjunk (
    codigotaboajunk serial primary key,
    canle character varying(15),
    metodopago character varying(15)
);

-- taboa feito participacion
create table public.feitoparticipacion (
    dataini date not null,  
    foreign key (dataini) references public.dimdata(datacompleta),
    datafin date not null, 
    foreign key (datafin) references public.dimdata(datacompleta),
    codigovoluntario integer not null,
    foreign key (codigovoluntario) references public.dimvoluntario(codigovoluntario),
    codigolugar integer not null,
    foreign key (codigolugar) references public.dimlugar(codigolugar),
    codigocampaña integer not null,
    foreign key (codigocampaña) references public.dimcampaña(codigocampaña),
    codigoproxecto integer not null,
    foreign key (codigoproxecto) references public.dimproxecto(codigoproxecto),

    primary key (dataini, datafin, codigovoluntario, codigolugar, codigocampaña, codigoproxecto),

    horasdedicadas integer not null
);

-- taboa feito doazon
create table public.feitodoazon (
    data date not null,  
    foreign key (data) references public.dimdata(datacompleta),
    codigocampaña integer not null,
    foreign key (codigocampaña) references public.dimcampaña(codigocampaña),
    codigodoante integer not null,
    foreign key (codigodoante) references public.dimdoante(codigodoante),
    codigoproxecto integer not null,
    foreign key (codigoproxecto) references public.dimproxecto(codigoproxecto),
    codigotaboajunk integer not null,
    foreign key (codigotaboajunk) references public.dimjunk(codigotaboajunk),
    primary key(data, codigocampaña, codigodoante, codigoproxecto, codigotaboajunk),
    cantidade numeric(10, 2) not null
);

-- taboa feito inicio proxecto
create table public.feitoinicioproxecto (
    data date not null,  
    foreign key (data) references public.dimdata(datacompleta),
    codigolugar integer not null,
    foreign key (codigolugar) references public.dimlugar(codigolugar),
    codigoproxecto integer not null,
    foreign key (codigoproxecto) references public.dimproxecto(codigoproxecto),

    primary key (data, codigolugar, codigoproxecto),

    presuposto numeric(10, 2) not null,
    duracionestimada integer not null
);

-- taboa feito fin proxecto
create table public.feitofinproxecto (
    data date not null,  
    foreign key (data) references public.dimdata(datacompleta),
    codigolugar integer not null,
    foreign key (codigolugar) references public.dimlugar(codigolugar),
    codigoproxecto integer not null,
    foreign key (codigoproxecto) references public.dimproxecto(codigoproxecto),

    primary key (data, codigolugar, codigoproxecto),

    gastofinal numeric(10, 2) not null,
    duracionfinal integer not null,
    totalbeneficiados integer not null
);

alter table public.dimvoluntario
    owner to myuser;
alter table public.dimcompetencia
    owner to myuser;
alter table public.dimcampaña
    owner to myuser;
alter table public.dimcanle
    owner to myuser;
alter table public.dimdoante
    owner to myuser;
alter table public.dimdata
    owner to myuser;
alter table public.dimlugar
    owner to myuser;
alter table public.dimproxecto
    owner to myuser;
alter table public.dimjunk
    owner to myuser;
alter table public.feitoparticipacion
    owner to myuser;
alter table public.feitodoazon
    owner to myuser;
alter table public.feitoinicioproxecto
    owner to myuser;
alter table public.feitofinproxecto
    owner to myuser;
