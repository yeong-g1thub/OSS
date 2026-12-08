
FROM node:22-alpine

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

COPY src ./src

CMD ["node", "-e", "const hello = require('./src/index.js'); console.log(hello('Docker'));"]
