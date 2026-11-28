# Cahier des charges professionnel
## AI Usage and Impact Intelligence Platform

**Version :** 1.0 — **Périmètre :** plateforme complète V1–V6, réalisation initiale V1
**Nature :** projet personnel professionnel — **Domaine :** Data Engineering, Analytics, BI et Data Science

## 1. Contexte et justification

Le projet vise à construire une plateforme analytique consacrée à l'adoption, aux usages et aux impacts perçus de l'intelligence artificielle chez les étudiants et les professionnels. Le point de départ est le dataset Kaggle « AI Usage and Impact on Students & Professionals » publié par Eisha Tuz Zuhra.

La fiche Kaggle décrit un fichier CSV synthétique, sous licence CC0, présentant 19 colonnes et plus de 1 000 enregistrements annoncés. Ces éléments sont des métadonnées de la fiche et doivent être vérifiés sur le fichier effectivement téléchargé avant toute modélisation.

**Limite scientifique :** les données étant synthétiques, les résultats décrivent les relations présentes dans le jeu de données et ne peuvent pas être généralisés à une population réelle sans validation sur des données représentatives.

## 2. Vision et objectifs

Construire une plateforme modulaire, documentée, testable et reproductible permettant de :
- ingérer des données tabulaires et préserver les fichiers sources ;
- auditer les schémas, volumes, valeurs manquantes et anomalies ;
- appliquer des transformations traçables ;
- stocker les couches de données dans PostgreSQL ;
- exposer des données fiables aux usages analytiques ;
- préparer l'ajout futur de BI, ML, API et interface Web.

### Objectifs mesurables de la V1
1. Une ingestion CSV reproductible depuis un fichier local.
2. Une copie brute conservée sans modification.
3. Un rapport d'audit incluant lignes, colonnes, types, valeurs nulles, doublons et cardinalités.
4. Un chargement idempotent des données dans PostgreSQL.
5. Une séparation logique Bronze / Silver / Gold.
6. Des tests unitaires et contrôles de qualité automatisés.
7. Une journalisation des exécutions avec statut, durée et volumes.
8. Une documentation permettant à un autre développeur de reproduire le démarrage.

## 3. Périmètre fonctionnel global

### V1 — Data Engineering Foundation
- acquisition et versionnement du dataset ;
- audit et dictionnaire de données ;
- PostgreSQL et schémas bronze, silver, gold, audit ;
- ingestion, normalisation et validation ;
- logs, métadonnées d'exécution et tests ;
- Docker Compose et documentation.

### V2 — Analytics & Business Intelligence
- modèle dimensionnel en étoile ;
- tables de faits et dimensions ;
- indicateurs SQL et mesures DAX ;
- rapports Power BI et documentation métier.

### V3 — Data Science & Machine Learning
- exploration statistique ;
- feature engineering ;
- segmentation et modèles supervisés exploratoires ;
- évaluation, suivi des expériences et limites scientifiques.

### V4 — Analytics API
- API FastAPI ;
- endpoints de consultation des indicateurs ;
- validation des entrées, pagination, tests et documentation OpenAPI ;
- authentification et contrôle d'accès avant exposition publique.

### V5 — Interactive Intelligence Platform
- interface Web React / TypeScript ;
- filtres et visualisations interactives ;
- consommation de l'API ;
- gestion des erreurs et expérience utilisateur.

### V6 — Advanced Intelligence & Scaling
- intégration de nouvelles sources documentées ;
- orchestration planifiée ;
- monitoring et alerting ;
- déploiement cloud ;
- assistant analytique IA éventuel, avec garde-fous et traçabilité.

## 4. Utilisateurs et cas d'usage

| Profil | Besoin |
|---|---|
| Data Engineer | Ingestion, qualité, orchestration, stockage |
| Data Analyst | Requêtes, indicateurs, exploration |
| BI Developer | Modèle dimensionnel, DAX, rapports |
| Data Scientist | Analyse statistique, features, modèles |
| Administrateur | Configuration, accès, surveillance |

## 5. Sources et données

Source initiale :
https://www.kaggle.com/datasets/eishatuzzuhra/ai-usage-and-impact-on-students-and-professionals

Fichier annoncé :
`AI_Usage_and_Impact_on_Students_and_Professionals.csv`

Les noms exacts, le nombre de lignes, les types, les valeurs et les 19 colonnes annoncées devront être vérifiés lors de l'audit initial. Aucun schéma final ne doit être figé avant cette vérification.

Champs évoqués dans la description Kaggle (à confirmer dans le CSV) : identifiant utilisateur, âge, genre, pays, type d'utilisateur, niveau d'éducation, profession, revenu mensuel, outil IA, objectif d'utilisation, heures quotidiennes, tâches effectuées, score de productivité, note de précision, satisfaction, temps économisé par semaine et années d'expérience IA.

## 6. Architecture logique V1

- **Source :** CSV original placé dans `data/raw/`.
- **Bronze :** copie fidèle des enregistrements importés, avec métadonnées techniques.
- **Silver :** données typées, normalisées et contrôlées.
- **Gold :** premières vues ou tables de consommation analytique.
- **Audit :** journaux de pipeline, fichiers sources, statistiques et anomalies.

PostgreSQL est le SGBD de référence. Les schémas sont séparés pour rendre les responsabilités explicites.

## 7. Exigences non fonctionnelles

- Reproductibilité : mêmes entrées et mêmes paramètres, résultat cohérent.
- Traçabilité : chaque chargement est associé à un identifiant d'exécution.
- Idempotence : relancer une ingestion ne doit pas créer de doublons non maîtrisés.
- Sécurité : secrets dans `.env`, jamais dans Git ; principe du moindre privilège à terme.
- Maintenabilité : modules Python séparés, configuration centralisée, typage progressif.
- Qualité : tests automatisés et contrôles explicites.
- Portabilité : Windows avec PowerShell et Docker Desktop ; Linux/macOS possibles.
- Documentation : architecture, dictionnaire, procédures et limites connues.

## 8. Modèle de données technique initial

Schémas PostgreSQL :
- `audit` : exécutions et inventaire des sources ;
- `bronze` : lignes brutes et métadonnées d'ingestion ;
- `silver` : table relationnelle normalisée après audit ;
- `gold` : objets de consommation analytique.

La table Silver définitive sera construite après inspection des 19 colonnes réelles. La V1 ne doit pas inventer des colonnes absentes ni convertir arbitrairement des valeurs manquantes en zéro.

## 9. Qualité et règles de validation

Contrôles minimum :
- fichier présent, lisible et non vide ;
- encodage et séparateur détectés ou explicitement configurés ;
- noms de colonnes non vides et uniques ;
- nombre de colonnes comparé aux métadonnées source ;
- doublons exacts et doublons d'identifiant examinés séparément ;
- types et plages numériques contrôlés après audit ;
- catégories normalisées sans perte de la valeur originale ;
- valeurs nulles quantifiées ;
- lignes rejetées conservées ou rapportées, jamais supprimées silencieusement.

Les règles métier (plages des scores, devise et unité des revenus, valeurs autorisées) seront confirmées par le dictionnaire de données et l'inspection du CSV.

## 10. Livrables et critères d'acceptation V1

| Livrable | Critère d'acceptation |
|---|---|
| Audit dataset | Rapport lisible et reproductible |
| PostgreSQL | Service Docker healthy et connexion validée |
| Schémas | Bronze, Silver, Gold, Audit créés |
| Ingestion | CSV chargé avec identifiant de run |
| Qualité | Contrôles exécutés et anomalies rapportées |
| Tests | Tests unitaires réussis |
| Documentation | Installation et exécution documentées |
| Git | Dépôt initialisé, `.env` et données brutes exclus si nécessaire |

## 11. Risques et mesures

- Dataset synthétique : afficher clairement cette limite dans tous les rapports.
- Schéma incertain : audit préalable obligatoire.
- Données sensibles ou personnelles dans de futures sources : revue de confidentialité avant intégration.
- Variantes linguistiques : conserver valeur source et valeur normalisée.
- Secrets exposés : `.env` ignoré, `.env.example` sans secret.
- Surdimensionnement : ne pas introduire Kafka, Spark ou Kubernetes en V1 sans besoin mesuré.

## 12. Feuille de route et jalons

1. J0 — Environnement local, dépôt et téléchargement du CSV.
2. J1 — Audit du dataset et dictionnaire réel.
3. J2 — Modèle PostgreSQL et migrations initiales.
4. J3 — Ingestion Bronze et journalisation.
5. J4 — Transformation Silver et contrôles qualité.
6. J5 — Gold initial, tests d'intégration et documentation.
7. J6 — Revue technique, tag `v1.0.0` et préparation V2.

Les jours sont des jalons indicatifs, pas une estimation contractuelle.

## 13. Hors périmètre V1

- application Web complète ;
- API publique ;
- modèles ML en production ;
- données temps réel ;
- collecte de données personnelles réelles ;
- infrastructure cloud complexe ;
- orchestration distribuée.

## 14. Gouvernance du projet

- branches recommandées : `main`, `develop`, `feature/*`;
- commits conventionnels ;
- versions sémantiques ;
- issues pour les anomalies et évolutions ;
- changements de schéma documentés ;
- README et changelog maintenus.
