*** Settings ***
Documentation       Confirm Popup

Library             SeleniumLibrary

*** Variables ***
${CONFIRM_ACTION_BUTTON}    id:closeSmallModal-ok

*** Keywords ***
Confirm Action
    Wait Until Element Is Enabled    ${CONFIRM_ACTION_BUTTON}
    Click Element    ${CONFIRM_ACTION_BUTTON}