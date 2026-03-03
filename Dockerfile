# Etapa 1: build
FROM node:20 AS build

WORKDIR /usr/src/app

# Copia arquivos essenciais
COPY package.json yarn.lock ./
COPY .yarn ./.yarn
COPY .yarnrc.yml ./

# Habilita o Corepack (necessário para Yarn 4 funcionar dentro do container)
RUN corepack enable

# Instala dependências
RUN yarn install

# Copia o restante do código-fonte
COPY . .

# Compila a aplicação
RUN yarn build
RUN yarn workspaces focus --production && yarn cache clean

# Limpa cache (sem workspaces)
#RUN yarn cache clean


# Etapa 2: produção (imagem leve com bash)
FROM node:20.20-alpine3.23

WORKDIR /usr/src/app

# Instala o bash de forma permanente
RUN apk add --no-cache bash
RUN yarn config set network-timeout 600000 -g

# Copia apenas o necessário do build
COPY --from=build /usr/src/app/package.json ./
COPY --from=build /usr/src/app/node_modules ./node_modules
COPY --from=build /usr/src/app/dist ./dist

EXPOSE 3000

# Corrige o caminho exato para o main.js (ajuste se o nome do projeto for diferente)
CMD ["node", "dist/src/main.js", "start:prod"]