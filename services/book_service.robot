*** Settings ***
Documentation       Book Service
Library     REST

*** Keywords ***
Add Book
    [Arguments]    ${token}    ${userId}    ${isbn}
    Set Headers    {"Authorization": "Bearer ${token}"}
    ${isbnEntry}=    Create Dictionary    isbn=${isbn}
    ${collectionOfIsbns}=    Create List    ${isbnEntry}
    ${payload}=    Create Dictionary    userId=${userId}    collectionOfIsbns=${collectionOfIsbns}
    POST    ${API_URL}/BookStore/v1/Books    ${payload}

Delete Book
    [Arguments]    ${token}    ${userId}    ${isbn}
    Set Headers    {"Authorization": "Bearer ${token}"}
    ${payload}=    Create Dictionary    userId=${userId}    isbn=${isbn}
    DELETE    ${API_URL}/BookStore/v1/Book    ${payload}