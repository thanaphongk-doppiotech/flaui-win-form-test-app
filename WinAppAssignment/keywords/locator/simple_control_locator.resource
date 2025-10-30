*** Variables ***

${simple.tb_test}               //Edit[@AutomationId="TextBox"]
${simple.cb_test}               //CheckBox[@AutomationId="SimpleCheckBox"]
${simple.rb_button1}            //RadioButton[@AutomationId="RadioButton1"]
${simple.slider}                //Slider[@AutomationId="Slider"]
${simple.cbb_top_right}         //ComboBox[@AutomationId="NonEditableCombo"]
${simple.cbb_top_right_btn}     //ComboBox[@AutomationId="NonEditableCombo"]//Button[@Name="Open"]

${simple.dtp_dt_picker1}        dt_picker_btn.png=${DEFAULT_THRESHOLD}
${simple.dtp_dt_panel}          calendar_open.png=${DEFAULT_THRESHOLD}

${simple.tb_test_img}                   test_textbox.png=${DEFAULT_THRESHOLD}
${simple.cbb_test_img}                  combobox.png=${DEFAULT_THRESHOLD}
${simple.cbb_test_expanded_img}         combobox_expand.png=${DEFAULT_THRESHOLD}
${simple.spn_test}                      test_spinner.png=${DEFAULT_THRESHOLD}

@{simple.cbb_test_adj_region}           3  7  -66  -11
@{simple.spn_test_adj_region}           53  6  -105  -11