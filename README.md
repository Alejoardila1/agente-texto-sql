# Agente Texto a SQL

![CI](https://github.com/samuelpabon13/agente-texto-sql/actions/workflows/ci.yml/badge.svg)

Proyecto grupal del módulo **Énfasis Profesional I (Integración Continua)** del Politécnico Grancolombiano. Es un servicio que, en su versión final, permitirá hacer preguntas en lenguaje natural sobre una base de datos de ventas, generando y ejecutando consultas SQL de forma segura.

## Estado del proyecto

En la primera fase del proyecto se entrega un repositorio en GitHub y dos contenedores Docker comunicados entre sí. La segunda fase se incluye la integración con Jenkins como gestor de operaciones. Finalmente se concluye el proyecto con la integración de Travis CI y Codeship.  


## Arquitectura

El proyecto tiene dos contenedores que se comunican por una red de Docker:

```
  Usuario ──► [ api (FastAPI) ] ──► [ db (PostgreSQL) ]
              puerto 8000            red interna
                      └──────── red_agente ────────┘
```

| Contenedor | Función | Tecnología |
|---|---|---|
| `agente_api` | Recibe las peticiones y consulta la base de datos | Python 3.12 + FastAPI |
| `ventas_db` | Guarda los datos de productos y ventas | PostgreSQL 16 |

## Tecnologías

- GitHub (control de versiones)
- Docker y Docker Compose
- Python, FastAPI
- PostgreSQL

## Estructura del repositorio

```
agente-texto-sql/
├── api/
│   ├── app/main.py          # Código de la API
│   ├── Dockerfile           # Receta del contenedor de la API
│   └── requirements.txt     # Dependencias de Python
├── db/
│   └── init.sql             # Tablas y datos de ejemplo
├── docker-compose.yml       # Define los dos contenedores y la red
├── .env.example             # Plantilla de variables de entorno
└── README.md
```

## Requisitos previos

- [Git](https://git-scm.com/)
- [Docker Desktop](https://www.docker.com/products/docker-desktop/)

## Cómo ejecutar el proyecto

1. Clonar el repositorio:
   ```
   git clone https://github.com/samuelpabon13/agente-texto-sql.git
   cd agente-texto-sql
   ```

2. Crear el archivo de variables de entorno a partir de la plantilla:
   ```
   cp .env.example .env
   ```
   Luego abrir `.env` y cambiar la contraseña por una propia.
   (En el símbolo del sistema de Windows se usa `copy .env.example .env`.)

3. Construir y encender los contenedores:
   ```
   docker compose up --build -d
   ```

4. Verificar que estén corriendo:
   ```
   docker compose ps
   ```

5. Probar la API en el navegador:
   - http://localhost:8000/health
   - http://localhost:8000/db-check
   - http://localhost:8000/docs (documentación interactiva)

6. Para apagar todo:
   ```
   docker compose down
   ```
   Para apagar y además borrar los datos de la base: `docker compose down -v`

## Endpoints disponibles

| Método | Ruta | Descripción |
|---|---|---|
| GET | `/health` | Indica si la API está funcionando |
| GET | `/db-check` | Comprueba la comunicación con la base de datos |
| GET | `/productos` | Lista los productos de la base de datos |

## Seguridad

Las credenciales se manejan con variables de entorno. El archivo `.env` **no se sube al repositorio** (está en `.gitignore`); solo se incluye `.env.example` con valores de ejemplo.

