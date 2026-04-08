*** Settings ***
Documentation       Calendar Component

Library             Collections
Library             String
Library             SeleniumLibrary


*** Variables ***
@{MONTHS}
...                 January
...                 February
...                 March
...                 April
...                 May
...                 June
...                 July
...                 August
...                 September
...                 October
...                 November
...                 December
${MONTH_SELECT}     css:select[class$='month-select']
${YEAR_SELECT}      css:select[class$='year-select']
${DAYS_XPATH}
...                 //div[contains(@class, 'week')]
...                 /div[contains(@class, 'day') and not(contains(@class, 'outside-month'))]


*** Keywords ***
Select Date
    [Arguments]    ${date}

    ${date_parts}=    Split String    ${date}    /
    ${day}=    Get From List    ${date_parts}    0
    ${month}=    Get From List    ${date_parts}    1
    ${year}=    Get From List    ${date_parts}    2
    Select Year    ${year}
    Select Month    ${month}
    Select Day    ${day}

Select Year
    [Arguments]    ${year}
    Select From List By Value    ${YEAR_SELECT}    ${year}

Select Month
    [Arguments]    ${month}
    ${month_index}=    Convert To Integer    ${month}
    ${index}=    Evaluate    ${month_index} - 1
    ${month_name}=    Get From List    ${MONTHS}    ${index}
    Wait Until Element Is Enabled    ${MONTH_SELECT}
    Select From List By Label    ${MONTH_SELECT}    ${month_name}

Select Day
    [Arguments]    ${day}
    ${formatted_day}=    Convert To Integer    ${day}
    VAR    ${day_element_xpath}=    ${DAYS_XPATH}\[normalize-space()='${formatted_day}']
    Wait Until Element Is Enabled    ${day_element_xpath}
    Click Element    ${day_element_xpath}
