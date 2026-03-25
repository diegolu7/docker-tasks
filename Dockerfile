# /app /usr /lib
FROM node:22-alpine
# FROM --platform=linux/amd64 node:22-alpine
# FROM --platform=$BUILDPLATFORM node:22-alpine # Solo para multi plataformas BUILDX


# cd app
WORKDIR /app

# Dest /app
COPY . .

# Instalar las dependencias
RUN npm install

# Realizar testing
RUN npm test

# Eliminar archivos y directorios no neceasarios en PROD
RUN rm -rf tests && rm -rf node_modules

# Instalo node modulos solo version de produccion
RUN npm install --prod

# Comando run de la app = node app.js  -> que ejecuta mi app
CMD ["node", "app.js"]