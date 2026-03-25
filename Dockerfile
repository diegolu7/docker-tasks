# /app /usr /lib
FROM node:22-alpine

# cd app
WORKDIR /app

# Dest /app
COPY . .

# Instalar las dependencias
RUN npm install

# Realizar testing
RUN npm test

# Comando run de la app = node app.js  -> que ejecuta mi app
CMD ["node", "app.js"]