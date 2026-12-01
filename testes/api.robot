*** Settings ***
Documentation     Testes de API REST usando a API pública JSONPlaceholder.
Library           RequestsLibrary
Library           Collections
Suite Setup       Create Session    api    https://jsonplaceholder.typicode.com

*** Test Cases ***
Buscar usuario existente
    [Tags]    smoke    api
    ${resp}=    GET On Session    api    /users/1
    Status Should Be    200    ${resp}
    Should Be Equal     ${resp.json()}[name]    Leanne Graham

Buscar usuario inexistente retorna 404
    [Tags]    api
    ${resp}=    GET On Session    api    /users/9999    expected_status=404
    Status Should Be    404    ${resp}

Criar nova postagem
    [Tags]    api
    ${body}=    Create Dictionary    title=Teste    body=Robot Framework    userId=${1}
    ${resp}=    POST On Session    api    /posts    json=${body}
    Status Should Be    201    ${resp}
    Dictionary Should Contain Key    ${resp.json()}    id
    Should Be Equal    ${resp.json()}[title]    Teste
