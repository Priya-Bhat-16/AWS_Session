# Our node app is based on `18-alpine` image 
FROM node:18-alpine

# Setting up the environment variables needed:
ENV DOMAIN="http://localhost:3000" \
PORT=3000 \
STATIC_DIR="./client" \
ENV PUBLISHABLE_KEY=$PUBLISHABLE_KEYENV PUBLISHABLE_KEY=$PUBLISHABLE_KEYENV PUBLISHABLE_KEY=$PUBLISHABLE_KEY
ENV SECRET_KEY=$SECRET_KEY

COPY package*.json ./

RUN npm install

COPY . .

EXPOSE 3000

CMD ["node", "server.js"]
