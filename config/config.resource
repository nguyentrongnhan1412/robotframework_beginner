*** Settings ***
Library     OperatingSystem
Library     String


*** Keywords ***
Load Env
    Evaluate    __import__('dotenv').load_dotenv()

    ${BROWSER}=    Get Environment Variable    BROWSER    Edge
    ${WEB_URL}=    Get Environment Variable    WEB_URL    https://demoqa.com/
    ${API_URL}=    Get Environment Variable    API_URL    https://demoqa.com/
    ${TIMEOUT}=    Get Environment Variable    TIMEOUT    10
    ${TIMEOUT}=    Set Variable    ${TIMEOUT}s

    Set Suite Variable    ${BROWSER}
    Set Suite Variable    ${WEB_URL}
    Set Suite Variable    ${API_URL}
    Set Suite Variable    ${TIMEOUT}
