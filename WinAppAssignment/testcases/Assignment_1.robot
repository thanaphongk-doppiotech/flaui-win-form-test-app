*** Settings ***
Resource        ${CURDIR}/../resources/common_import.resource

Test Setup      SikuliLibrary.Add Image Path        ${CURDIR}/../resources/sikuli/images
Test Teardown   FlaUILibrary.Close Application      ${pid}



*** Test Cases ***
Assignment_1

    # 1. Open app
    common.Open windows application from path  ${APP_PATH}

    # 2. ทำการ input ชื่อตัวเองลงไปใน Test Label
    simple_control_page.Input text to test textbox  ${simple.tb_test}  ${user.name}

    # 3. ทำการติ๊ก Checkbox ที่ชื่อว่า Test Checkbox
    simple_control_page.Set Checkbox State  ${simple.cb_test}  ${TRUE}
    #    3.1 Verify ว่า checkbox นั้นถูกติ๊ก
    simple_control_page.Verify checkbox is checked  ${simple.cb_test}

    # 4. Select radio button อันไหนก็ได้
    simple_control_page.Select radio button  ${simple.rb_button1}
    #    4.1 Verify ว่า radio button นั้นถูก select
    simple_control_page.Verify radio button is selected  ${simple.rb_button1}

    # 5. ทำการ scroll ตัวเข็มไปด้านซ้ายหรือขวา อย่างใดอย่างหนึ่ง       --> no idea, might be Drag And Drop
    simple_control_page.Set slider value  ${simple.slider}  ${slider.value}
    
    # 6. เปิด dropdown กล่องบนขวาสุดเลือก Item 1 --> Expand Combobox even ExpandCollapsePattern is support
    # simple_control_page.Expand dropdown  ${simple.cbb_top_right}
    common.Click element when ready  ${simple.cbb_top_right}  # ${simple.cbb_top_right_btn}  # very slow because of xpath?
    simple_control_page.Select dropdown item by name  ${simple.cbb_top_right}  ${list.item1.name}
    #   6.1 Verify ว่า กล่องนั้นแสดง Item 1
    simple_control_page.Verify dropdown was selected item  ${simple.cbb_top_right}  ${list.item1.name}
    simple_control_page.Click to focus at slider  ${simple.slider}  # hack, collapse dropdown
    # simple_control_page.Collapse dropdown  ${simple.cbb_top_right}  # collapse not work also

    # 7. กดเปิด calendar (Using sikuli)
    simple_control_page.Open calendar
    #    7.1 Verify ว่ามีการเปิด calendar แล้ว (Using sikuli)
    simple_control_page.Verify calendar was open
    simple_control_page.Open calendar  # Hack, close calendar

    # 8. Switch to Complex Controls on navbar
    complex_control_page.Switch tab to Complex Controls  ${complex.tab_complex}
    #    8.1 Verify ว่าหน้าถูกเปลี่ยนไปเป็นหน้า Complex Controls
    complex_control_page.Verify Complex Controls was opened  ${complex.tab_complex}

    # 9. ทำการเปิด Tree ของ Lvl1 a
    ${item}  Set Variable       N:${tree.lvl1a.name}  #->N:${tree.lvl1a.lvl2a.name}
    complex_control_page.Expand tree item  ${complex.tv_treeview1}  ${item}
    #     9.1 Verify ว่ามี Subtree Lvl2 a แสดงขึ้นมา
    complex_control_page.Verify tree item by name is existing  ${complex.tv_treeview1}   ${tree.lvl1a.lvl2a.name}

    # 10. ทำการ Get ข้อมูล rows แรกของ Table และ Log ค่าออกมา
    # ! handler execution failed: ElementNotAvailableException:  ---> System.Runtime.InteropServices.COMException: An event was unable to invoke any of the subscribers (Exception from HRESULT: 0x80040201)
    # complex_control_page.Select grid row at index  ${complex.dgv_table1}  1
    
    complex_control_page.Click grid row by index  ${complex.dgv_row_index}  0
    # SelectionPattern is not support, have to find another way to get text
    complex_control_page.Print table row data by index  0

    # 11. Close application
    # handled on Test Teardown

    debug