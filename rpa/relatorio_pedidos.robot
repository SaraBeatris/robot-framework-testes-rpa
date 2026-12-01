*** Settings ***
Documentation     Robô de RPA: lê um arquivo de pedidos, calcula o total por cliente
...               e gera um relatório em PDF. Roda 100% offline.
Library           RPA.Tables
Library           RPA.PDF
Library           Collections

*** Variables ***
${ARQUIVO}      ${CURDIR}/dados/pedidos.csv
${SAIDA}        ${OUTPUT_DIR}/relatorio_pedidos.pdf

*** Tasks ***
Gerar relatorio de pedidos
    ${pedidos}=    Ler Pedidos Do Arquivo
    ${totais}=     Calcular Total Por Cliente    ${pedidos}
    Gerar PDF Do Relatorio    ${totais}
    Log    Relatorio gerado em ${SAIDA}

*** Keywords ***
Ler Pedidos Do Arquivo
    ${tabela}=    Read Table From Csv    ${ARQUIVO}    header=True
    RETURN    ${tabela}

Calcular Total Por Cliente
    [Arguments]    ${pedidos}
    ${totais}=    Create Dictionary
    FOR    ${pedido}    IN    @{pedidos}
        ${valor}=    Evaluate    ${pedido}[Quantidade] * ${pedido}[Preco]
        ${atual}=    Get From Dictionary    ${totais}    ${pedido}[Cliente]    default=${0}
        Set To Dictionary    ${totais}    ${pedido}[Cliente]=${atual + ${valor}}
    END
    RETURN    ${totais}

Gerar PDF Do Relatorio
    [Arguments]    ${totais}
    ${linhas}=    Set Variable    ${EMPTY}
    FOR    ${cliente}    ${total}    IN    &{totais}
        ${linhas}=    Catenate    ${linhas}    <tr><td>${cliente}</td><td>R$ ${{'%.2f' % $total}}</td></tr>
    END
    ${html}=    Catenate
    ...    <h1>Relatorio de Pedidos</h1>
    ...    <table border="1"><tr><th>Cliente</th><th>Total</th></tr>${linhas}</table>
    Html To Pdf    ${html}    ${SAIDA}
