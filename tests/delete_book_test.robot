*** Settings ***
Documentation       Verify delete book functionality

Variables           ../constants/constants.py

Library             SeleniumLibrary
Library             JSONLibrary
Library             Collections

Resource            ../resources/common.robot
Resource            ../page_objects/landing_page.resource
Resource            ../page_objects/profile_page.resource
Resource            ../page_objects/bookstore_page.resource
Resource            ../page_objects/login_page.resource
Resource            ../services/book_service.robot
Resource            ../services/user_service.robot

Suite Setup         Global Setup
Suite Teardown      Global Teardown
Test Setup          Test Setup
Test Teardown       Test Teardown

*** Variables ***
${USER_DATA_FILE}    ${EXECDIR}/data/credentials.json
${BOOK_DATA_FILE}    ${EXECDIR}/data/delete_book_data.json

*** Keywords ***
Setup Delete Book
    [Documentation]    Setup for delete book test
    ${user_data} =    Load JSON From File    ${USER_DATA_FILE}
    ${USER_ID_LIST} =    Get Value From Json    ${user_data}    $.['user-01'].user_id
    ${USER_ID} =    Get From List    ${USER_ID_LIST}    0
    Set Suite Variable    ${USER_ID}
    ${USERNAME_LIST} =    Get Value From Json    ${user_data}    $.['user-01'].username
    ${USERNAME} =    Get From List    ${USERNAME_LIST}    0
    Set Suite Variable    ${USERNAME}
    ${PASSWORD_LIST} =    Get Value From Json    ${user_data}    $.['user-01'].password
    ${PASSWORD} =    Get From List    ${PASSWORD_LIST}    0
    Set Suite Variable    ${PASSWORD}
    ${token}=    Get Token    ${USERNAME}    ${PASSWORD}
    Set Suite Variable    ${TOKEN}
    ${book_data} =    Load JSON From File    ${BOOK_DATA_FILE}
    ${isbns} =    Get Value From Json    ${book_data}    $.isbn
    FOR    ${isbn}    IN    @{isbns}
        Delete Book    ${TOKEN}    ${USER_ID}    ${isbn}
        Add Book    ${TOKEN}    ${USER_ID}    ${isbn}
    END
    ${book_title} =    Get Value From Json    ${book_data}    $.title
    ${BOOK_TITLE} =    Get From List    ${book_title}    0
    Set Suite Variable    ${BOOK_TITLE}
    Test Setup

*** Test Cases ***
Delete Book Test
    [Documentation]    Verify that a book can be deleted successfully
    [Setup]    Setup Delete Book
    Wait Until Keyword Succeeds    20s    3s    Go To Bookstore Page
    Wait Until Keyword Succeeds    20s    3s    Go To Login Page
    Login With Valid Credentials    ${USERNAME}    ${PASSWORD}
    Delete Book From Collection    ${BOOK_TITLE}
    ${message}=    Confirm Delete Book From Collection
    Should Be Equal As Strings    ${message}    ${DELETE_BOOK_SUCCESS_MESSAGE}
    Collection does not contain book    ${BOOK_TITLE}