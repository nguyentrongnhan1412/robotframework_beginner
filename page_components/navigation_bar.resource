*** Settings ***
Documentation       Navigation Bar Component

Library             SeleniumLibrary


*** Variables ***
${FORM_MENU}                xpath://div[@class='accordion']/./div[@class='element-group']/descendant::div[text()='Forms']
${PRACTICE_FORM_OPTION}     xpath://span[contains(text(), 'Practice Form')]
${BOOKSTORE_MENU}           xpath://div[@class='element-group']/descendant::div[text()='Book Store Application']
${PROFILE_OPTION}           xpath://span[contains(text(), 'Profile')]


*** Keywords ***
Select Form Menu
    Wait Until Element Is Enabled    ${FORM_MENU}
    Click Element    ${FORM_MENU}

Select Practice Form Option
    Wait Until Element Is Enabled    ${PRACTICE_FORM_OPTION}
    Click Element    ${PRACTICE_FORM_OPTION}

Select Book Store Menu
    Wait Until Element Is Enabled    ${BOOKSTORE_MENU}
    Click Element    ${BOOKSTORE_MENU}

Select Profile Option
    Wait Until Element Is Enabled    ${PROFILE_OPTION}
    Click Element    ${PROFILE_OPTION}
