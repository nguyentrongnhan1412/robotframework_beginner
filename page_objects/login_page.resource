*** Settings ***
Documentation       Login Page

Library             SeleniumLibrary
Resource            ../page_components/navigation_bar.resource

*** Variables ***
${USER_NAME_FIELD}      id:userName
${PASSWORD_FIELD}       id:password
${LOGIN_BUTTON}         id:login

*** Keywords ***
Login With Valid Credentials
    [Arguments]    ${username}    ${password}
    Wait Until Element Is Visible    ${USER_NAME_FIELD}
    Input Text    ${USER_NAME_FIELD}    ${username}
    Input Text    ${PASSWORD_FIELD}    ${password}
    Click Element    ${LOGIN_BUTTON}