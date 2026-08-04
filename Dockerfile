FROM node:20-alpine

WORKDIR /app

ADD app.tar.gz /app/

RUN npm ci && npm run build

ENV NODE_ENV=production

EXPOSE 3100

CMD ["node", "dist/src/server.js"]
