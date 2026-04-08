*** Settings ***
Documentation       Dynamic Value Generator

Library             DateTime
Library             String
Library             FakerLibrary


*** Variables ***
@{GENDERS}      Male    Female    Other
@{SUBJECTS}     Maths    Computer Science    Physics    Chemistry    English
@{HOBBIES}      Sports    Reading    Music


*** Keywords ***
Generate Date Of Birth
    ${start_date} =    Convert Date    01/01/1900    result_format=datetime    date_format=%d/%m/%Y
    ${end_date} =    Convert Date    31/12/2100    result_format=datetime    date_format=%d/%m/%Y
    ${date_obj} =    FakerLibrary.Date Between    start_date=${start_date}    end_date=${end_date}
    ${formatted_date} =    Convert Date    ${date_obj}    result_format=%d/%m/%Y
    RETURN    ${formatted_date}

Generate Fake Student Data
    ${first_name} =    FakerLibrary.First Name
    ${last_name} =    FakerLibrary.Last Name
    ${email} =    FakerLibrary.Email
    ${phone} =    FakerLibrary.Numerify    text=##########
    ${address} =    FakerLibrary.Address
    ${gender} =    Random Element    ${GENDERS}
    ${birth_date} =    Generate Date Of Birth
    ${subject} =    Random Element    ${SUBJECTS}
    ${hobbies} =    Random Element    ${HOBBIES}
    RETURN    ${first_name}    ${last_name}
    ...    ${email}    ${gender}
    ...    ${phone}    ${birth_date}
    ...    ${subject}    ${hobbies}    ${address}
