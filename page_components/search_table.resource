*** Settings ***
Documentation       Search Table Component

Library             Collections
Library             String
Library             SeleniumLibrary

*** Variables ***
${SEARCH_INPUT}         id:searchBox
${SEARCH_RECORD}        css:div[class*="rt-td"] a


*** Keywords ***
Search With Keyword
    [Arguments]    ${keyword}
    Wait Until Element Is Enabled    ${SEARCH_INPUT}
    Input Text    ${SEARCH_INPUT}    ${keyword}
    

Get All Titles
    ${records}=    Get WebElements    ${SEARCH_RECORD}
    @{titles}=    Create List
    FOR    ${record}    IN    @{records}
        Wait Until Element Is Visible    ${record}
        ${title}=    Get Text    ${record}
        Append To List    ${titles}    ${title}
    END
    RETURN    ${titles}

All Search Results Contain Keyword
    [Arguments]    ${keyword}
    ${titles}=    Get All Titles
    FOR    ${title}    IN    @{titles}
        Should Contain    ${title}    ${keyword}
    END