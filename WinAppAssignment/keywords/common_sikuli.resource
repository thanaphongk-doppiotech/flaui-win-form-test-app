*** Keywords ***

Click element when ready
    [Arguments]     ${image}  ${x}=0  ${y}=0  ${time_out}=${SHORT_TIMEOUT}

    SikuliLibrary.Wait Until Screen Contain     ${image}  ${time_out}
    ${coordinate}  SikuliLibrary.Click     ${image}  ${x}  ${y}
    RETURN      ${coordinate}

Verify element is existing
    [Arguments]     ${image}  ${time_out}=${SHORT_TIMEOUT}

    SikuliLibrary.Wait Until Screen Contain     ${image}  ${time_out}
    SikuliLibrary.Screen Should Contain         ${image}

Input text by replace all when ready
    [Arguments]     ${image}  ${text}  ${time_out}=${SHORT_TIMEOUT}

    SikuliLibrary.Wait Until Screen Contain     ${image}  ${time_out}
    SikuliLibrary.Click                         ${image}
    SikuliLibrary.Type With Modifiers           A  CTRL
    SikuliLibrary.Type With Modifiers           ${text}
    # SikuliLibrary.Input Text                    ${image}  ${text}

Region index value adjustment
    [Arguments]     ${region}  ${adjust_array}

    ${adjusted_region}   BuiltIn.Create List

    FOR  ${num}  IN RANGE  0  4
        ${new}  BuiltIn.Evaluate  ${region[${num}]} + ${adjust_array[${num}]}
        Collections.Append To List      ${adjusted_region}  ${new}
    END

    BuiltIn.Log To Console      ${adjusted_region}
    RETURN      ${adjusted_region}