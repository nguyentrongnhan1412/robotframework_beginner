*** Settings ***
Documentation       Common

Library     SeleniumLibrary
Resource    ../config/config.resource


*** Keywords ***
Global Setup
    Load Env
    Set Selenium Timeout    ${TIMEOUT}

Global Teardown
    Close All Browsers

Test Setup
    Open Browser    ${WEB_URL}    ${BROWSER}
    Maximize Browser Window

Test Teardown
    Capture Page Screenshot    ${SUITE_DOCUMENTATION}/${TEST_NAME}.png
    Close Browser


