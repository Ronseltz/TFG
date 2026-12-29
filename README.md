# Data Warehouse para una organización sin ánimo de lucro

Trabajo de Fin de Grado · Grado en Ingeniería Informática (mención en Sistemas de Información) · Universidade da Coruña, 2025

Diseño, construcción y explotación de un **Data Warehouse** para analizar la actividad de una ONG ficticia: proyectos, participación del voluntariado y donaciones. El proyecto cubre todo el ciclo de BI, desde el modelo operacional hasta los cuadros de mando, siguiendo la **metodología de Kimball**.

**Tecnologías:** PostgreSQL · Apache Hop · Power BI · Mockaroo / generatedata.com

📄 **Memoria completa** (en gallego), en el Repositorio Universitario de la UDC: [Deseño, construcción e explotación dun Data Warehouse para a análise de información dunha organización sen ánimo de lucro](https://ruc.udc.es/entities/publication/243a3a45-be76-4c22-a080-65f2ae1a9b79)

---

## Arquitectura

```
Excel (entorno operacional)  ──►  Apache Hop (ETL)  ──►  PostgreSQL (Data Warehouse)  ──►  Power BI
```

- **Origen:** un fichero Excel con 10 tablas operacionales (voluntarios, donantes, donaciones, campañas, proyectos, participaciones…).
- **ETL:** 13 pipelines de Apache Hop orquestados por un workflow principal.
- **Destino:** un data warehouse en PostgreSQL con un modelo dimensional.
- **Explotación:** cuadros de mando en Power BI.

Los datos son **sintéticos**: al tratarse de datos personales sensibles, se generaron con Mockaroo y generatedata.com y se revisaron a mano para que fueran coherentes (fechas de alta y baja, estados de los proyectos, tipo de donante según CIF/NIF…).

## Modelo dimensional

Constelación de hechos con **4 tablas de hechos** y **9 tablas de dimensión**.

![Modelo lógico del Data Warehouse](docs/img/modelo_dw.png)

| Hecho | Métricas |
|---|---|
| Participación | Horas dedicadas |
| Donación | Cantidad |
| Inicio de proyecto | Presupuesto, duración estimada |
| Fin de proyecto | Gasto final, duración real, total de beneficiados |

## Decisiones de diseño

- **Slowly Changing Dimensions tipo 2** en las dimensiones *Voluntario* y *Donante* (`valido_dende`, `valido_ata`, `numversion`, `versionactual`), con el paso *Dimension Lookup/Update*. El resto de dimensiones usan tipo 1.
- **Dimensiones multivaluadas con pesos**: las competencias de cada voluntario reparten el peso de forma equitativa (1/n). Los canales de cada campaña usan pesos definidos en un fichero externo (`datasets/pesos.csv`).
- **Dimensión junk** que agrupa canal y método de pago de las donaciones, por su baja cardinalidad.
- **Filas por defecto ("fila 0")** en *Campaña*, *Proyecto* y *Lugar*, para mantener la integridad referencial cuando una participación pertenece a una campaña y no a un proyecto, o al revés.
- **Atributos derivados**: rangos de edad y antigüedad, y desglose de fechas (día de la semana, fin de semana, mes, trimestre, año).
- **Claves subrogadas** en todas las dimensiones.

## Proceso ETL

![Workflow de carga en Apache Hop](docs/img/workflow_carga.png)

- **Carga incremental mensual**: el periodo a cargar se pasa como variable (mes/año) y cada pipeline filtra solo las filas de ese intervalo.
- **Workflow principal** que ejecuta primero las dimensiones y después los hechos, en el orden correcto, sin tener que lanzar cada pipeline a mano.
- **Fichero de origen parametrizado**: la ruta del Excel se define como variable en el workflow (*Set variables*). Así se puede dividir el histórico en ficheros por periodo y evitar cargar en memoria un fichero cada vez más grande, ya que Hop no permite filtrar un Excel durante la lectura.
- **Conexiones parametrizadas**: host, puerto, base de datos, usuario y contraseña se leen de variables de entorno, no están escritos en los pipelines.

## Explotación en Power BI

Cuadros de mando de donaciones, participación, perfil del voluntariado y proyectos. En los de voluntariado se filtra por `versionactual` para no contar varias veces a un mismo voluntario por culpa del historial SCD2. Los mapas usan ficheros TopoJSON para evitar ambigüedades entre topónimos.

| Donaciones | Participaciones |
|---|---|
| ![Estudio de las donaciones](docs/img/dashboard_doazons.jpg) | ![Estudio de las participaciones](docs/img/dashboard_participacions.jpg) |

| Voluntariado | Proyectos |
|---|---|
| ![Estudio del voluntariado](docs/img/dashboard_voluntarios.jpg) | ![Estudio de los proyectos](docs/img/dashboard_proxectos.jpg) |

## Estructura del repositorio

```
├── sql/
│   ├── 01_crear_operacional.sql      # Tablas del entorno operacional
│   └── 02_crear_datawarehouse.sql    # Dimensiones y hechos del DW
├── dim*.hpl                          # Pipelines de carga de dimensiones
├── feito*.hpl                        # Pipelines de carga de hechos
├── workflow.hwf                      # Workflow principal
├── datasets/                         # Datos sintéticos (Excel) y pesos de canales
├── configuracion/                    # Plantillas de configuración de las conexiones
└── metadata/                         # Metadatos del proyecto de Apache Hop
```

> Los nombres de tablas y pipelines están en gallego (*feito* = hecho, *doazón* = donación, *proxecto* = proyecto, *canle* = canal).

## Cómo ejecutarlo

1. **Requisitos:** PostgreSQL y Apache Hop 2.10.
2. **Bases de datos:** crea dos bases de datos en PostgreSQL y ejecuta en cada una su script de `sql/`.
3. **Configuración:** copia `configuracion/configuracion_datamart_ejemplo.json` como `configuracion_datamart.json` y `configuracion_operacional_ejemplo.json` como `configuracion_operacional.json`, y rellena tus datos de conexión. Estos dos ficheros están en el `.gitignore`.
4. **Proyecto en Hop:** abre la carpeta como proyecto en Apache Hop y crea un entorno que use esos dos ficheros de configuración.
5. **Carga:** ejecuta `workflow.hwf` indicando en el parámetro `dataSubida` el mes que se quiere cargar, con formato `MM/AAAA` (por ejemplo, `04/2013`).

## Autora

**Andrea Ferreiro García**. Dirigido por Susana Ladra González y Juan Ramón López Rodríguez.
