*** Settings ***
Resource        ${CURDIR}/../resources/common_import.resource

Test Setup      SikuliLibrary.Add Image Path        ${CURDIR}/../resources/sikuli/images
Test Teardown   FlaUILibrary.Close Application      ${pid}

*** Test Cases ***
Assignment_2
    # 1. Open app
    common.Open windows application from path  ${APP_PATH}

    # 2. ทำการ input ชื่อตัวเองลงไปใน Test Label    
    common_sikuli.Input text by replace all when ready  ${simple.tb_test_img}  ${user.name}

    # 3. ทำการ Select Item 1 ใน ListItem (อยู่ข้างบน txt field ที่เหมือน password)
    ${dropdown_coordinate}  common_sikuli.Click element when ready  ${simple.cbb_test_img}  x=55
    common_sikuli.Click element when ready  ${simple.cbb_test_expanded_img}  y=1
    SikuliLibrary.Press Special Key         TAB     # hack, clear blue highlight from dropdown
    #     3.1 Verify ว่าหลังจากเลือกแล้ว Item 1 แสดงขึ้นมา และทำการไฮไลท์
    # SikuliLibrary.Set Ocr Text Read     ${TRUE}
    ${text_region}  common_sikuli.Region index value adjustment     ${dropdown_coordinate}  ${simple.cbb_test_adj_region}
    ${selected_text}  SikuliLibrary.Read Text From Region           ${text_region}
    SikuliLibrary.Highlight Region      ${text_region}  3
    BuiltIn.Should Be Equal             ${list.item1.name}  ${selected_text}
    BuiltIn.Log To Console              \n>> ${list.item1.name} = ${selected_text}


    # 4. ทำการ Adjust ค่า Spinner ให้เป็น 2
    
    ${spinner_coordinate}  common_sikuli.Click element when ready  ${simple.spn_test}
    FOR    ${number}    IN RANGE    0    2
        SikuliLibrary.Press Special Key         UP
    END
    SikuliLibrary.Press Special Key         TAB     # hack, clear cursor
    
    #     4.1 Verify ว่าตัว Spinner นั้นเป็น 2 และทำการไฮไลท์
    ${spn_text_region}  common_sikuli.Region index value adjustment     ${spinner_coordinate}  ${simple.spn_test_adj_region}
    ${spn_text}  SikuliLibrary.Read Text From Region                    ${spn_text_region}
    SikuliLibrary.Highlight Region      ${spn_text_region}  3
    BuiltIn.Should Be Equal             '${2}'  '${spn_text}'
    BuiltIn.Log To Console              \n>> '${2}' = '${spn_text}'

    # 5. Close app
    # Handle at Test Teardown

    debug