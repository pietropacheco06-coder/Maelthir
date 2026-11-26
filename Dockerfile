FROM node:24-alpine
WORKDIR /app
COPY --chown=node:node package.json ./
COPY --chown=node:node scripts ./scripts
COPY --chown=node:node worker ./worker
COPY --chown=node:node web ./web
COPY --chown=node:node .openai ./.openai
RUN node scripts/build.mjs && chown -R node:node /app/dist /app/work
USER node
ENV HOST=0.0.0.0 PORT=4173
EXPOSE 4173
CMD ["node", "scripts/serve.mjs"]
