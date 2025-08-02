*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/variables.robot

*** Test Cases ***
Déconnexion Depuis Tableau De Bord
    Open Browser    ${URL_LOGIN}    ${BROWSER}
    Input Text      id=email-id     ${EMAIL}
    Input Text      id=password     ${PASSWORD}
    Click Button    id=submit-id
    Wait Until Location Contains    customers.html
    Click Link      Sign Out
    # On attend ici que la page affiche le message "Signed Out"
    Wait Until Page Contains        Signed Out    timeout=15s
    Page Should Contain             Thank you for using the CRM
    Capture Page Screenshot
    Close Browser
