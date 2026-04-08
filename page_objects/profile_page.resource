*** Settings ***
Documentation       Profile Page

Library             SeleniumLibrary
Resource            ../page_components/navigation_bar.resource
Resource            ../page_components/search_table.resource
Resource            ../page_components/confirm_popup.resource
Resource            ../page_components/alert.resource


*** Keywords ***
Delete Book From Collection
    [Arguments]    ${title}
    ${locator}=    Set Variable    //a[contains(text(), "${title}")]/ancestor::tr//span[contains(@id, "delete")]
    Wait Until Element Is Visible    ${locator}
    Click Element    ${locator}

Confirm Delete Book From Collection
    Confirm Action
    ${message}=    Accept Alert
    RETURN    ${message}

Collection does not contain book
    [Arguments]    ${title}
    Wait Until Element Is Visible    id:submit
    Element Should Not Be Visible    xpath://a[contains(text(), '${title}')]