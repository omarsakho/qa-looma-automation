*** Settings ***
Library     ../MongoLibrary.py
Resource    ../ressource/variables.robot

*** Test Cases ***

Insérer un panier valide
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${produit1}=    Create Dictionary    productId=prodid1    quantity=4
    ${produit2}=    Create Dictionary    productId=prodid2    quantity=1
    @{listeProduits}=    Create List    ${produit1}    ${produit2}
    ${panier}=    Create Dictionary
    ...    userId=utilisateur123
    ...    date=2020-03-02T00:00:00.000Z
    ...    products=${listeProduits}
    ${id_insere}=    Insert Document    ${COLL_CARTS}    ${panier}
    Should Not Be Equal    ${id_insere}    None

Lire un panier existant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    userId=utilisateur123
    ${resultat}=    Find One Document    ${COLL_CARTS}    ${recherche}
    Should Not Be Equal    ${resultat}    None

Lire un panier inexistant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    userId=utilisateur_inconnu
    ${resultat}=    Find One Document    ${COLL_CARTS}    ${recherche}
    Should Be Equal    ${resultat}    ${NONE}

Mettre à jour la date d’un panier existant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    userId=utilisateur123
    ${mise_a_jour}=    Create Dictionary    date=2021-01-01T00:00:00.000Z
    ${nb_mis_a_jour}=    Update Document    ${COLL_CARTS}    ${recherche}    ${mise_a_jour}
    Should Be Equal As Integers    ${nb_mis_a_jour}    1

Essayer de mettre à jour un panier inexistant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    userId=utilisateur_inexistant
    ${mise_a_jour}=    Create Dictionary    date=2022-01-01T00:00:00.000Z
    ${nb_mis_a_jour}=    Update Document    ${COLL_CARTS}    ${recherche}    ${mise_a_jour}
    Should Be Equal As Integers    ${nb_mis_a_jour}    0

Supprimer un panier existant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    userId=utilisateur123
    ${nb_supprimes}=    Delete Document    ${COLL_CARTS}    ${recherche}
    Should Be Equal As Integers    ${nb_supprimes}    1

Essayer de supprimer un panier inexistant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    userId=utilisateur_inexistant
    ${nb_supprimes}=    Delete Document    ${COLL_CARTS}    ${recherche}
    Should Be Equal As Integers    ${nb_supprimes}    0
