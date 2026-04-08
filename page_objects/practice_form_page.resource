*** Settings ***
Documentation       Practice Form Page

Library             SeleniumLibrary
Resource            ../page_components/calendar.resource


*** Variables ***
${FIRST_NAME_INPUT}         id:firstName
${LAST_NAME_INPUT}          id:lastName
${EMAIL_INPUT}              id:userEmail
${MOBILE_INPUT}             id:userNumber
${DATE_OF_BIRTH_INPUT}      id:dateOfBirthInput
${SUBJECT_INPUT}            id:subjectsInput
${UPLOAD_PICTURE_BUTTON}    id:uploadPicture
${CURRENT_ADDRESS_INPUT}    id:currentAddress
${STATE_DROPDOWN}           xpath://div[contains(text(), 'State')]/ancestor::div[contains(@class, 'control')]
${CITY_DROPDOWN}            xpath://div[contains(text(), 'City')]/ancestor::div[contains(@class, 'control')]
${SUBMIT_BUTTON}            id:submit


*** Keywords ***
Select Hobby
    [Arguments]    ${hobby}
    Click Element    xpath://label[text()='${hobby}']/preceding-sibling::input

Select Date Of Birth
    [Arguments]    ${date}
    Click Element    ${DATE_OF_BIRTH_INPUT}
    Select Date    ${date}

Input Subject
    [Arguments]    ${subject}
    Input Text    ${SUBJECT_INPUT}    ${subject}
    Wait Until Element Is Enabled
    ...    xpath://div[contains(@class, 'subjects-auto-complete__option') and text()='${subject}']
    Click Element    xpath://div[contains(@class, 'subjects-auto-complete__option') and text()='${subject}']

Upload Picture
    [Arguments]    ${picture}
    Choose File    ${UPLOAD_PICTURE_BUTTON}    ${EXECDIR}/data/${picture}

Select State And City
    [Arguments]    ${state}    ${city}
    Scroll Element Into View    ${STATE_DROPDOWN}
    Click Element    ${STATE_DROPDOWN}
    Wait Until Element Is Enabled
    ...    //div[@id='stateCity-wrapper']/descendant::div[contains(@class, 'option') and text()='${state}']
    Click Element    //div[@id='stateCity-wrapper']/descendant::div[contains(@class, 'option') and text()='${state}']
    Wait Until Element Is Enabled    ${CITY_DROPDOWN}
    Click Element    ${CITY_DROPDOWN}
    Wait Until Element Is Enabled
    ...    //div[@id='stateCity-wrapper']/descendant::div[contains(@class, 'option') and text()='${city}']
    Click Element    //div[@id='stateCity-wrapper']/descendant::div[contains(@class, 'option') and text()='${city}']

Register Student With All Fields
    [Arguments]
    ...    ${firstName}
    ...    ${lastName}
    ...    ${email}
    ...    ${gender}
    ...    ${mobile}
    ...    ${dateOfBirth}
    ...    ${subject}
    ...    ${hobbies}
    ...    ${uploadPicture}
    ...    ${currentAddress}
    ...    ${state}
    ...    ${city}
    Input Text    ${FIRST_NAME_INPUT}    ${firstName}
    Input Text    ${LAST_NAME_INPUT}    ${lastName}
    Input Text    ${EMAIL_INPUT}    ${email}
    Select Radio Button    gender    ${gender}
    Input Text    ${MOBILE_INPUT}    ${mobile}
    Select Date Of Birth    ${dateOfBirth}
    Input Subject    ${subject}
    Select Hobby    ${hobbies}
    Upload Picture    ${uploadPicture}
    Input Text    ${CURRENT_ADDRESS_INPUT}    ${currentAddress}
    Select State And City    ${state}    ${city}
    Click Element    ${SUBMIT_BUTTON}

Register Student With Required Fields
    [Arguments]
    ...    ${firstName}
    ...    ${lastName}
    ...    ${gender}
    ...    ${mobile}
    Input Text    ${FIRST_NAME_INPUT}    ${firstName}
    Input Text    ${LAST_NAME_INPUT}    ${lastName}
    Select Radio Button    gender    ${gender}
    Input Text    ${MOBILE_INPUT}    ${mobile}
    Click Element    ${SUBMIT_BUTTON}