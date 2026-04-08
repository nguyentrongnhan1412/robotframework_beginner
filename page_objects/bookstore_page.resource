*** Settings ***
Documentation       Book Store Page

Library             SeleniumLibrary
Resource            ../page_components/navigation_bar.resource
Resource            ../page_components/search_table.resource

*** Variables ***
${LOGIN_BUTTON}     id:login

*** Keywords ***
Go To Profile Page
    Select Book Store Menu
    Select Profile Option

Go To Login Page
    Scroll Element Into View    ${LOGIN_BUTTON}
    Wait Until Element Is Enabled    ${LOGIN_BUTTON}
    Click Element    ${LOGIN_BUTTON}

Search Book By Title
    [Arguments]    ${title}
    Search With Keyword    ${title}
    ${titles}=    Get All Titles
    RETURN    ${titles}