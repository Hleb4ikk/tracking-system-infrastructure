FROM node:24.16.0-alpine3.22

RUN apk add --no-cache curl

WORKDIR /app

COPY ../tracking-system-server/package.json ../tracking-system-server/package-lock.json /app/

RUN npm install

COPY ../tracking-system-server /app/

RUN npm run build

EXPOSE 3000

CMD ["npm", "run", "start:prod"]