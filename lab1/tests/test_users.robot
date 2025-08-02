*** Settings ***
Library     ../MongoLibrary.py
Resource    ../ressource/variables.robot

*** Test Cases ***

Insérer Utilisateur Valide
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${geoloc}=    Create Dictionary    lat=-37.3159    long=81.1496
    ${adresse}=   Create Dictionary    city=kilcoole    street=7835 new road    zipcode=12926-3874    geolocation=${geoloc}
    ${nom}=       Create Dictionary    firstname=John    lastname=Doe
    ${doc}=       Create Dictionary    email=john@gmail.com    username=johnd    password=hashedpassword    name=${nom}    address=${adresse}    phone=1-570-236-7033
    ${id}=        Insert Document    ${COLL_USERS}    ${doc}
    Should Not Be Equal    ${id}    None

Lire Utilisateur Existant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    email=john@gmail.com
    ${résultat}=     Find One Document    ${COLL_USERS}    ${recherche}
    Should Not Be Equal    ${résultat}    None

Lire Utilisateur Inexistant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    email=doesnotexist@example.com
    ${résultat}=     Find One Document    ${COLL_USERS}    ${recherche}
    Should Be Equal    ${résultat}    ${NONE}

Mettre à Jour Téléphone Utilisateur
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    email=john@gmail.com
    ${miseajour}=    Create Dictionary    phone=999-999-9999
    ${compteur}=     Update Document    ${COLL_USERS}    ${recherche}    ${miseajour}
    Should Be Equal As Integers    ${compteur}    1

Mettre à Jour Utilisateur Inexistant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    email=unknown@example.com
    ${miseajour}=    Create Dictionary    phone=000-000-0000
    ${compteur}=     Update Document    ${COLL_USERS}    ${recherche}    ${miseajour}
    Should Be Equal As Integers    ${compteur}    0

Supprimer Utilisateur Existant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    email=john@gmail.com
    ${compteur}=     Delete Document    ${COLL_USERS}    ${recherche}
    Should Be Equal As Integers    ${compteur}    1

Supprimer Utilisateur Inexistant
    Connect To MongoDB    ${MONGO_URL}
    Set Database          ${DB_NAME}
    ${recherche}=    Create Dictionary    email=nonexistent@example.com
    ${compteur}=     Delete Document    ${COLL_USERS}    ${recherche}
    Should Be Equal As Integers    ${compteur}    0
