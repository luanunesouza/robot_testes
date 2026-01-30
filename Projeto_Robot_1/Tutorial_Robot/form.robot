*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${Input_name}           id:firstName
${Input_email}          id:userEmail
#${Label_gender_male}    xpath=//label[@for='gender-radio-1']
${Input_mobile}         id:userNumber 
${Input_birth}          id:dateOfBirthInput
${Input_subjects}       id:subjectsInput
#${Checkbox_hobbies}     class:custom-control-input
#${Checkbox_sports}      id:hobbies-checkbox-1
#${Checkbox_music}       css=label[for="hobbies-checkbox-3"]
${Input_picture}        id:uploadPicture
${Input_state}          id:state
${Input_city}           id:city
${button_submit}        id:submit


*** Keywords ***
Abrir navegador e acessar o site
    Open Browser   https://demoqa.com/automation-practice-form  Chrome

Maximizar janela
    Maximize Browser Window

Remover Anuncios
    Execute JavaScript
    ...    document.querySelectorAll(
    ...    "iframe[src*='googlesyndication'], div[id^='google_ads']"
    ...    ).forEach(e => e.remove());


Selecionar Genero Masculino
    Execute JavaScript    document.getElementById("gender-radio-1").checked = true;

Selecionar Birth Date
    Click Element   id=dateOfBirthInput
    Press Keys      id=dateOfBirthInput    CTRL+A
    Press Keys      id=dateOfBirthInput    BACKSPACE
    Input Text      id=dateOfBirthInput    17 Oct 1987
    Press Keys      id=dateOfBirthInput    ENTER

Selecionar Hobbies
    Execute JavaScript    document.getElementById("hobbies-checkbox-3").checked = true;

Should Be Selected    id=hobbies-checkbox-3

Selecionar state
    Execute JavaScript
    ...    document.querySelector("#state input").focus();
    Input Text      css=#state input    NCR
    Press Keys      css=#state input   

Selecionar city
    Execute JavaScript
    ...    document.querySelector("#city input").focus();
    Input Text      css=#city input    Delhi
    Press Keys      css=#city input    ENTER

Preencher campos
    Input Text                      ${Input_name}           Saul Hudson
    Input Text                      ${Input_email}          slash@gunsandroses.com
    Selecionar Genero Masculino
    Input Text                      ${Input_mobile}         55 11 987654321
    Selecionar Birth Date
    Selecionar Hobbies
    Choose File                     ${Input_picture}        C:\\Users\\Vericoders\\Desktop\\Seu_Madruga.jpg    
    Selecionar State
    Selecionar City
    
Clicar em Submit
    Click Button  ${button_submit}

Fechar navegador
    Close Browser


*** Test Cases ***
Cenário 1: Preencher formulário
    Abrir navegador e acessar o site
    Remover anuncios
    Maximizar janela
    Preencher campos
    Clicar em Submit
    Fechar navegador