*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/variables.robot

*** Test Cases ***
Accès à la fiche client
    Open Browser    ${URL_LOGIN}    ${BROWSER}
    Input Text      id=email-id     ${EMAIL}
    Input Text      id=password     ${PASSWORD}
    Click Button    id=submit-id
    Wait Until Location Contains    customers.html
    # Cliquer sur le lien "détails" à côté du nom "John"
    Click Element   xpath=//td[contains(text(), 'John')]/following-sibling::td/a[1]
    Wait Until Location Contains    user.html
    Page Should Contain             User Profile
    Capture Page Screenshot
    Close Browser
