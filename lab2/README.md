# Projet de Tests Automatisés - QA Looma 2025 - Lab2

Ce projet contient une suite de tests automatisés développés avec **Robot Framework** et **SeleniumLibrary**.  
L'objectif est de valider les fonctionnalités clés d'une application web de gestion clients, notamment la connexion, l'ajout de clients, la recherche et la déconnexion.

---

## Structure du projet

- `tests/` : Contient les fichiers de tests `.robot`
- `resources/variables.robot` : Contient les variables globales (URL, identifiants, navigateur, etc.)
- `results/` : Dossier de sortie où sont générés rapports et logs après exécution

---

## Prérequis

- Python 3.x installé
- Robot Framework installé (`pip install robotframework`)
- SeleniumLibrary installé (`pip install robotframework-seleniumlibrary`)
- Navigateur Chrome installé
- Driver Chrome compatible avec la version de Chrome (ex : chromedriver) placé dans le PATH

---

## Variables principales (dans `resources/variables.robot`)

- `${URL_LOGIN}` : URL de la page de connexion
- `${EMAIL}` : Adresse email de connexion
- `${PASSWORD}` : Mot de passe
- `${BROWSER}` : Navigateur utilisé (ex: `chrome`)

---

## Exécution des tests

Lancer l'ensemble des tests et générer les rapports dans le dossier `results` :

```bash
robot -d results tests/
