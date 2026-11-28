# Architecture technique — V1

## Principes
1. Préserver le fichier source.
2. Séparer données brutes, données nettoyées et données de consommation.
3. Tracer chaque exécution.
4. Rendre les chargements rejouables.
5. Ne pas figer le schéma métier avant audit du fichier.

## Flux

```mermaid
flowchart TD
    A[Kaggle CSV] --> B[Audit local]
    B --> C[Bronze PostgreSQL]
    C --> D[Validation et normalisation]
    D --> E[Silver PostgreSQL]
    E --> F[Gold / vues analytiques]
    G[Audit et logs] --- B
    G --- C
    G --- D
```

## Couches
- Raw : fichier source tel que téléchargé.
- Bronze : représentation brute avec `run_id`, `source_file`, `ingested_at` et payload JSON.
- Silver : colonnes typées et normalisées, selon le schéma confirmé.
- Gold : agrégats et vues métier, construits après validation des définitions KPI.
- Audit : registre des exécutions et des sources.

## Pourquoi JSONB en Bronze ?
Le schéma du dataset doit être inspecté avant de créer les colonnes métier. JSONB permet de préserver les champs importés sans perdre les valeurs originales, tout en ajoutant les métadonnées techniques. La couche Silver sera relationnelle et typée.

## Idempotence
Chaque exécution reçoit un UUID. L'empreinte SHA-256 du fichier permet d'identifier un fichier déjà traité. Une politique de rejeu explicite sera appliquée : même empreinte et même source = avertissement ou skip configurable, pas de doublon silencieux.

## Sécurité
- `.env` local ignoré par Git.
- compte applicatif distinct du superutilisateur PostgreSQL dans les environnements partagés.
- aucun secret dans les notebooks, logs ou rapports.
- données synthétiques identifiées comme telles dans les analyses.
