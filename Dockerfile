# Etapa 1: instalar dependencias y ejecutar pruebas
FROM node:20-alpine AS test

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

RUN npm test


# Etapa 2: imagen final mínima
FROM node:20-alpine AS production

WORKDIR /app

ENV NODE_ENV=production
ENV PORT=3000

COPY package*.json ./

# Instala solo dependencias de producción y elimina npm de la imagen final.
# La aplicación se ejecuta directamente con Node.js, por lo que npm ya no es necesario.
RUN npm ci --omit=dev \
    && npm cache clean --force \
    && rm -rf /root/.npm \
    && rm -rf /usr/local/lib/node_modules/npm \
    && rm -f /usr/local/bin/npm \
    && rm -f /usr/local/bin/npx

COPY --from=test /app/server.js ./server.js
COPY --from=test /app/db.js ./db.js
COPY --from=test /app/public ./public
COPY --from=test /app/data ./data

EXPOSE 3000

CMD ["node", "server.js"]