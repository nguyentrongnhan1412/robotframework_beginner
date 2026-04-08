*** Settings ***
Documentation       Landing Page

Library             SeleniumLibrary


*** Variables ***
${FORM_CARD}            xpath://h5[text()='Forms']/..
${BOOKSTORE_CARD}       xpath://h5[text()='Book Store Application']/..


*** Keywords ***

Go To Home Page
    Wait Until Element Is Enabled    ${FORM_CARD}
    Click Element    ${FORM_CARD}

Go To Bookstore Page
    Execute JavaScript    window.scrollBy(0, document.body.scrollHeight);
    Wait Until Element Is Visible    ${BOOKSTORE_CARD}
    Wait Until Element Is Enabled    ${BOOKSTORE_CARD}
    Click Element    ${BOOKSTORE_CARD}
