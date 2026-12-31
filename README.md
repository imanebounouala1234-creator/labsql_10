<img width="878" height="475" alt="Capture d&#39;écran 2026-12-31 010302" src="https://github.com/user-attachments/assets/462a44f5-a932-45d5-aefe-11437f9e6eeb" />
<img width="631" height="511" alt="Capture d&#39;écran 2026-12-31 010312" src="https://github.com/user-attachments/assets/735a17ba-8a89-4217-a89d-c980c1ce60de" />
<img width="593" height="481" alt="Capture d&#39;écran 2026-12-31 010320" src="https://github.com/user-attachments/assets/0c14b275-97ea-4036-b2dd-9a83503d9b56" />
# Lab 10 : Migration, Import/Export et Projet Complet MySQL

## Description
Ce repository regroupe les scripts de migration, d'export/import (SQL et CSV) et d'automatisation réalisés dans le cadre du **Lab 10**, permettant de déplacer et synchroniser des données entre deux environnements (`universite_dev` → `universite_prod`).

### Livrables inclus :
- `lab10_migration.sql` : Création des environnements et opérations CSV (`SELECT ... INTO OUTFILE` / `LOAD DATA INFILE`).
- `migrate.sh` : Script Bash automatisant le dump complet, l'import en production et l'export CSV.
- Captures d'écran du contenu exporté (SQL/CSV) et de la base `universite_prod` après import.

## Comparaison des méthodes (Rapport)
| Outil | Avantages | Inconvénients |
| :--- | :--- | :--- |
| **mysqldump** | Simple, standard, portable (script SQL), gère `--routines`, `--triggers`, `--events`. | Lent sur les très grandes bases (mono-thread). |
| **mysqlpump** | Sauvegarde parallèle (`--default-parallelism`), plus rapide que `mysqldump`. | Moins courant et syntaxe légèrement différente. |
| **MySQL Shell (`mysqlsh`)** | Moderne, très rapide, permet le clonage direct (`dba.cloneDatabase`). | Nécessite d'installer et maîtriser MySQL Shell. |
| **MySQL Workbench** | Interface graphique intuitive (*Migration Wizard*). | Moins adapté à l'automatisation par scripts en production. |

## Aperçu (Screenshots)
![Aperçu Migration Lab 10](lien_vers_votre_screenshot.png)
