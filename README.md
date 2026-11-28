# AI Usage and Impact Intelligence Platform

<p align="center">
  <a href="https://www.python.org/"><img src="https://img.shields.io/badge/Python-3.11%20%7C%203.12-3776AB?style=for-the-badge&logo=python&logoColor=white&labelColor=3776AB" alt="Python 3.11 ou 3.12" /></a>
  <a href="https://www.postgresql.org/"><img src="https://img.shields.io/badge/PostgreSQL-database-336791?style=for-the-badge&logo=postgresql&logoColor=white&labelColor=336791" alt="PostgreSQL" /></a>
  <a href="https://www.sqlalchemy.org/"><img src="https://img.shields.io/badge/SQLAlchemy-ORM-D71F00?style=for-the-badge&logo=sqlalchemy&logoColor=white&labelColor=D71F00" alt="SQLAlchemy" /></a>
  <a href="https://pandas.pydata.org/"><img src="https://img.shields.io/badge/Pandas-data%20analysis-150458?style=for-the-badge&logo=pandas&logoColor=white&labelColor=150458" alt="Pandas" /></a>
  <a href="https://docs.pydantic.dev/latest/"><img src="https://img.shields.io/badge/Pydantic-settings-E92063?style=for-the-badge&logo=pydantic&logoColor=white&labelColor=E92063" alt="Pydantic Settings" /></a>
  <a href="https://pandera.readthedocs.io/"><img src="https://img.shields.io/badge/Pandera-data%20validation-306998?style=for-the-badge&labelColor=306998" alt="Pandera" /></a>
  <a href="https://pytest.org/"><img src="https://img.shields.io/badge/pytest-testing-0A9EDC?style=for-the-badge&logo=pytest&logoColor=white&labelColor=0A9EDC" alt="pytest" /></a>
  <a href="https://www.docker.com/"><img src="https://img.shields.io/badge/Docker-Compose-2496ED?style=for-the-badge&logo=docker&logoColor=white&labelColor=2496ED" alt="Docker Compose" /></a>
  <a href="https://www.prefect.io/"><img src="https://img.shields.io/badge/Prefect-orchestration-070E10?style=for-the-badge&logo=prefect&logoColor=white&labelColor=070E10" alt="Prefect" /></a>
</p>

**A modular data platform for AI adoption, usage and productivity impact analytics.**

Projet personnel professionnel consacré à l'ingénierie des données, à l'analytics, à la Business Intelligence et à la Data Science.

## Source de données

Dataset Kaggle : [AI Usage and Impact on Students & Professionals](https://www.kaggle.com/datasets/eishatuzzuhra/ai-usage-and-impact-on-students-and-professionals)

Le dataset est présenté par son auteur comme synthétique. Les résultats ne doivent pas être interprétés comme représentatifs de la population réelle.

## Roadmap

- [x] Cadrage initial et architecture cible
- [ ] V1 — Data Engineering Foundation
- [ ] V2 — Analytics & BI
- [ ] V3 — Data Science & Machine Learning
- [ ] V4 — Analytics API
- [ ] V5 — Interactive Web Platform
- [ ] V6 — Advanced Intelligence & Scaling

## Stack V1

Python, PostgreSQL, SQLAlchemy, Pandas, Pydantic Settings, Pandera, pytest, Docker Compose et Prefect (orchestration à activer après stabilisation du pipeline local).

## Architecture

```text
data/
  raw/          # source originale, immuable
  interim/      # fichiers intermédiaires
  processed/    # sorties validées
src/ai_impact/
  ingestion/    # lecture et chargement
  validation/   # audit et qualité
  database/     # connexion et persistance
  pipelines/    # orchestration applicative
sql/            # bootstrap PostgreSQL
docs/           # cahier des charges et architecture
tests/          # tests automatisés
reports/        # rapports d'audit générés
```

## Prérequis

- Python 3.11 ou 3.12
- Docker Desktop avec Docker Compose
- Git
- PowerShell 7 recommandé (Windows PowerShell 5.1 peut également convenir avec adaptations mineures)

## Installation Windows / PowerShell

```powershell
git clone https://github.com/FullStackFlow-dev/AI-Usage-and-Impact-Intelligence-Platform-V1.git
cd AI-Usage-and-Impact-Intelligence-Platform-V1

py -3.12 -m venv .venv
.\.venv\Scripts\Activate.ps1

python -m pip install --upgrade pip
pip install -r requirements.txt

Copy-Item .env.example .env
New-Item -ItemType Directory -Force data\raw, reports | Out-Null
```

Si l'activation est bloquée dans la session PowerShell :

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\.venv\Scripts\Activate.ps1
```

## Dataset

Télécharger le CSV depuis Kaggle et le placer dans :

`data/raw/AI_Usage_and_Impact_on_Students_and_Professionals.csv`

Ne pas committer le fichier de données sans décision explicite. Le dépôt conserve les instructions d'acquisition et les métadonnées, pas nécessairement le CSV.

## Démarrer PostgreSQL

```powershell
docker compose up -d postgres
docker compose ps
```

Le service expose PostgreSQL sur `localhost:5432`. Modifier les identifiants de `.env` avant un usage partagé ou un déploiement.

Initialiser les schémas :

```powershell
Get-Content .\sql\001_create_schemas.sql | docker compose exec -T postgres psql -U ai_impact -d ai_impact
```

## Audit du dataset

```powershell
python -m ai_impact.cli audit --input data/raw/AI_Usage_and_Impact_on_Students_and_Professionals.csv --output reports/dataset_audit.json
```

## Tests

```powershell
pytest
```

## Configuration

Les variables sont définies dans `.env`. Ne jamais committer ce fichier. `.env.example` est le modèle sans secret.

## Documentation

- [Cahier des charges](docs/CAHIER_DES_CHARGES.md)
- [Architecture V1](docs/ARCHITECTURE_V1.md)
- [Plan de démarrage](docs/DEMARRAGE_V1.md)

## Statut

Socle de démarrage V1. Le schéma métier définitif et les règles de transformation seront validés après l'audit du CSV réel.

## Contact

- **Portfolio :** [merphy-data-architect.vercel.app](https://merphy-data-architect.vercel.app)
- **GitHub :** [FullStackFlow-dev](https://github.com/FullStackFlow-dev)
- **Localisation :** Dakar, Sénégal
- **Disponibilité :** ouvert aux opportunités en ingénierie de données, bases de données et développement Full-Stack

## 👤 Auteur

**Merphy Mademba** - Ingénieur de données & architecte de bases de données · Dakar, Sénégal 🇸🇳

*Data · Architecture · Analytics - Des fondations solides pour mieux décider.*

- 🌐 [Portfolio](https://merphy-data-architect-kqextfs52-fullstackflow-devs-projects.vercel.app/)
- **LinkedIn :** [Merph-dev](https://www.linkedin.com/in/merph-dev)
- **GitHub :** [FullStackFlow-dev](https://github.com/FullStackFlow-dev)
- 📧 **Email :** [merphy.softwareengineer@gmail.com](mailto:merphy.softwareengineer@gmail.com)

---

<sub>© 2026 - Conçu et développé par Merphy - Mademba (@Merph-dev).</sub>
