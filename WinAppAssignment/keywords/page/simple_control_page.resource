*** Keywords ***

Input text to test textbox
    [Arguments]     ${locator}  ${text}  ${time_out}=${SHORT_TIMEOUT}

    common.Input when element when ready  ${locator}  ${text}  ${time_out}

Set checkbox state
    [Arguments]     ${locator}  ${enable}=${TRUE}  ${time_out}=${SHORT_TIMEOUT}

    common.Toggle checkbox element when ready  ${locator}  ${enable}  ${time_out}

Verify checkbox is checked
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    ${is_checked}    common.Get checkbox state when ready   ${locator}  ${time_out}
    BuiltIn.Should Be Equal     ${TRUE}  ${is_checked}
    BuiltIn.Log To Console      \n>> Checkbox is checked

Select radio button
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    common.Select radio button when ready  ${locator}  ${time_out}

Verify radio button is selected
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    ${is_selected}     common.Get radio button state when ready  ${locator}  ${time_out}
    BuiltIn.Should Be Equal     ${TRUE}  ${is_selected}
    BuiltIn.Log To Console      \n>> Radio button was selected

Expand dropdown
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}
    
    common.Expand combobox when ready  ${locator}  ${time_out}

Collapse dropdown
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    BuiltIn.Sleep  ${SHORT_SLEEP}  # for debug 
    common.Collapse combobox when ready  ${locator}  ${time_out}

Select dropdown item by name
    [Arguments]     ${locator}  ${name}  ${time_out}=${SHORT_TIMEOUT}

    common.Select combobox by name when ready      ${locator}  ${name}  ${time_out}

Verify dropdown was selected item
    [Arguments]     ${locator}  ${item}  ${time_out}=${SHORT_TIMEOUT}

    ${data}  common.Get combobox selected text when ready      ${locator}  ${time_out}
    Collections.List Should Contain Value       ${data}  ${item}
    BuiltIn.Log To Console      \n>> Dropdown was selected item

Open calendar
    [Arguments]     ${time_out}=${SHORT_TIMEOUT}

    common_sikuli.Click element when ready  ${simple.dtp_dt_picker1}  ${time_out}

Verify calendar was open
    [Arguments]     ${time_out}=${SHORT_TIMEOUT}

    common_sikuli.Verify element is existing   ${simple.dtp_dt_panel}  ${time_out}
    BuiltIn.Log To Console      \n>> Calendar openned

Get slider value property
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    ${value}  common.Get element property by action when ready  ${locator}  ${property.value.action}  ${time_out}
    RETURN      ${value}

Click to focus at slider
    [Arguments]     ${locator}  ${time_out}=${SHORT_TIMEOUT}

    common.Click element when ready     ${locator}  ${time_out}

Set slider value
    [Documentation]     Set slider value by get value first, then calc how many differrent with value need.
    ...                 \nThen press arrow left/right to reach the value needed.
    ...                 \n*Note: Require to focus at slider first.
    [Arguments]     ${locator}  ${value}  ${time_out}=${SHORT_TIMEOUT}

    ${current_value}  simple_control_page.Get slider value property     ${locator}  ${time_out}

    # Round: 12 --> 10, 16 --> 20
    ${value}            BuiltIn.Evaluate    round(${value} / 10) * 10

    # To use for loop press N times
    ${times}            BuiltIn.Evaluate    (${value} - ${current_value}) / 10
    # To determine press LEFT if negative OR RIGHT if positive
    ${is_negative}      Evaluate    ${times} < 0
    # Convert to absolute value
    ${abs_times}        BuiltIn.Evaluate    abs(${times})

    # Click slider to focus
    simple_control_page.Click to focus at slider  ${locator}  ${time_out}
    BuiltIn.Sleep       1

    FOR  ${number}   IN RANGE   0  ${abs_times}
        IF  ${is_negative}
            # FlaUILibrary.Press Key      LEFT
            SikuliLibrary.Press Special Key         LEFT
        ELSE
            # FlaUILibrary.Press Key      RIGHT
            SikuliLibrary.Press Special Key         RIGHT
        END
    END