*** Settings ***
Documentation       Verify search book functionality

Library             SeleniumLibrary
Library             JSONLibrary
Resource            ../resources/common.robot
Resource            ../page_objects/landing_page.resource
Resource            ../page_objects/bookstore_page.resource
Suite Setup         Global Setup
Suite Teardown      Global Teardown
Test Setup          Test Setup
Test Teardown       Test Teardown

*** Variables ***
${BOOK_DATA_FILE}    ${EXECDIR}/data/search_book_data.json

*** Test Cases ***
Search Book By Title Test
    [Documentation]    Verify that search book by title works correctly
    ${json_data} =    Load JSON From File    ${BOOK_DATA_FILE}
    ${title_list} =        Get Value From Json    ${json_data}    $.title
    FOR    ${title}    IN    @{title_list}
        Go To Bookstore Page
        Search Book By Title    ${title}
        All Search Results Contain Keyword    ${title}
    END