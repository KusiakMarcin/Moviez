# Runs the Vite dev server, so changes in src/ show up without a rebuild
FROM node:24-alpine
WORKDIR /app
RUN chown node:node /app
USER node

# Dependencies are cached until the package files change
COPY --chown=node:node package.json package-lock.json ./
RUN npm ci

COPY --chown=node:node . .
EXPOSE 5173
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0", "--strictPort"]
