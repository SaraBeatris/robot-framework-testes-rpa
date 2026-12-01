*** Settings ***
Documentation     Teste orientado a dados: o mesmo cenário executado com várias entradas.
Library           SeleniumLibrary
Test Template     Login Deve Falhar Com
Test Tags         web

*** Variables ***
${URL}        https://the-internet.herokuapp.com/login
${BROWSER}    headlesschrome

*** Test Cases ***         USUARIO     SENHA                   MENSAGEM
Usuario vazio              ${EMPTY}    SuperSecretPassword!    Your username is invalid!
Usuario inexistente        maria       SuperSecretPassword!    Your username is invalid!
Senha incorreta            tomsmith    abc123                  Your password is invalid!

*** Keywords ***
Login Deve Falhar Com
    [Arguments]    ${usuario}    ${senha}    ${mensagem}
    Open Browser       ${URL}    ${BROWSER}
    Input Text         id:username    ${usuario}
    Input Password     id:password    ${senha}
    Click Button       css:button[type="submit"]
    Wait Until Page Contains    ${mensagem}
    [Teardown]    Close Browser
