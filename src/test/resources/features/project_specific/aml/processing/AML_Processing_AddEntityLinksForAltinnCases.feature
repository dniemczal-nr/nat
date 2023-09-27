@all
@aml
@P2
@AddEntityLinks

Feature: [AML][P2][DNBPLATMIG-613][DNBPLATMIG-1033][DNBPLATMIG-3135] Processing - check: add Entity Links for Altinn Cases

  Background:
    Given I open environment

  @DNBPLATMIG-613
  @DNBPLATMIG-1033
    @DNBPLATMIG-3135
  Scenario: [AC S1] Entity section - Add Entity Links for Altinn Cases
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "Test fo Entity Links", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "%AGNES TAYLOR%"
    And I link Case to New Customer as Main Subject with customerName: "IRIS SHORT"
    And I link Case to New Customer as Main Subject with customerName: "%ABD ABD AL HAFIZ%"
    And I click element with label: "Case Details"
    And I create Altinn Report with caseReasons: "Annet"
    And I go to Add Altinn Entity Link
    And I run test for following jira stories: "DNBPLATMIG-474"
    And I select value: "13901050000 - TAYLOR, AGNES" from dropdown list with name: "PO_SELECTED_NUMBER_A"
    And I select value: "13901050000 - TAYLOR, AGNES" from dropdown list with name: "PO_SELECTED_NUMBER_B"
    And I enter value: "Test" to text field: "PO_DESCRIPTION"
    And I click button with label: "Save and Continue"
    And I select value: "13901050000 - TAYLOR, AGNES" from dropdown list with name: "PO_SELECTED_NUMBER_A"
    And I select value: "16001050000 - SHORT, IRIS" from dropdown list with name: "PO_SELECTED_NUMBER_B"
    And I enter value: "Test2" to text field: "PO_DESCRIPTION"
    And I click button with label: "Save and Continue"
    And I run test for following jira stories: "DNBPLATMIG-847,DNBPLATMIG-474"
    Then I see header with name: "Internal ID" in field: "cell_DNB_ALT_EntityLinks_InternalNo"
    When I run test for following jira stories: "DNBPLATMIG-1218"
    Then I see value: "13901050000 - AGNES, TAYLOR" in field: "cell_DNB_ALT_EntityLinks_PO_NameA" in row: "1" in section id: "DNB_ALT_InfoEntityLinksList"
    When I click on link with text: "Add Entity Link"
    Then I see header with name: "Internal ID" in field: "cell_DNB_ALT_EntityLinks_InternalNo"
    When I run test for following jira stories: "DNBPLATMIG-474"
    And I select value: "13901050000 - TAYLOR, AGNES" from dropdown list with name: "PO_SELECTED_NUMBER_A"
    And I select value: "16001050000 - SHORT, IRIS" from dropdown list with name: "PO_SELECTED_NUMBER_B"
    And I enter value: "Test3" to text field: "PO_DESCRIPTION"
    And I click button with label: "Save and Continue"
    And I select value: "10801050000 - ABD AL HAFIZ, ABD" from dropdown list with name: "PO_SELECTED_NUMBER_A"
    And I select value: "16001050000 - SHORT, IRIS" from dropdown list with name: "PO_SELECTED_NUMBER_B"
    And I enter value: "Test4" to text field: "PO_DESCRIPTION"
    And I click button with label: "Save and Exit"
    And I run test for following jira stories: "DNBPLATMIG-822"
    And I link Case to New Customer with customerName: "%ZULKIFLI MUSA ABDUL HIR%"
    And I go to Add Altinn Entity Link
    And I select value: "10801050000 - ABD AL HAFIZ, ABD" from dropdown list with name: "PO_SELECTED_NUMBER_A"
    And I select value: "23801050000 - MUSA ABDUL HIR, ZULKIFLI" from dropdown list with name: "PO_SELECTED_NUMBER_B"
    And I enter value: "Test for DNBPLATMIG-822" to text field: "PO_DESCRIPTION"
    And I click button with label: "Save and Continue"
    And I click on icon button in row: "1" in field "Edit" in section name: "Entity Links"
    And I enter value: "Test" to text field: "PO_DESCRIPTION"
    And I click button with label: "Save"
    And I click on icon button in row: "1" in field "Delete" in section name: "Entity Links"
    And I click button with label: "Save"
    Then I see Add, Edit and Delete audit logs for Entity Linking
    When I run test for following jira stories: "DNBPLATMIG-3135"
    Then I see case status: "Altinn Review"
    When I click button with label: "Clear"
    And I select value: "Add Entity Link" from dropdown list with name: "DNB_ACTION_CASE"
    And I click button with label: "Search"
    Then I see value: "Add link between case entities" in field: "cell_EIM_AuditLog_Reason" in row: "1" in section: "Audit Log"
    And I logout from application
