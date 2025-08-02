*** Settings ***
Library           AppiumLibrary

Variables        ../Variables/Variables.py
Variables        ../Variables/Locator.py

*** Keywords ***
Open Application MyApp
    Open Application       ${REMOTE_URL}   platformName=${PLATFORM_NAME}    deviceName=${DEVICE_NAME}    automationName=${AUTOMATION_NAME}    appPackage=${APP_PACKAGE}    appActivity=${APP_ACTIVITY}
    
Enter username
    Wait Until Element Is Visible    ${USERNAME}    10
    Click Element    ${USERNAME}
    Input Text    ${USERNAME}    johnd
    
Enter password
    Wait Until Element Is Visible    ${PASSWORD}    10
    Click Element    ${PASSWORD}
    Input Password    ${PASSWORD}    m38rmF$

Log In
    Wait Until Element Is Visible    ${LOGIN}    10
    Click Element    ${LOGIN}
    
Fill the Form
    Wait Until Element Is Visible    ${FORM_TITLE}    10
    Capture Page Screenshot
    Click Element                    ${FORM_TITLE}
    Input Text                      ${FORM_TITLE}    Manteau d'hiver chaud

    Wait Until Element Is Visible    ${FORM_PRICE}    10
    Capture Page Screenshot
    Click Element                    ${FORM_PRICE}
    Input Text                      ${FORM_PRICE}    79.99

    Wait Until Element Is Visible    ${FORM_DESCRIPTION}    10
    Capture Page Screenshot
    Click Element                    ${FORM_DESCRIPTION}
    Input Text                      ${FORM_DESCRIPTION}    Manteau imperméable avec doublure polaire, idéal pour l'hiver.

    Wait Until Element Is Visible    ${FORM_CATEGORIE}    10
    Capture Page Screenshot
    Click Element                    ${FORM_CATEGORIE}
    Input Text                      ${FORM_CATEGORIE}    vêtements

    Wait Until Element Is Visible    ${FORM_URL}    10
    Capture Page Screenshot
    Click Element                    ${FORM_URL}
    Input Text                      ${FORM_URL}    "C:\Users\ohkas\Downloads\téléchargement.jpg"

    Wait Until Element Is Visible    ${FORM_BUTTON_ADD}    10
    Capture Page Screenshot
    Click Element                    ${FORM_BUTTON_ADD}
