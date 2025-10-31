*** Settings ***
Library    SeleniumLibrary
Library    Dialogs
Test Setup    Open Browser    ${site}    chrome
Test Teardown    Close All Browsers

*** Variables ***
${site}          https://www.rockauto.com/en/catalog/abarth
${chek_ano}   (//td[@class='niconspace ncollapsedicon']//a)[1]
${chek_ano_segundo}     (//td[@class='niconspace ncollapsedicon']//a)[3]
${check_cooling}    (//td[@class='niconspace ncollapsedicon']//a)[3]
${check_coolanr}    (//td[@class='niconspace ncollapsedicon']//a)[3]
${acessar_produto}    (//span[contains(@class,'collapsed input-border')]//span)[3]
${selecionar_produto}   //div[@id='ddrepl[optionchoice[364]][list-item][2][inner]']
*** Keywords ***

Acessar o site
    Go To    ${site}
    Pause Execution

Acessar o ano
    Wait Until Element Is Visible    ${chek_ano}
    Click Element    ${chek_ano}
    Pause Execution

Acessar o segundo ano
    Wait Until Element Is Visible    ${chek_ano_segundo}
    Click Element    ${chek_ano_segundo}
    Pause Execution

Acessar o sistema de arrefecimento
    Wait Until Element Is Visible    ${check_cooling}
    Click Element    ${check_cooling}
    Pause Execution

Acessar o sistema de arrefecimento2
    Wait Until Element Is Visible    ${check_coolanr}
    Click Element    ${check_coolanr}
    Pause Execution

Acessar o produto
    Wait Until Element Is Visible    ${acessar_produto}
    Click Element    ${acessar_produto}
    Pause Execution
    Sleep    2s
Selecionar produto
    Wait Until Element Is Visible    ${selecionar_produto}
    Click Element    ${selecionar_produto}
    Pause Execution
*** Test Cases ***
Teste 01
    [Documentation]    Esse teste serve para acessar o site rockauto
    [Tags]    rockauto
    Acessar o site
    Acessar o ano
    Acessar o segundo ano
    Acessar o sistema de arrefecimento
    Acessar o sistema de arrefecimento2
    Acessar o produto
    Selecionar produto
