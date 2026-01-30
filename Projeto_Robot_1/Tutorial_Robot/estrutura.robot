*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${Variavel1}  teste
${Variavel2}  hhh
${Variavel3}  123456


*** Keywords ***
bertura de navegador
Abrir site do google
    Open Browser   http://www.google.com  chrome

Fechar navegador    
    Close Browser

Abrir site da Vericode
    Open Browser   http://www.vericode.com.br  chrome


*** Test Cases ***
Cenário 1: Teste de a
    Abrir site do google
    Fechar navegador


Cenário 2: Abrir o site da Vericode
    Abrir site da Vericode
    Fechar navegador


