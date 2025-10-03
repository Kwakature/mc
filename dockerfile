# Utilise une image Java officielle
FROM openjdk:21

# Répertoire de travail
WORKDIR /minecraft

# Copie ton serveur existant dans le conteneur
COPY . /minecraft

# Accepte l'EULA automatiquement (ou vérifie que tu as déjà un eula.txt)
RUN echo "eula=true" > eula.txt

# Port par défaut Minecraft
EXPOSE 25565

# Lance le serveur
CMD ["java", "-Xmx8G", "-Xms1G", "-jar", "server.jar", "nogui"]
