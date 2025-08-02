*** Settings ***
Library     ../MongoLibrary.py
Resource    ../ressource/variables.robot

*** Test Cases ***

Insérer un produit valide
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${produit}=    Create Dictionary
    ...    title=Fjallraven Backpack
    ...    price=109.95
    ...    category=men's clothing
    ${id}=    Insert Document    ${COLL_PRODUCTS}    ${produit}
    Should Not Be Equal    ${id}    None

Insérer un produit sans prix
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${produit}=    Create Dictionary    title=No Price
    ${id}=    Insert Document    ${COLL_PRODUCTS}    ${produit}
    Should Not Be Equal    ${id}    None

Lire un produit existant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    title=Fjallraven Backpack
    ${résultat}=    Find One Document    ${COLL_PRODUCTS}    ${recherche}
    Should Not Be Equal    ${résultat}    None

Lire un produit inexistant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    title=DOES_NOT_EXIST
    ${résultat}=    Find One Document    ${COLL_PRODUCTS}    ${recherche}
    Should Be Equal    ${résultat}    ${NONE}

Mettre à jour le prix d’un produit
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    title=Fjallraven Backpack
    ${mise_a_jour}=    Create Dictionary    price=99.99
    ${modifiés}=    Update Document    ${COLL_PRODUCTS}    ${recherche}    ${mise_a_jour}
    Should Be Equal As Integers    ${modifiés}    1

Mettre à jour un produit inexistant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    title=Invalid Product
    ${mise_a_jour}=    Create Dictionary    price=49.99
    ${modifiés}=    Update Document    ${COLL_PRODUCTS}    ${recherche}    ${mise_a_jour}
    Should Be Equal As Integers    ${modifiés}    0

Supprimer un produit existant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    title=Fjallraven Backpack
    ${supprimés}=    Delete Document    ${COLL_PRODUCTS}    ${recherche}
    Should Be Equal As Integers    ${supprimés}    1

Supprimer un produit inexistant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    title=NonExisting
    ${supprimés}=    Delete Document    ${COLL_PRODUCTS}    ${recherche}
    Should Be Equal As Integers    ${supprimés}    0