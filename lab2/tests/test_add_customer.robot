*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/variables.robot

*** Test Cases ***
Ajouter Nouveau Client
    Open Browser    ${URL_LOGIN}    ${BROWSER}
    Maximize Browser Window
    Input Text    id=email-id    ${EMAIL}
    Input Text    id=password    ${PASSWORD}
    Click Button  id=submit-id
    Wait Until Location Contains    customers.html    10s

    Click Link    xpath=//a[@id='new-customer' or text()='New Customer']
    Wait Until Location Contains    add-customer.html    10s

    Input Text    id=EmailAddress    client.test@example.com
    Input Text    id=FirstName       John
    Input Text    id=LastName        Doe
    Input Text    id=City            Dakar
    Select From List By Value    id=StateOrRegion    CA
    Click Element    xpath=//input[@name='gender' and @value='male']
    Click Element    xpath=//input[@name='promos-name']

    Click Button    xpath=//button[@type='submit']

    # Attente explicite du message succès sur la page de la liste clients
    Wait Until Page Contains    New customer added.    timeout=15s

    Capture Page Screenshot
    [Teardown]    Close Browser
