FROM node:20-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM node:20-alpine
WORKDIR /app
COPY --from=build /app/dist /app
EXPOSE 3000
RUN npm install -g http-server
CMD ["http-server", "-p", "3000", "--cors"]
