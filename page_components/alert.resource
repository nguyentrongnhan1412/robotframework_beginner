*** Settings ***
Documentation       Alert

Library             SeleniumLibrary

*** Keywords ***

Accept Alert
    ${text}=  Handle Alert  
    RETURN    ${text}
