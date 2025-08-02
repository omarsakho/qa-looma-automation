*** Settings ***
Library           SeleniumLibrary
Resource          ../resources/variables.robot

*** Test Cases ***
Test Connexion Réussie
    Open Browser    ${URL_LOGIN}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    id=email-id    10s
    Input Text    id=email-id    ${EMAIL}
    Input Text    id=password    ${PASSWORD}
    Click Button  id=submit-id
    Wait Until Location Contains    customers.html    10s
    Capture Page Screenshot
    [Teardown]    Close Browser
