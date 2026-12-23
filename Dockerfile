# Image de base maintenue : la série 3.13 reçoit les correctifs.
FROM python:3.13-slim
 
WORKDIR /app
 
# Les dépendances d'abord : couche reconstruite seulement si elles changent.
COPY requirements.txt .
RUN pip install --no-cache-dir --only-binary :all: -r requirements.txt
 
# Puis le code. Le fichier .dockerignore écarte l'historique Git, etc.
COPY . .
 
# Un utilisateur sans privilèges, propriétaire du dossier.
RUN useradd --create-home --uid 10001 notemaster \
    && chown -R notemaster /app
USER notemaster
 
EXPOSE 5001
ENV NOTEMASTER_HOST=0.0.0.0
CMD ["python", "app.py"]
