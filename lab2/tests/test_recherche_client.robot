*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/variables.robot

*** Test Cases ***
Recherche Client Par Nom
    Open Browser    ${URL_LOGIN}    ${BROWSER}
    Input Text      id=email-id     ${EMAIL}
    Input Text      id=password     ${PASSWORD}
    Click Button    id=submit-id
    Wait Until Location Contains    customers.html
    Input Text      xpath=//input[@placeholder='Search']    John
    Sleep           1s
    Page Should Contain             John
    Capture Page Screenshot
    Close Browser
