@all
@aml
@P2
@AddEntityLinks

Feature: [AML][P2][DNBPLATMIG-613][DNBPLATMIG-1033][DNBPLATMIG-3135] Processing - check: add Entity Links for Altinn Cases

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-613
  @DNBPLATMIG-1033
  @DNBPLATMIG-3135
  Scenario: [AC S1] Entity section - Add Entity Links for Altinn Cases - Creating case
    When I create new Case with narrativeCase: "Test for Entity Links", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I am getting Case ID from main content on Case Details Page
    And I logout from application

  @DNBPLATMIG-613
    @DNBPLATMIG-1033
    @DNBPLATMIG-3135
  Scenario Outline: [AC S1] Entity section - Add Entity Links for Altinn Cases - Creating and linking cases
    When I unlock all entities
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I link Case to New Customer as Main Subject with customerName: "<custName>"

    Examples:
      | custName           |
      | %AGNES TAYLOR%     |
      | IRIS SHORT         |
      | %ABD ABD AL HAFIZ% |

  @DNBPLATMIG-613
  @DNBPLATMIG-1033
  @DNBPLATMIG-3135
  Scenario: [AC S1] Entity section - Add Entity Links for Altinn Cases - Creating Altinn report
    When I unlock all entities
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I click element with label: "Case Details"
    And I create Altinn Report with caseReasons: "Annet"
    And I logout from application

  @DNBPLATMIG-847
    @DNBPLATMIG-1218
    @DNBPLATMIG-3135
    @DNBPLATMIG-474
  Scenario Outline: [AC S1][DNBPLATMIG-1218][DNBPLATMIG-474] Entity section - Add Entity Links for Altinn Cases - Add Entity Links
    When I unlock all entities
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I go to Add Altinn Entity Link
    And I select value: "<aValue>" from dropdown list with name: "PO_SELECTED_NUMBER_A"
    And I select value: "<bValue>" from dropdown list with name: "PO_SELECTED_NUMBER_B"
    And I enter value: "<description>" to text field: "PO_DESCRIPTION"
    And I click button with label: "Save and <button>"
    And I logout from application

    Examples:
      | aValue                          | bValue                          | description | button   |
      | 13901050000 - TAYLOR, AGNES     | 16001050000 - SHORT, IRIS       | Test1       | Continue |
      | 13901050000 - TAYLOR, AGNES     | 10801050000 - ABD AL HAFIZ, ABD | Test2       | Continue |
      | 10801050000 - ABD AL HAFIZ, ABD | 16001050000 - SHORT, IRIS       | Test3       | Exit     |

  @DNBPLATMIG-847
    @DNBPLATMIG-1218
    @DNBPLATMIG-3135
    @DNBPLATMIG-474
  Scenario Outline: [AC S1][DNBPLATMIG-1218][DNBPLATMIG-474] Entity section - Add Entity Links for Altinn Cases - Validation of adding Entity Links
    When I unlock all entities
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I go to Add Altinn Entity Link
    Then I see value: "<valueInTableA>" in field: "cell_DNB_ALT_EntityLinks_PO_NameA" in the table
    And I see value: "<valueInTableB>" in field: "cell_DNB_ALT_EntityLinks_PO_NameB" in the table
    And I see value: "<description>" in field: "cell_DNB_ALT_EntityLinks_PO_DescriptionReadOnly" in the table
    And I logout from application


    Examples:
      | valueInTableA                   | valueInTableB                   | description |
      | 13901050000 - AGNES, TAYLOR     | 16001050000 - IRIS, SHORT       | Test1       |
      | 13901050000 - AGNES, TAYLOR     | 10801050000 - ABD, ABD AL HAFIZ | Test2       |
      | 10801050000 - ABD, ABD AL HAFIZ | 16001050000 - IRIS, SHORT       | Test3       |

  @DNBPLATMIG-847
  @DNBPLATMIG-1218
  @DNBPLATMIG-3135
  @DNBPLATMIG-474
  Scenario: [AC S1][DNBPLATMIG-1218][DNBPLATMIG-474] Entity section - Add Entity Links for Altinn Cases - Add Entity Link Page
    When I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I run test for following jira stories: "DNBPLATMIG-822"
    And I link Case to New Customer as Main Subject with customerName: "%ZULKIFLI MUSA ABDUL HIR%"
    And I go to Add Altinn Entity Link
    And I select value: "10801050000 - ABD AL HAFIZ, ABD" from dropdown list with name: "PO_SELECTED_NUMBER_A"
    And I select value: "23801050000 - MUSA ABDUL HIR, ZULKIFLI" from dropdown list with name: "PO_SELECTED_NUMBER_B"
    And I enter value: "Test for DNBPLATMIG-822" to text field: "PO_DESCRIPTION"
    And I click button with label: "Save and Exit"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Entity Links"
    And I click on icon button in row: "1" in field "Edit" in section name: "Entity Links"
    And I enter value: "Test" to text field: "PO_DESCRIPTION"
    And I click button with label: "Save"
    And I click on icon button in row: "1" in field "Delete" in section name: "Entity Links"
    And I click button with label: "Save"
    Then I see Add, Edit and Delete audit logs for Entity Linking
    And I see case status: "Altinn Review"
    When I click button with label: "Clear"
    And I select value: "Add Entity Link" from dropdown list with name: "DNB_ACTION_CASE"
    And I click button with label: "Search"
    Then I see value: "Add link between case entities" in field: "cell_EIM_AuditLog_Reason" in row: "1" in section: "Audit Log"
    And I logout from application
