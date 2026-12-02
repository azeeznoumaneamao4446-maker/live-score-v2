# Image officielle PHP 8.3 avec serveur web Apache intégré
FROM php:8.3-apache

# Répertoire web par défaut d'Apache
WORKDIR /var/www/html

# Copier les fichiers du projet dans le conteneur
COPY . .

# Ajuster les permissions pour le serveur web Apache (utile si le dossier data/ écrit des fichiers)
RUN chown -R www-data:www-data /var/www/html

# Exposer le port HTTP standard
EXPOSE 80