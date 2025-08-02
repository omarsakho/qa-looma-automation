*** Settings ***
Library    RequestsLibrary
Resource   ../resources/variables.robot

*** Test Cases ***

Obtenir Commande - ID valide
    [Documentation]    Vérifie que l'API retourne une commande existante.
    Create Session    ebay    ${BASE_URL}    headers=${HEADERS}
    ${response}    ${json}=    GET On Session    ebay    /sell/fulfillment/v1/order/${ORDER_ID}
    Status Should Be    200    ${response}
    Log    ${json}

Obtenir Commandes - Token valide
    [Documentation]    Vérifie que toutes les commandes sont récupérées avec un token valide.
    Create Session    ebay    ${BASE_URL}    headers=${HEADERS}
    ${response}    ${json}=    GET On Session    ebay    /sell/fulfillment/v1/order
    Status Should Be    200    ${response}
    Log    ${json}
