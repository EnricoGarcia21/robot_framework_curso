*** Settings ***
Library    SeleniumLibrary
Library    Dialogs
Test Setup    Open Browser    ${site}    chrome
Test Teardown    Close All Browsers

*** Variables ***
${site}          https://demoqa.com/automation-practice-form
${check_home}    //h1[normalize-space(text())='Practice Form']

*** Keywords ***
Acessar o site
    Go To    ${site}
    Pause Execution

Preencher nome
    Wait Until Element Is Visible    ${check_home}
    Scroll Element Into View    //input[@placeholder='First Name']
    Input Text    //input[@placeholder='First Name']    Enrico
    Input Text    //input[@placeholder='Last Name']     Garcia
    Pause Execution

Preencher email
    Wait Until Element Is Visible    ${check_home}
    Input Text    //input[@id='userEmail']    example@example.com
    Pause Execution

Preencher sexo
    Wait Until Element Is Visible    ${check_home}
    Click Element    //label[text()='Male']
    Pause Execution

Preencher dataNascimento
    Wait Until Element Is Visible    ${check_home}
    Click Element    //input[@id='dateOfBirthInput']
    # Seleciona o ano e o mês
    Select From List By Value    //select[@class='react-datepicker__year-select']    1995
    Select From List By Value    //select[@class='react-datepicker__month-select']   5
    Click Element    //div[contains(@class,'react-datepicker__day') and text()='21']
    Pause Execution

*** Test Cases ***
Teste 01
    [Documentation]    Esse teste serve para preencher formulário
    [Tags]    forms
    Acessar o site
    Wait Until Element Is Visible    ${check_home}
    Preencher nome
    Preencher email
    Preencher sexo
    Preencher dataNascimento
