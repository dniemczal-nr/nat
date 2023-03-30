@all
@common
@P2
@CaseScreenDetailsBAU
Feature: [BAU][P2] Case Screen Details

  Background:
    Given I open environment

  @DNBES-19
  Scenario: Case Screen - Want related cases present if the same customer is linked to other cases
    Then I am on login page
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerId: "98010500000"
    And I click on link with text: "Case Details"
    And I store value in field: "CASE_NAME"
    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerId: "98010500000"
    And I select Entities tab in Assemble and View Case Information menu and go to: "Related Cases"
    And I see tab with label: "Related Cases (1)"
    And I see value: "[CASE_NAME]" in field: "ASSOC_CASE_NAME" in row: "1" in section: "Related Cases (1)"
    And I logout from application

  @DNBES-15
  @DNBES-51
  @DNBES-282
  @DNBES-22
  Scenario: Case Screen - The Accounts should have tick boxes before the Account ID
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case from Home Page by toolbar button with caseNarrative: "Test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    Then I select value: "CUSTOMER_ID" from "SELECT_FIRST_CUSTOMER_NAME_WITH_ACCOUNTS" having "COUNT(account_id) > 1"
    And I link Case to New Customer as Main Subject with customerId: "[CUSTOMER_ID]"
    And I select menu option: "Group Work->All Cases" to call screen
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
    And I click icon button with hint: "Link an account to the Case"
    And I enter value: "* " to text field: "ACCOUNT_NAME"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Accounts"
    And I store value in field: "ACCOUNT_NAME" in row: "1" in section name: "Matching Accounts"
    And I click on select check box in row: "2" in section name: "Matching Accounts"
    And I store value in field: "ACCOUNT_SOURCE_REF_ID" in row: "2" in section name: "Matching Accounts"
    And I click element by id: "DNB__SearchAccount_SearchResult_ToCase_1DNB_SaveAccountLinkToCaseBtn_110_spanicon"
    And I see success containing message: "Workflow action completed."
    And I see value: "[ACCOUNT_NAME]" in field: " ACCOUNT_NAME" in row: "1" in section: "Accounts"
#    And I see value: "[ACCOUNT_SOURCE_REF_ID]" in field: " ACCOUNT_SOURCE_REF_ID" in row: "2" in section: "Accounts"
    And I click icon button with hint: "Link an account to the Case"
    And I see section with name: "Existing Accounts"
    And I see value: "[ACCOUNT_NAME]" in field: " ACCOUNT_NAME" in row: "1" in section: "Existing Accounts"
#    And I see value: "[ACCOUNT_SOURCE_REF_ID]" in field: "ACCOUNT_SOURCE_REF_ID" in row: "2" in section: "Accounts"
    And I click element by id: "DNB__SearchAccount_SearchResult_ToCase_1DNB_CancelAccountLinkToCaseBtn10_spanicon"
    And I logout from application

  @DNBES-15
  @DNBES-51
  Scenario: Case Screen - The Accounts should have tick boxes before the Account ID (Link to existing Case)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case from Home Page by toolbar button with caseNarrative: "Test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I select menu option: "Back Office->Accounts" to call screen
    And I click button with label: "Clear"
#    Then I select value: "CUSTOMER_ID" from "SELECT_FIRST_CUSTOMER_NAME_WITH_ACCOUNTS" having "COUNT(account_id) > 1"
    And I enter value: "26801050000" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Accounts"
    And I store value in field: "ACCOUNT_NAME" in row: "1" in section name: "Matching Accounts"
    And I click on select check box in row: "2" in section name: "Matching Accounts"
    And I store value in field: "ACCOUNT_SOURCE_REF_ID" in row: "2" in section name: "Matching Accounts"
    And I click icon button with hint: "Link selected account(s) to an existing case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I see success containing message: "Workflow action completed."
    And I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
    And I see value: "[ACCOUNT_NAME]" in field: " ACCOUNT_NAME" in row: "1" in section: "Accounts"
#    And I see value: "[ACCOUNT_SOURCE_REF_ID]" in field: " ACCOUNT_SOURCE_REF_ID" in row: "2" in section: "Accounts"
    And I see value: "Showing 1 to 2 records" in field: "dataTables_info"
    And I logout from application

  @DNBES-15
  @DNBES-51
  Scenario: Case Screen - The Accounts should have tick boxes before the Account ID (Link to current Case)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case from Home Page by toolbar button with caseNarrative: "Test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Cases" to call screen
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I select menu option: "Back Office->Accounts" to call screen
#    Then I select value: "CUSTOMER_ID" from "SELECT_FIRST_CUSTOMER_NAME_WITH_ACCOUNTS" having "COUNT(account_id) > 1"
    And I enter value: "26801050000" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Accounts"
    And I store value in field: "ACCOUNT_NAME" in row: "1" in section name: "Matching Accounts"
    And I click on select check box in row: "2" in section name: "Matching Accounts"
    And I store value in field: "ACCOUNT_SOURCE_REF_ID" in row: "2" in section name: "Matching Accounts"
    And I click icon button with hint: "Link selected account(s) to the current case"
    And I see success containing message: "Workflow action completed."
    And I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
    And I see value: "[ACCOUNT_NAME]" in field: " ACCOUNT_NAME" in row: "1" in section: "Accounts"
#    And I see value: "[ACCOUNT_SOURCE_REF_ID]" in field: " ACCOUNT_SOURCE_REF_ID" in row: "2" in section: "Accounts"
    And I logout from application


  @DNBES-15
  @DNBES-51
  Scenario: Case Screen - The Accounts should have tick boxes before the Account ID (Create Case on selected accounts)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Back Office->Accounts" to call screen
    And I click button with label: "Clear"
#    Then I select value: "CUSTOMER_ID" from "SELECT_FIRST_CUSTOMER_NAME_WITH_ACCOUNTS" having "COUNT(account_id) > 1"
    And I enter value: "13801050000" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Accounts"
    And I store value in field: "ACCOUNT_NAME" in row: "1" in section name: "Matching Accounts"
    And I click on select check box in row: "2" in section name: "Matching Accounts"
    And I store value in field: "ACCOUNT_SOURCE_REF_ID" in row: "2" in section name: "Matching Accounts"
    And I click icon button with hint: "Create cases on selected account(s)"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    And I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
    And I see value: "[ACCOUNT_NAME]" in field: " ACCOUNT_NAME" in row: "1" in section: "Accounts"
#    And I see value: "[ACCOUNT_SOURCE_REF_ID]" in field: " ACCOUNT_SOURCE_REF_ID" in row: "2" in section: "Accounts"
    And I logout from application

  @DNBES-99
  Scenario: Case Screen - For all users, Timestamp column must be presented in External comment screen
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I select tab: "External Comment" in Assemble and View Case Information menu
    And I enter value: "Test" to text field: "DNB_EXTERNAL_COMMENT"
    And I click button with label: "Save"
    And I select tab: "Audit" in Assemble and View Case Information menu
    And I select value: "External Comment Update" from dropdown list with name: "DNB_ACTION_CASE"
    And I click icon button with hint: "Performed Between To Calendar Control"
    And I click button with label: "Today"
    And I store value in field: "ACTION_DATE_CASE_TO"
    And I click button with label: "Search"
    And I see part of value: "[ACTION_DATE_CASE_TO]" in field: "cell_DNB_AuditLogCase_Date" in row: "1" in section: "Audit Log"
    And I see part of value: "External Comment updated: Test." in field: "cell_EIM_AuditLog_CommentText" in row: "1" in section: "Audit Log"
    And I logout from application
    When I log into application by login: "testuser_casereadonly" and password: "Password1"
    And I go to Case with id: "[CASE_NAME]"
    And I select tab: "Audit" in Assemble and View Case Information menu
    And I select value: "External Comment Update" from dropdown list with name: "DNB_ACTION_CASE"
    And I click button with label: "Search"
#    And I see part of value: "[ACTION_DATE_TO]" in field: "cell_DNB_AuditLogCase_Date" in row: "1" in section: "Audit Log"
    And I see part of value: "External Comment updated: Test." in field: "cell_EIM_AuditLog_CommentText" in row: "1" in section: "Audit Log"
    And I logout from application

  @DNBES-95
  Scenario: Case Screen - Changes in the Audit Log
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I click on tab with label: "Audit Log"
    And I see following values in table in section with following name
      | VALUE                         | FIELD NAME                      | ROW NUMBER | SECTION NAME |
      | Create Case                   | cell_EIM_AuditLog_Action_4      | 1          | Audit Log    |
      | admin lastname                | cell_EIM_AuditLog_PerformedBy_4 | 1          | Audit Log    |
      | No Status                     | cell_EIM_AuditLog_FromStatus_4  | 1          | Audit Log    |
      | Under Investigation           | cell_EIM_AuditLog_ToStatus_4    | 1          | Audit Log    |
      | Further Investigation on Case | cell_EIM_AuditLog_Reason_4      | 1          | Audit Log    |
      | Creating Case                 | cell_EIM_AuditLog_CommentText_4 | 1          | Audit Log    |
    And I logout from application

  @DNBES-252
  Scenario: Case Screen - New domain AML - External Employee (Create Case Manually)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - External Employee", organizationUnit: "Norway Eiendom"
    And I see value: "AML - External Employee" in field: "DOMAIN_CODE"
    And I logout from application

  @DNBES-252
  Scenario: Case Screen - New domain AML - External Employee (Create Minor Group)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Minor Groups->Create Minor Group" to call screen
    And I enter value: "Test Minor Group" to text field: "NAME"
    And I select value: "AML - External Employee" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGUNIT"
    And I click button with label: "Save"
    And I select menu option: "Group Work->All Minor Groups" to call screen
    And I click button with label: "Clear"
    And I select value: "AML - External Employee" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I see value: "AML - External Employee" in field: "cell_EIM_TypeSubTypeCode_Internationalized" in row: "1" in section: "Matching Minor Groups"
    And I logout from application


  @DNBES-286
    @DNBPLATMIG-3338
  Scenario: [AC S4] Case Screen - Extend character limit to external comment section
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I select tab: "External Comment" in Assemble and View Case Information menu
    And I enter value: "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque eu, pretium quis, sem. Nulla consequat massa quis enim. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Nullam dictum felis eu pede mollis pretium. Integer tincidunt. Cras dapibus. Vivamus elementum semper nisi. Aenean vulputate eleifend tellus. Aenean leo ligula, porttitor eu, consequat vitae, eleifend ac, enim. Aliquam lorem ante, dapibus in, viverra quis, feugiat a, tellus. Phasellus viverra nulla ut metus varius laoreet. Quisque rutrum. Aenean imperdiet. Etiam ultricies nisi vel augue. Curabitur ullamcorper ultricies nisi. Nam eget dui. Etiam rhoncus. Maecenas tempus, tellus eget condimentum rhoncus, sem quam semper libero, sit amet adipiscing sem neque sed ipsum. Nam quam nunc, blandit vel, luctus pulvinar, hendrerit id, lorem. Maecenas nec odio et ante tincidunt tempus. Donec vitae sapien ut libero venenatis faucibus. Nullam quis ante. Etiam sit amet orci eget eros faucibus tincidunt. Duis leo. Sed fringilla mauris sit amet nibh. Donec sodales sagittis magna. Sed consequat, leo eget bibendum sodales, augue velit cursus nunc, quis gravida magna mi a libero. Fusce vulputate eleifend sapien. Vestibulum purus quam, scelerisque ut, mollis sed, nonummy id, metus. Nullam accumsan lorem in dui. Cras ultricies mi eu turpis hendrerit fringilla. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; In ac dui quis mi consectetuer lacinia. Nam pretium turpis et arcu. Duis arcu tortor, suscipit eget, imperdiet nec, imperdiet iaculis, ipsum. Sed aliquam ultrices mauris. Integer ante arcu, accumsan a, consectetuer eget, posuere ut, mauris. Praesent adipiscing. Phasellus ullamcorper ipsum rutrum nunc. Nunc nonummy metus. Vestibulum volutpat pretium libero. Cras id dui. Aenean ut eros et nisl sagittis vestibulum. Nullam nulla eros, ultricies sit amet, nonummy id, imperdiet feugiat, pede. Sed lectus. Donec mollis hendrerit risus. Phasellus nec sem in justo pellentesque facilisis. Etiam imperdiet imperdiet orci. Nunc nec neque. Phasellus leo dolor, tempus non, auctor et, hendrerit quis, nisi. Curabitur ligula sapien, tincidunt non, euismod vitae, posuere imperdiet, leo. Maecenas malesuada. Praesent congue erat at massa. Sed cursus turpis vitae tortor. Donec posuere vulputate arcu. Phasellus accumsan cursus velit. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Sed aliquam, nisi quis porttitor congue, elit erat euismod orci, ac placerat dolor lectus quis orci. Phasellus consectetuer vestibulum elit. Aenean tellus metus, bibendum sed, posuere ac, mattis non, nunc. Vestibulum fringilla pede sit amet augue. In turpis. Pellentesque posuere. Praesent turpis. Aenean posuere, tortor sed cursus feugiat, nunc augue blandit nunc, eu sollicitudin urna dolor sagittis lacus. Donec elit libero, sodales nec, volutpat a, suscipit non, turpis. Nullam sagittis. Suspendisse pulvinar, augue ac venenatis condimentum, sem libero volutpat nibh, nec pellentesque velit pede quis nunc. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Fusce id purus. Ut varius tincidunt libero. Phasellus dolor. Maecenas vestibulum mollis diam. Pellentesque ut neque. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. In dui magna, posuere eget, vestibulum et, tempor auctor, justo. In ac felis quis tortor malesuada pretium. Pellentesque auctor neque nec urna. Proin sapien ipsum, porta a, auctor quis, euismod ut, mi. Aenean viverra rhoncus pede. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Ut non enim eleifend felis pretium feugiat. Vivamus quis mi. Phasellus a est. Phas" to text field: "DNB_EXTERNAL_COMMENT"
    And I click button with label: "Save"
    When I run test for following jira stories: "DNBPLATMIG-3338"
    And I see text: "External Comment can not exceed maximum length of 9,999 characters." in section: "External Comment"
    And I see value: "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque eu, pretium quis, sem. Nulla consequat massa quis enim. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Nullam dictum felis eu pede mollis pretium. Integer tincidunt. Cras dapibus. Vivamus elementum semper nisi. Aenean vulputate eleifend tellus. Aenean leo ligula, porttitor eu, consequat vitae, eleifend ac, enim. Aliquam lorem ante, dapibus in, viverra quis, feugiat a, tellus. Phasellus viverra nulla ut metus varius laoreet. Quisque rutrum. Aenean imperdiet. Etiam ultricies nisi vel augue. Curabitur ullamcorper ultricies nisi. Nam eget dui. Etiam rhoncus. Maecenas tempus, tellus eget condimentum rhoncus, sem quam semper libero, sit amet adipiscing sem neque sed ipsum. Nam quam nunc, blandit vel, luctus pulvinar, hendrerit id, lorem. Maecenas nec odio et ante tincidunt tempus. Donec vitae sapien ut libero venenatis faucibus. Nullam quis ante. Etiam sit amet orci eget eros faucibus tincidunt. Duis leo. Sed fringilla mauris sit amet nibh. Donec sodales sagittis magna. Sed consequat, leo eget bibendum sodales, augue velit cursus nunc, quis gravida magna mi a libero. Fusce vulputate eleifend sapien. Vestibulum purus quam, scelerisque ut, mollis sed, nonummy id, metus. Nullam accumsan lorem in dui. Cras ultricies mi eu turpis hendrerit fringilla. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; In ac dui quis mi consectetuer lacinia. Nam pretium turpis et arcu. Duis arcu tortor, suscipit eget, imperdiet nec, imperdiet iaculis, ipsum. Sed aliquam ultrices mauris. Integer ante arcu, accumsan a, consectetuer eget, posuere ut, mauris. Praesent adipiscing. Phasellus ullamcorper ipsum rutrum nunc. Nunc nonummy metus. Vestibulum volutpat pretium libero. Cras id dui. Aenean ut eros et nisl sagittis vestibulum. Nullam nulla eros, ultricies sit amet, nonummy id, imperdiet feugiat, pede. Sed lectus. Donec mollis hendrerit risus. Phasellus nec sem in justo pellentesque facilisis. Etiam imperdiet imperdiet orci. Nunc nec neque. Phasellus leo dolor, tempus non, auctor et, hendrerit quis, nisi. Curabitur ligula sapien, tincidunt non, euismod vitae, posuere imperdiet, leo. Maecenas malesuada. Praesent congue erat at massa. Sed cursus turpis vitae tortor. Donec posuere vulputate arcu. Phasellus accumsan cursus velit. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Sed aliquam, nisi quis porttitor congue, elit erat euismod orci, ac placerat dolor lectus quis orci. Phasellus consectetuer vestibulum elit. Aenean tellus metus, bibendum sed, posuere ac, mattis non, nunc. Vestibulum fringilla pede sit amet augue. In turpis. Pellentesque posuere. Praesent turpis. Aenean posuere, tortor sed cursus feugiat, nunc augue blandit nunc, eu sollicitudin urna dolor sagittis lacus. Donec elit libero, sodales nec, volutpat a, suscipit non, turpis. Nullam sagittis. Suspendisse pulvinar, augue ac venenatis condimentum, sem libero volutpat nibh, nec pellentesque velit pede quis nunc. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Fusce id purus. Ut varius tincidunt libero. Phasellus dolor. Maecenas vestibulum mollis diam. Pellentesque ut neque. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. In dui magna, posuere eget, vestibulum et, tempor auctor, justo. In ac felis quis tortor malesuada pretium. Pellentesque auctor neque nec urna. Proin sapien ipsum, porta a, auctor quis, euismod ut, mi. Aenean viverra rhoncus pede. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Ut non enim eleifend felis pretium feugiat. Vivamus qui" in field: "cell_DNB_ExternalComment_2" in row: "1" in section: "External Comment Audit Log"
    And I logout from application

  @DNBES-273
  Scenario: Case Screen - Add an auto search on audit log page on alerts/cases
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "%RUDD%"
    And I select tab: "Audit" in Assemble and View Case Information menu
    And I see value: "Link a Customer (Single Action)" in field: "cell_EIM_AuditLog_Action" in row: "1" in section: "Audit Log"
    And I logout from application

  @DNBES-261
  Scenario: Case Screen - The account overview must be visible on the Search accounts page itself    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Narrative"
    And I see text: "Narrative can not exceeds maximum length of 9,999 characters." in section: "Narrative"
    And I enter value: "Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque eu, pretium quis, sem. Nulla consequat massa quis enim. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Nullam dictum felis eu pede mollis pretium. Integer tincidunt. Cras dapibus. Vivamus elementum semper nisi. Aenean vulputate eleifend tellus. Aenean leo ligula, porttitor eu, consequat vitae, eleifend ac, enim. Aliquam lorem ante, dapibus in, viverra quis, feugiat a, tellus. Phasellus viverra nulla ut metus varius laoreet. Quisque rutrum. Aenean imperdiet. Etiam ultricies nisi vel augue. Curabitur ullamcorper ultricies nisi. Nam eget dui. Etiam rhoncus. Maecenas tempus, tellus eget condimentum rhoncus, sem quam semper libero, sit amet adipiscing sem neque sed ipsum. Nam quam nunc, blandit vel, luctus pulvinar, hendrerit id, lorem. Maecenas nec odio et ante tincidunt tempus. Donec vitae sapien ut libero venenatis faucibus. Nullam quis ante. Etiam sit amet orci eget eros faucibus tincidunt. Duis leo. Sed fringilla mauris sit amet nibh. Donec sodales sagittis magna. Sed consequat, leo eget bibendum sodales, augue velit cursus nunc, quis gravida magna mi a libero. Fusce vulputate eleifend sapien. Vestibulum purus quam, scelerisque ut, mollis sed, nonummy id, metus. Nullam accumsan lorem in dui. Cras ultricies mi eu turpis hendrerit fringilla. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; In ac dui quis mi consectetuer lacinia. Nam pretium turpis et arcu. Duis arcu tortor, suscipit eget, imperdiet nec, imperdiet iaculis, ipsum. Sed aliquam ultrices mauris. Integer ante arcu, accumsan a, consectetuer eget, posuere ut, mauris. Praesent adipiscing. Phasellus ullamcorper ipsum rutrum nunc. Nunc nonummy metus. Vestibulum volutpat pretium libero. Cras id dui. Aenean ut eros et nisl sagittis vestibulum. Nullam nulla eros, ultricies sit amet, nonummy id, imperdiet feugiat, pede. Sed lectus. Donec mollis hendrerit risus. Phasellus nec sem in justo pellentesque facilisis. Etiam imperdiet imperdiet orci. Nunc nec neque. Phasellus leo dolor, tempus non, auctor et, hendrerit quis, nisi. Curabitur ligula sapien, tincidunt non, euismod vitae, posuere imperdiet, leo. Maecenas malesuada. Praesent congue erat at massa. Sed cursus turpis vitae tortor. Donec posuere vulputate arcu. Phasellus accumsan cursus velit. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Sed aliquam, nisi quis porttitor congue, elit erat euismod orci, ac placerat dolor lectus quis orci. Phasellus consectetuer vestibulum elit. Aenean tellus metus, bibendum sed, posuere ac, mattis non, nunc. Vestibulum fringilla pede sit amet augue. In turpis. Pellentesque posuere. Praesent turpis. Aenean posuere, tortor sed cursus feugiat, nunc augue blandit nunc, eu sollicitudin urna dolor sagittis lacus. Donec elit libero, sodales nec, volutpat a, suscipit non, turpis. Nullam sagittis. Suspendisse pulvinar, augue ac venenatis condimentum, sem libero volutpat nibh, nec pellentesque velit pede quis nunc. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Fusce id purus. Ut varius tincidunt libero. Phasellus dolor. Maecenas vestibulum mollis diam. Pellentesque ut neque. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. In dui magna, posuere eget, vestibulum et, tempor auctor, justo. In ac felis quis tortor malesuada pretium. Pellentesque auctor neque nec urna. Proin sapien ipsum, porta a, auctor quis, euismod ut, mi. Aenean viverra rhoncus pede. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Ut non enim eleifend felis pretium feugiat. Vivamus quis mi. Phasellus a est. Phasellus magna. In hac habitasse platea dictumst. Curabitur at lacus ac velit ornare lobortis. Curabitur a felis in nunc fringilla tristique. Morbi mattis ullamcorper velit. Phasellus gravida semper nisi. Nullam vel sem. Pellentesque libero tortor, tincidunt et, tincidunt eget, semper nec, quam. Sed hendrerit. Morbi ac felis. Nunc egestas, augue at pellentesque laoreet, felis eros vehicula leo, at malesuada velit leo quis pede. Donec interdum, metus et hendrerit aliquet, dolor diam sagittis ligula, eget egestas libero turpis vel mi. Nunc nulla. Fusce risus nisl, viverra et, tempor et, pretium in, sapien. Donec venenatis vulputate lorem. Morbi nec metus. Phasellus blandit leo ut odio. Maecenas ullamcorper, dui et placerat feugiat, eros pede varius nisi, condimentum viverra felis nunc et lorem. Sed magna purus, fermentum eu, tincidunt eu, varius ut, felis. In auctor lobortis lacus. Quisque libero metus, condimentum nec, tempor a, commodo mollis, magna. Vestibulum ullamcorper mauris at ligula. Fusce fermentum. Nullam cursus lacinia erat. Praesent blandit laoreet nibh. Fusce convallis metus id felis luctus adipiscing. Pellentesque egestas, neque sit amet convallis pulvinar, justo nulla eleifend augue, ac auctor orci leo non est. Quisque id mi. Ut tincidunt tincidunt erat. Etiam feugiat lorem non metus. Vestibulum dapibus nunc ac augue. Curabitur vestibulum aliquam leo. Praesent egestas neque eu enim. In hac habitasse platea dictumst. Fusce a quam. Etiam ut purus mattis mauris sodales aliquam. Curabitur nisi. Quisque malesuada placerat nisl. Nam ipsum risus, rutrum vitae, vestibulum eu, molestie vel, lacus. Sed augue ipsum, egestas nec, vestibulum et, malesuada adipiscing, dui. Vestibulum facilisis, purus nec pulvinar iaculis, ligula mi congue nunc, vitae euismod ligula urna in dolor. Mauris sollicitudin fermentum libero. Praesent nonummy mi in odio. Nunc interdum lacus sit amet orci. Vestibulum rutrum, mi nec elementum vehicula, eros quam gravida nisl, id fringilla neque ante vel mi. Morbi mollis tellus ac sapien. Phasellus volutpat, metus eget egestas mollis, lacus lacus blandit dui, id egestas quam mauris ut lacus. Fusce vel dui. Sed in libero ut nibh placerat accumsan. Proin faucibus arcu quis ante. In consectetuer turpis ut velit. Nulla sit amet est. Praesent metus tellus, elementum eu, semper a, adipiscing nec, purus. Cras risus ipsum, faucibus ut, ullamcorper id, varius ac, leo. Suspendisse feugiat. Suspendisse enim turpis, dictum sed, iaculis a, condimentum nec, nisi. Praesent nec nisl a purus blandit viverra. Praesent ac massa at ligula laoreet iaculis. Nulla neque dolor, sagittis eget, iaculis quis, molestie non, velit. Mauris turpis nunc, blandit et, volutpat molestie, porta ut, ligula. Fusce pharetra convallis urna. Quisque ut nisi. Donec mi odio, faucibus at, scelerisque quis, convallis in, nisi. Suspendisse non nisl sit amet velit hendrerit rutrum. Ut leo. Ut a nisl id ante tempus hendrerit. Proin pretium, leo ac pellentesque mollis, felis nunc ultrices eros, sed gravida augue augue mollis justo. Suspendisse eu ligula. Nulla facilisi. Donec id justo. Praesent porttitor, nulla vitae posuere iaculis, arcu nisl dignissim dolor, a pretium mi sem ut ipsum. Curabitur suscipit suscipit tellus. Praesent vestibulum dapibus nibh. Etiam iaculis nunc ac metus. Ut id nisl quis enim dignissim sagittis. Etiam sollicitudin, ipsum eu pulvinar rutrum, tellus ipsum laoreet sapien, quis venenatis ante odio sit amet eros. Proin magna. Duis vel nibh at velit scelerisque suscipit. Curabitur turpis. Vestibulum suscipit nulla quis orci. Fusce ac felis sit amet ligula pharetra condimentum. Maecenas egestas arcu quis ligula mattis placerat. Duis lobortis massa imperdiet quam. Suspendisse potenti. Pellentesque commodo eros a enim. Vestibulum turpis sem, aliquet eget, lobortis pellentesque, rutrum eu, nisl. Sed libero. Aliquam erat volutpat. Etiam vitae tortor. Morbi vestibulum volutpat enim. Aliquam eu nunc. Nunc sed turpis. Sed mollis, eros et ultrices tempus, mauris ipsum aliquam libero, non adipiscing dolor urna a orci. Nulla porta dolor. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos hymenaeos. Pellentesque dapibus hendrerit tortor. Praesent egestas tristique nibh. Sed a libero. Cras varius. Donec vitae orci sed dolor rutrum auctor. Fusce egestas elit eget lorem. Suspendisse nisl elit, rhoncus eget, elementum ac, condimentum eget, diam. Nam at tortor in tellus interdum sagittis. Aliquam lobortis. Donec orci lectus, aliquam ut, faucibus non, euismod id, nulla. Curabitur blandit mollis lacus. Nam adipiscing. Vestibulum eu odio. Vivamus laoreet. Nullam tincidunt adipiscing enim. Phasellus tempus. Proin viverra, ligula sit amet ultrices semper, ligula arcu tristique sapien, a accumsan nisi mauris ac eros. Fusce neque. Suspendisse faucibus, nunc et pellentesque egestas, lacus ante convallis tellus, vitae iaculis lacus elit id tortor. Vivamus aliquet elit ac nisl. Fusce fermentum odio nec arcu. Vivamus euismod mauris. In ut quam vitae odio lacinia tincidunt. Praesent ut ligula non mi varius sagittis. Cras sagittis. Praesent ac sem eget est egestas volutpat. Vivamus consectetuer hendrerit lacus. Cras non dolor. Vivamus in erat ut urna cursus vestibulum. Fusce commodo aliquam arcu. Nam commodo suscipit quam. Quisque id odio. Praesent venenatis metus at tortor pulvinar varius. Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque eu, pretium quis, sem. Nulla consequat massa quis enim. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Nullam dictum felis eu pede mollis pretium. Integer tincidunt. Cras dapibus. Vivamus elementum semper nisi. Aenean vulputate eleifend tellus. Aenean leo ligula, porttitor eu, consequat vit" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I see success containing message: "Workflow action completed."
    And I logout from application

