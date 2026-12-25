FROM node:26.15.1-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33
WORKDIR /project/ui
COPY ui/package.json ui/package-lock.json ./
RUN npm ci --ignore-scripts
COPY ui/assurance/package.json ui/assurance/package-lock.json assurance/
RUN npm --prefix assurance ci --ignore-scripts
COPY ui/ ./
RUN npm run build
ENTRYPOINT ["timeout", "-s", "TERM", "-k", "10", "890"]
CMD ["npm", "run", "test:mutations"]
