*** Keywords ***

Open windows application from path
    [Arguments]     ${path}=${APP_PATH}

    ${pid}  FlaUILibrary.Launch Application             ${path}
    FlaUILibrary.Wait For Application Handle By Pid     ${pid}
    BuiltIn.Set Global Variable     ${pid}  ${pid}

Input when element when ready
    [Arguments]     ${locator}  ${input_text}  ${time_out}=${SHORT_TIMEOUT}

    FlaUILibrary.Wait Until Element Exist       ${locator}  ${time_out}
    FlaUILibrary.Set Text To Textbox            ${locator}  ${input_text}

Toggle checkbox element when ready
    [Arguments]     ${locator}  ${enable}=${TRUE}  ${time_out}=${SHORT_TIMEOUT}

    FlaUILibrary.Wait Until Element Exist       ${locator}  ${time_out}
    FlaUILibrary.Set Checkbox State             ${locator}  ${enable}

Get checkbox state when ready
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    FlaUILibrary.Wait Until Element Exist               ${locator}  ${time_out}
    ${is_checked}    FlaUILibrary.Get Checkbox State     ${locator}
    RETURN      ${is_checked}

Select radio button when ready
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    FlaUILibrary.Wait Until Element Exist       ${locator}  ${time_out}
    FlaUILibrary.Select Radiobutton             ${locator}

Get radio button state when ready
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    FlaUILibrary.Wait Until Element Exist                   ${locator}  ${time_out}
    ${is_selected}    FlaUILibrary.Get Radiobutton State    ${locator}
    RETURN      ${is_selected}

Expand combobox when ready
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    FlaUILibrary.Wait Until Element Exist       ${locator}  ${time_out}

    FlaUILibrary.Focus                          ${locator}
    BuiltIn.Sleep                               ${SHORT_SLEEP}
    FlaUILibrary.Expand Combobox                ${locator}
    BuiltIn.Sleep                               ${SHORT_SLEEP}

Collapse combobox when ready
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    FlaUILibrary.Wait Until Element Exist       ${locator}  ${time_out}
    FlaUILibrary.Collapse Combobox              ${locator}

Select combobox by name when ready
    [Arguments]     ${locator}  ${name}  ${time_out}=${SHORT_TIMEOUT}

    FlaUILibrary.Wait Until Element Exist       ${locator}  ${time_out}
    FlaUILibrary.Select Combobox Item By Name   ${locator}  ${name}

Get combobox selected text when ready
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    FlaUILibrary.Wait Until Element Exist                           ${locator}  ${time_out}
    ${data}  FlaUILibrary.Get All Selected Texts From Combobox      ${locator}
    RETURN      ${data}

Click element when ready
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    FlaUILibrary.Wait Until Element Exist     ${locator}  ${time_out}
    FlaUILibrary.Click     ${locator}

Get element property by action when ready
    [Arguments]     ${locator}  ${action}  ${time_out}=${SHORT_TIMEOUT}

    FlaUILibrary.Wait Until Element Exist       ${locator}  ${time_out}
    ${property}  FlaUILibrary.Get Property From Element      ${locator}  ${action}
    RETURN      ${property}

Expand tree item when ready
    [Arguments]     ${locator}  ${item}  ${time_out}=${SHORT_TIMEOUT}

    FlaUILibrary.Wait Until Element Exist       ${locator}  ${time_out}
    FlaUILibrary.Expand Treeitem                ${locator}  ${item}

Verify tree item is visible when ready
    [Arguments]     ${locator}  ${name}  ${time_out}=${SHORT_TIMEOUT}

    FlaUILibrary.Wait Until Element Exist       ${locator}  ${time_out}
    FlaUILibrary.Treeitem Should Be Visible     ${locator}  ${name}

Select grid row by index when ready
    [Arguments]     ${locator}  ${index}  ${multiselect}=${FALSE}  ${time_out}=${SHORT_TIMEOUT}

    FlaUILibrary.Wait Until Element Exist       ${locator}  ${time_out}

    FlaUILibrary.Focus                          ${locator}
    BuiltIn.Sleep                               ${time_out}

    FlaUILibrary.Select Grid Row By Index       ${locator}  ${index}  ${multiselect}

Get value of selected grid row when ready
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    FlaUILibrary.Wait Until Element Exist       ${locator}  ${time_out}
    ${data}  FlaUILibrary.Get Selected Grid Rows         ${locator}
    RETURN      ${data}