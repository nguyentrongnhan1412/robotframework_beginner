*** Settings ***
Documentation       Practice Form Popup
Variables           ../constants/constants.py
Library             SeleniumLibrary
Library             DateTime
Library             String

*** Variables ***
${POPUP_TITLE}        xpath://div[contains(@class, 'modal-title')]
${NAME_FIELD}               xpath://td[text()='Student Name']/following-sibling::td
${EMAIL_FIELD}              xpath://td[text()='Student Email']/following-sibling::td
${MOBILE_FIELD}             xpath://td[text()='Mobile']/following-sibling::td
${GENDER_FIELD}             xpath://td[text()='Gender']/following-sibling::td
${BIRTH_DATE_FIELD}         xpath://td[text()='Date of Birth']/following-sibling::td
${SUBJECTS_FIELD}           xpath://td[text()='Subjects']/following-sibling::td
${HOBBIES_FIELD}            xpath://td[text()='Hobbies']/following-sibling::td
${PICTURE_FIELD}            xpath://td[text()='Picture']/following-sibling::td
${ADDRESS_FIELD}            xpath://td[text()='Address']/following-sibling::td
${STATE_AND_CITY_FIELD}     xpath://td[text()='State and City']/following-sibling::td
${CLOSE_BUTTON}       id:closeLargeModal

*** Keywords ***
Popup Title Is As Expected
    Wait Until Element Is Visible    ${POPUP_TITLE}
    Element Text Should Be    ${POPUP_TITLE}    ${REGISTER_SUCCESS_MESSAGE}

Birth Date Field Is As Expected
    [Arguments]    ${birth_date}
    ${expected_birth_date}=    Convert Date    ${birth_date}    result_format=%d %B,%Y    date_format=%d/%m/%Y
    Element Text Should Be    ${BIRTH_DATE_FIELD}    ${expected_birth_date}

Address Field Is As Expected
    [Arguments]    ${address}
    ${expected_address}=    Replace String Using Regexp    ${address}    \\s+    ${SPACE}
    Element Text Should Be    ${ADDRESS_FIELD}    ${expected_address}

Register Form Popup Is Displayed With All Correct Data
    [Arguments]    ${first_name}    ${last_name}    ${email}    ${gender}    ${phone}    ${birth_date}    ${subject}    ${hobbies}    ${picture}    ${address}    ${state}    ${city}
    Popup Title Is As Expected
    Element Text Should Be    ${NAME_FIELD}    ${first_name} ${last_name}
    Element Text Should Be    ${EMAIL_FIELD}    ${email}
    Element Text Should Be    ${MOBILE_FIELD}    ${phone}
    Element Text Should Be    ${GENDER_FIELD}    ${gender}
    Birth Date Field Is As Expected    ${birth_date}
    Element Text Should Be    ${SUBJECTS_FIELD}    ${subject}
    Element Text Should Be    ${HOBBIES_FIELD}    ${hobbies}
    Element Text Should Be    ${PICTURE_FIELD}    ${picture}
    Address Field Is As Expected    ${address}
    Element Text Should Be    ${STATE_AND_CITY_FIELD}    ${state} ${city}

Register Form Popup Is Displayed With Correct Required Data
    [Arguments]    ${first_name}    ${last_name}    ${gender}    ${phone}
    Popup Title Is As Expected
    Element Text Should Be    ${NAME_FIELD}    ${first_name} ${last_name}
    Element Text Should Be    ${MOBILE_FIELD}    ${phone}
    Element Text Should Be    ${GENDER_FIELD}    ${gender}
