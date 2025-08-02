# Lab 1 - Tests CRUD MongoDB avec Robot Framework

## Description
Ce laboratoire vise à automatiser les tests CRUD (Create, Read, Update, Delete) sur une base MongoDB hébergée localement ou sur MongoDB Atlas, en utilisant Robot Framework et une bibliothèque Mongo personnalisée.

## Structure des fichiers

- `MongoLibrary.py` : bibliothèque Robot Framework pour interagir avec MongoDB via PyMongo.
- `variables.robot` : variables communes (URL, nom de base, noms des collections).
- `test_products.robot` : tests CRUD sur la collection `products`.
- `test_users.robot` : tests CRUD sur la collection `users`.
- `test_carts.robot` : tests CRUD sur la collection `carts`.

## Prérequis

- Python 3.x installé
- Robot Framework installé (`pip install robotframework`)
- PyMongo installé (`pip install pymongo`)
- Serveur MongoDB accessible (local ou Atlas)

## Exécution

Pour lancer les tests (exemple avec `products`) :

```bash
robot --outputdir results test_products.robot

robot --outputdir results test_*.robot
