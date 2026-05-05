FROM node:22-alpine

WORKDIR /app

COPY package.json package-lock.json* ./

# Cette ligne installe uniquement les dépendances de production de façon reproductible grâce à package-lock.json.
# Elle n'est pas strictement nécessaire pour exécuter l'application, mais elle est recommandée pour garantir que seules
# les dépendances essentielles soient installées en production.
# Cependant, si tu obtiens une erreur lors du build (par exemple s'il manque package-lock.json ou à cause de dépendances natives incompatibles),
# tu peux commenter ou supprimer cette ligne temporairement pour tester, ou remplacer par : 
# RUN npm install --omit=dev
RUN npm ci --omit=dev

COPY . .

USER node

EXPOSE 3000

ENV NODE_ENV=production

CMD ["npm", "start"]
