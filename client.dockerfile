FROM node:24.16.0-alpine3.22 AS deps

WORKDIR /client

COPY ../tracking-system-client/package.json ../tracking-system-client/package-lock.json ./

COPY ../infrastructure/environment/client.env ./.env

RUN npm ci

FROM deps AS build

COPY ../tracking-system-client ./

RUN npm run build

FROM nginx:alpine AS nginx

COPY --from=build /client/dist /usr/share/nginx/html