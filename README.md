# Cron Ticker

Proyecto simple en Node.js para practicar la creación de imágenes con Docker y la ejecución de tareas programadas con `node-cron`.

La aplicación inicia un cron que ejecuta una tarea cada 5 segundos y va contando cuántas veces se disparó.

## Tecnologías

- Node.js
- node-cron
- Jest
- Docker

## Estructura del proyecto

```text
.
├── app.js
├── Dockerfile
├── package.json
├── tasks/
│   └── sync-db.js
└── test/
    └── tasks/
        └── sync-db.test.js
```

## Cómo funciona

- `app.js` inicia la aplicación y registra una tarea programada.
- `tasks/sync-db.js` incrementa un contador en memoria y muestra un mensaje por consola.
- `test/tasks/sync-db.test.js` valida que la función `syncDB` aumente el contador correctamente.

La expresión cron usada es:

```js
"1-59/5 * * * * *"
```

Eso hace que la tarea se ejecute cada 5 segundos, comenzando en el segundo 1.

## Instalación

Instala las dependencias con:

```bash
npm install
```

## Ejecutar el proyecto

Para iniciar la aplicación en local:

```bash
npm start
```

Salida esperada:

```text
Inicio de la app
Tick cada multiplo de 5:  1
Tick cada multiplo de 5:  2
...
```

## Ejecutar pruebas

Para correr los tests:

```bash
npm test
```

## Uso con Docker

Construir la imagen:

```bash
docker build -t cron-ticker .
```

Ejecutar el contenedor:

```bash
docker run --rm cron-ticker
```

El `Dockerfile` hace lo siguiente:

- Usa `node:22-alpine` como imagen base.
- Copia el proyecto dentro de `/app`.
- Instala dependencias con `npm install`.
- Ejecuta los tests con `npm test`.
- Inicia la app con `node app.js`.

## Objetivo del proyecto

Este proyecto sirve como ejemplo básico para:

- practicar `Dockerfile`,
- ejecutar tareas repetitivas con cron en Node.js,
- validar comportamiento con pruebas automáticas.
