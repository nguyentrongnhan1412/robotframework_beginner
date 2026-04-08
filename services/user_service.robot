*** Settings ***
Documentation       User Service
Library     REST

*** Keywords ***
Get Token
    [Arguments]    ${username}    ${password}
    ${payload}=    Create Dictionary    userName=${username}    password=${password}
    POST    ${API_URL}/Account/v1/GenerateToken    ${payload}
    ${token}=    String    response body token
    RETURN    ${token}[0]
