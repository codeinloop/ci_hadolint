FROM debian:trixie-slim

RUN export node_version="0.10" \
&& apt-get update && apt-get -y install nodejs="$node_version" --no-install-recommends \
&& apt-get clean \
&& rm -rf /var/lib/apt/lists/*
WORKDIR /usr/src/app 
COPY package.json .
RUN npm install node-static@0.7.11

EXPOSE 8080
CMD ["npm", "start"]