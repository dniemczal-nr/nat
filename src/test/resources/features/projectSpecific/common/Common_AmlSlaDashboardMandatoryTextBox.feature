@all
@common
@P2
@Common_AmlSlaDashboardModifications
@Common_AmlSlaDashboardUMandatoryTextBox

Feature: [DNBPLATMIG-6265][DASHBOARDS] AML/CDD/WLM Scenarios SLA: add a mandatory text box required for auditing

  Background:
    Given I open environment

  @DNBPLATMIG-6265
  Scenario: Initial test
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    And I click button with text: "AML Scenarios SLA"
    And I click button with label: "Add New Scenario"
    And I enter value: "TEST01" to text field: "V_SCENARIO_CODE"
    And I enter value: "TEST01 - Test Scenario" to text field: "V_SCENARIO_NAME"
    And I enter value: "10" to text field: "V_SLA_DAYS"
    And I select value: "Working Day" from dropdown list: "V_WORKING_DAYS"
    And I select value: "PBNO - Norway PB" from tokenized list with name: "DNB_AML_Scenarios_SLA_AddOrgunitCode_1_tokenised_dropdown_DNB_AML_Scenarios_SLA_AddNewScenarioForMassAction"
    And I select value: "PMNO - Norway PM" from tokenized list with name: "DNB_AML_Scenarios_SLA_AddOrgunitCode_1_tokenised_dropdown_DNB_AML_Scenarios_SLA_AddNewScenarioForMassAction"
    And I click button with label: "Add Scenario"
    Then I see message with text: "CFG-10021 - Comment is mandatory."
    When I click button with label: "Add New Scenario"
    And I enter value: "The new scenario was added for OrgUnits: PBNO and PMNO." to text field: "V_SCENARIO_COMMENT"
    And I click button with label: "Add Scenario"
    And I add column "Last Comment" to Table
    And I enter value: "TEST01" to filter field: "Scenario Code"
    Then I see "2" rows in table with ID: "DNB_AML_Scenarios_SLA_MatchingConditions_interactiveListTable_wrapper"
    When I click button with label: "Audit Log"
    And I click button with text: "Submit"
    Then I see "2" rows in table with ID: "DNB_AML_Scenarios_SLA_MatchingAuditLog_listTable"

  @DNBPLATMIG-6265
  Scenario: Long comment test
      When I log into application by login: "admin" and password: "password"
      And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
      And I click button with text: "AML Scenarios SLA"
      And I click button with label: "Add New Scenario"
      And I enter value: "AUTO_TEST_02" to text field: "V_SCENARIO_CODE"
      And I enter value: "AUTO_TEST02 - Test Scenario" to text field: "V_SCENARIO_NAME"
      And I enter value: "20" to text field: "V_SLA_DAYS"
      And I select value: "Working Day" from dropdown list: "V_WORKING_DAYS"
      And I enter value: "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque eu, pretium quis, sem. Nulla consequat massa quis enim. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Nullam dictum felis eu pede mollis pretium. Integer tincidunt. Cras dapibus. Vivamus elementum semper nisi. Aenean vulputate eleifend tellus. Aenean leo ligula, porttitor eu, consequat vitae, eleifend ac, enim. Aliquam lorem ante, dapibus in, viverra quis, feugiat a, tellus. Phasellus viverra nulla ut metus varius laoreet. Quisque rutrum. Aenean imperdiet. Etiam ultricies nisi vel augue. Curabitur ullamcorper ultricies nisi. Nam eget dui. Etiam rhoncus. Maecenas tempus, tellus eget condimentum rhoncus, sem quam semper libero, sit amet adipiscing sem neque sed ipsum. Nam quam nunc, blandit vel, luctus pulvinar, hendrerit id, lorem. Maecenas nec odio et ante tincidunt tempus. Donec vitae sapien ut libero venenatis faucibus. Nullam quis ante. Etiam sit amet orci eget eros faucibus tincidunt. Duis leo. Sed fringilla mauris sit amet nibh. Donec sodales sagittis magna. Sed consequat, leo eget bibendum sodales, augue velit cursus nunc, quis gravida magna mi a libero. Fusce vulputate eleifend sapien. Vestibulum purus quam, scelerisque ut, mollis sed, nonummy id, metus. Nullam accumsan lorem in dui. Cras ultricies mi eu turpis hendrerit fringilla. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; In ac dui quis mi consectetuer lacinia. Nam pretium turpis et arcu. Duis arcu tortor, suscipit eget, imperdiet nec, imperdiet iaculis, ipsum. Sed aliquam ultrices mauris. Integer ante arcu, accumsan a, consectetuer eget, posuere ut, mauris. Praesent adipiscing. Phasellus ullamcorper ipsum rutrum nunc. Nunc nonummy metus. Vestibulum volutpat pretium libero. Cras id dui. Aenean ut eros et nisl sagittis vestibulum. Nullam nulla eros, ultricies sit amet, nonummy id, imperdiet feugiat, pede. Sed lectus. Donec mollis hendrerit risus. Phasellus nec sem in justo pellentesque facilisis. Etiam imperdiet imperdiet orci. Nunc nec neque. Phasellus leo dolor, tempus non, auctor et, hendrerit quis, nisi. Curabitur ligula sapien, tincidunt non, euismod vitae, posuere imperdiet, leo. Maecenas malesuada. Praesent congue erat at massa. Sed cursus turpis vitae tortor. Donec posuere vulputate arcu. Phasellus accumsan cursus velit. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Sed aliquam, nisi quis porttitor congue, elit erat euismod orci, ac placerat dolor lectus quis orci. Phasellus consectetuer vestibulum elit. Aenean tellus metus, bibendum sed, posuere ac, mattis non, nunc. Vestibulum fringilla pede sit amet augue. In turpis. Pellentesque posuere. Praesent turpis. Aenean posuere, tortor sed cursus feugiat, nunc augue blandit nunc, eu sollicitudin urna dolor sagittis lacus. Donec elit libero, sodales nec, volutpat a, suscipit non, turpis. Nullam sagittis. Suspendisse pulvinar, augue ac venenatis condimentum, sem libero volutpat nibh, nec pellentesque velit pede quis nunc. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Fusce id purus. Ut varius tincidunt libero. Phasellus dolor. Maecenas vestibulum mollis diam. Pellentesque ut neque. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. In dui magna, posuere eget, vestibulum et, tempor auctor, justo. In ac felis quis tortor malesuada pretium. Pellentesque auctor neque nec urna. Proin sapien ipsum, porta a, auctor quis, euismod ut, mi. Aenean viverra rhoncus pede. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Ut non enim eleifend felis pretium feugiat. Vivamus quis mi. Phasellus a est. Phas" to text field: "V_SCENARIO_COMMENT"
      And I select value: "PBNO - Norway PB" from tokenized list with name: "DNB_AML_Scenarios_SLA_AddOrgunitCode_1_tokenised_dropdown_DNB_AML_Scenarios_SLA_AddNewScenarioForMassAction"
      And I select value: "PMNO - Norway PM" from tokenized list with name: "DNB_AML_Scenarios_SLA_AddOrgunitCode_1_tokenised_dropdown_DNB_AML_Scenarios_SLA_AddNewScenarioForMassAction"
      And I click button with label: "Add Scenario"
      And I add column "Last Comment" to Table
      And I enter value: "AUTO_TEST_02" to filter field: "Scenario Code"
      Then I see "2" rows in table with ID: "DNB_AML_Scenarios_SLA_MatchingConditions_interactiveListTable_wrapper"