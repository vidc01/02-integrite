# 02 – Contrôle d'intégrité de fichiers par hash

Deuxième mini-projet de ma formation en cybersécurité : un petit outil en Bash qui détecte si des fichiers ont été modifiés, sur le principe des outils de détection d'intrusion comme AIDE ou Tripwire.

## Objectif

Comprendre les fonctions de hachage (SHA-256) et s'en servir pour vérifier l'intégrité de fichiers.

## Notions apprises

- **Hachage SHA-256** : une empreinte de 64 caractères, qui change entièrement au moindre octet modifié (effet avalanche), et qui ne permet pas de retrouver le fichier (sens unique).
- **Intégrité** : on enregistre une empreinte de référence, puis on compare. L'empreinte dépend uniquement du contenu, pas du nom.
- **Protection de la référence** : la liste d'empreintes doit être stockée hors de portée de l'attaquant (support externe, dépôt git, signature).
- **Bash** : scripts, `$1`, variables, `*`, redirections `>` et `>>`, `chmod +x`.
- **Git** : travail par branche (`git switch -c`, `git merge`), `git restore`.

## Installation

Prérequis : macOS (commande `shasum`) ou Linux.

```bash
git clone https://github.com/vidc01/02-integrite.git
cd 02-integrite
```

## Utilisation

| Commande | Rôle |
|---|---|
| `./empreinte.sh fichiers/config.txt` | affiche l'empreinte SHA-256 d'un fichier |
| `./enregistrer.sh fichiers` | enregistre les empreintes de tous les fichiers du dossier dans `empreintes.txt` |
| `./verifier.sh` | compare l'état actuel à `empreintes.txt` et affiche `OK` ou `FAILED` |

Exemple de détection :

```bash
echo 'utilisateur=pirate' >> fichiers/config.txt
./verifier.sh
```

```
fichiers/config.txt: FAILED
fichiers/message.txt: OK
```

Les fichiers du dossier `fichiers/` sont des données fictives de test.

## Limites

- Ne surveille qu'un seul dossier, sans ses sous-dossiers.
- Ne détecte pas les fichiers ajoutés après l'enregistrement.
- `empreintes.txt` est stocké au même endroit que les fichiers surveillés : un attaquant pourrait le modifier aussi.
- Projet pédagogique, pas un outil de sécurité prêt pour la production.

## Crédits

Projet réalisé avec l'aide de Claude (Anthropic), dans le cadre d'une formation guidée.
