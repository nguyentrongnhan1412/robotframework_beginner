*** Settings ***
Documentation       Verify the Student Registration Form with different data inputs

Library             SeleniumLibrary
Library             FakerLibrary
Resource            ../resources/common.robot
Resource            ../page_objects/landing_page.resource
Resource            ../page_objects/home_page.resource
Resource            ../page_objects/practice_form_page.resource
Resource            ../generators/dynamic_value_generator.resource
Resource            ../page_objects/practice_form_popup.resource

Suite Setup         Global Setup
Suite Teardown      Global Teardown
Test Setup          Test Setup
Test Teardown       Test Teardown


*** Test Cases ***
Register Student With All Fields Test
    [Documentation]    Verify that a student can be registered successfully with all fields filled

    Go To Home Page

    Go To Practice Form Page

    ${first_name}    ${last_name}
    ...    ${email}    ${gender}
    ...    ${phone}
    ...    ${birth_date}    ${subject}    ${hobbies}
    ...    ${address}=    Generate Fake Student Data

    Register Student With All Fields
    ...    ${first_name}    ${last_name}
    ...    ${email}    ${gender}
    ...    ${phone}
    ...    ${birth_date}    ${subject}    ${hobbies}
    ...    test.jpg    ${address}
    ...    NCR    Delhi
    
    Register Form Popup Is Displayed With All Correct Data
    ...    ${first_name}    ${last_name}
    ...    ${email}    ${gender}
    ...    ${phone}
    ...    ${birth_date}    ${subject}    ${hobbies}
    ...    test.jpg    ${address}
    ...    NCR    Delhi

Register Student With Required Fields Test
    [Documentation]    Verify that a student can be registered successfully with only required fields filled

    Go To Home Page

    Go To Practice Form Page

    ${first_name}    ${last_name}
    ...    ${email}    ${gender}
    ...    ${phone}
    ...    ${birth_date}    ${subject}    ${hobbies}
    ...    ${address}=    Generate Fake Student Data

    Register Student With Required Fields
    ...    ${first_name}    ${last_name}
    ...    ${gender}    ${phone}
    
    Register Form Popup Is Displayed With Correct Required Data
    ...    ${first_name}    ${last_name}
    ...    ${gender}    ${phone}
