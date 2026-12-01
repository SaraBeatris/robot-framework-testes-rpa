*** Settings ***
Documentation     Testes de login na aplicação de demonstração The Internet (Herokuapp).
Library           SeleniumLibrary
Test Teardown     Close Browser

*** Variables ***
${URL}        https://the-internet.herokuapp.com/login
${BROWSER}    headlesschrome
${USUARIO}    tomsmith
${SENHA}      SuperSecretPassword!

*** Test Cases ***
Login com credenciais validas
    [Tags]    smoke    web
    Open Browser       ${URL}    ${BROWSER}
    Input Text         id:username    ${USUARIO}
    Input Password     id:password    ${SENHA}
    Click Button       css:button[type="submit"]
    Wait Until Page Contains    You logged into a secure area!

Login com senha invalida
    [Tags]    web
    Open Browser       ${URL}    ${BROWSER}
    Input Text         id:username    ${USUARIO}
    Input Password     id:password    senhaerrada
    Click Button       css:button[type="submit"]
    Wait Until Page Contains    Your password is invalid!
