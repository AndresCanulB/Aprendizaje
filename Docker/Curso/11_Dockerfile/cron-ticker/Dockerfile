
# Stage #1: Imagen de dependencias

FROM node:19.2-alpine3.16 as dependencies
WORKDIR /app
COPY package.json ./
RUN npm install

# Stage #2: Testear y contruir

FROM node:19.2-alpine3.16 as tester
WORKDIR /app
#    Origen:             Datos:            Destino:
COPY --from=dependencies /app/node_modules ./node_modules
COPY . .
RUN npm run test

# Stage #3: Ejecutar el proyecto

FROM node:19.2-alpine3.16 as runner
WORKDIR /app
COPY --from=tester /app/tasks ./tasks
COPY --from=tester /app/app.js ./
COPY --from=tester /app/package.json ./
RUN npm install --prod
CMD ["node", "app.js"]