# Démarrage technique V1

## Ordre d'exécution
1. Créer le dépôt Git et l'environnement Python.
2. Installer `requirements.txt`.
3. Télécharger le CSV Kaggle dans `data/raw/`.
4. Copier `.env.example` vers `.env` et définir un mot de passe local.
5. Démarrer PostgreSQL avec Docker Compose.
6. Exécuter `sql/001_create_schemas.sql`.
7. Lancer l'audit CSV.
8. Examiner le rapport avant de définir les règles métier.
9. Implémenter la table Silver typée à partir des colonnes réellement observées.
10. Ajouter les tests de transformation et de chargement.

## Contrôles obligatoires de l'audit
- encodage, séparateur, dimensions ;
- noms de colonnes exacts et doublons de noms ;
- types inférés et exemples de valeurs ;
- taux de valeurs manquantes ;
- doublons de lignes et d'identifiants ;
- cardinalités des variables catégorielles ;
- valeurs numériques min/max et distributions ;
- anomalies de format, casse et langues ;
- comparaison entre les 19 colonnes annoncées et les colonnes réelles.

## Téléchargement Kaggle
Télécharger le fichier depuis la page Kaggle après authentification, ou configurer l'API Kaggle officielle. Ne pas inclure de token Kaggle dans le dépôt. Le CSV n'est pas inclus dans ce starter kit.

## Définition de terminé
V1 est considérée terminée lorsque l'ingestion est reproductible, les couches sont traçables, les tests passent, les anomalies sont documentées et un nouvel environnement peut reproduire le pipeline à partir du CSV source.
