*** Variables ***

${complex.tab_complex}                  //TabItem[@Name="Complex Controls"]

${complex.tv_treeview1}                 //Tree[@AutomationId="treeView1"]

${complex.tree_replace_name}            //TreeItem[@Name="${REPLACE_TEXT}"]
${complex.tree_lvl1a}                   //TreeItem[@Name="Lvl1 a"]
${complex.tree_lvl2a}                   //TreeItem[@Name="Lvl2 a"]

${complex.dgv_table1}                   //Table[@AutomationId="dataGridView"]
${complex.dgv_row_index}                //Header[@Name="Row ${REPLACE_TEXT}"]

${complex.dgv_col_name_value}           //Edit[@Name="Name Row ${REPLACE_TEXT}, Not sorted."]
${complex.dgv_col_number_value}         //Edit[@Name="Number Row ${REPLACE_TEXT}, Not sorted."]
${complex.dgv_col_is_checked_value}     //CheckBox[@Name="IsChecked Row ${REPLACE_TEXT}"]