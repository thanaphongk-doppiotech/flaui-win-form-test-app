*** Keywords ***

Switch tab to Complex Controls
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    common.Click element when ready  ${locator}  ${time_out}

Verify Complex Controls was opened
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    ${is_selected}  common.Get element property by action when ready  ${locator}  ${property.is_selected.action}  ${time_out}
    BuiltIn.Should Be Equal     ${TRUE}  ${is_selected}
    BuiltIn.Log To Console      \n>> Complexs Controls tab is opened

Expand tree item
    [Arguments]     ${locator}  ${item}  ${time_out}=${SHORT_TIMEOUT}

    common.Expand tree item when ready         ${locator}  ${item}

Click tree item by name
    [Arguments]     ${locator}  ${name}  ${time_out}=${SHORT_TIMEOUT}

    ${locator}  String.Replace String       ${locator}  ${REPLACE_TEXT}  ${name}
    common.Click element when ready         ${locator}  ${time_out}

Verify tree item by name is existing
    [Arguments]     ${locator}  ${name}  ${time_out}=${SHORT_TIMEOUT}

    common.Verify tree item is visible when ready       ${locator}  ${name}
    BuiltIn.Log To Console      \n>> tree item: ${name} is visible

Select grid row at index
    [Arguments]     ${locator}  ${index}  ${multiselect}=${FALSE}  ${time_out}=${SHORT_TIMEOUT}

    common.Select grid row by index when ready  ${locator}  ${index}  ${multiselect}  ${time_out}

Click grid row by index
    [Arguments]     ${locator}  ${index}  ${time_out}=${SHORT_TIMEOUT}

    ${locator}  String.Replace String       ${locator}  ${REPLACE_TEXT}  ${index}
    common.Click element when ready  ${locator}

Print table row data by index
    [Arguments]     ${index}  ${time_out}=${SHORT_TIMEOUT}

    ${name_loc}         String.Replace String       ${complex.dgv_col_name_value}  ${REPLACE_TEXT}  ${index}
    ${number_loc}       String.Replace String       ${complex.dgv_col_number_value}  ${REPLACE_TEXT}  ${index}
    ${is_checked_loc}   String.Replace String       ${complex.dgv_col_is_checked_value}  ${REPLACE_TEXT}  ${index}

    ${name}             common.Get element property by action when ready  ${name_loc}  ${property.value.action}  ${time_out}
    ${number}           common.Get element property by action when ready  ${number_loc}  ${property.value.action}  ${time_out}
    ${is_checked_loc}   common.Get element property by action when ready  ${is_checked_loc}  ${property.value.action}  ${time_out}

    @{row_data}         BuiltIn.Set Variable        ${name}  ${number}  ${is_checked_loc}

    # ${grid_data}  common.Get value of selected grid row when ready  ${locator}
    BuiltIn.Log To Console      \n>> ${row_data}