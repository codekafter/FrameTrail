FROM node:20-alpine

RUN mkdir -p /usr/src/app
WORKDIR /usr/src/app

RUN npm install -g json-server@0.17.4

COPY locations.json /usr/src/app/locations.json

EXPOSE 3000
CMD ["node", "/usr/local/bin/json-server", "--watch", "locations.json", "--host", "0.0.0.0", "--port", "3000"]
