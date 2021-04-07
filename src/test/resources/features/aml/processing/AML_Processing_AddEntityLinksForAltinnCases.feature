@all
@common
@P2
@AddEntityLinks
Feature: [AML][P2] Processing - check: add Entity Links for Altinn Cases

  Background:
    Given I open environment

  @DNBPLATMIG-613,DNBPLATMIG-1033
  Scenario: Entity section - Add Entity Links for Altinn Cases
    And I log into application by login: "admin" and password: "password"
    And I create new AML Case with narrativeCase: "Test for Entity Links", type: "AML", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "%AGNES TAYLOR%"
    And I link Case to New Customer with customerName: "%STEVEN LAW%"
    And I link Case to New Customer with customerName: "%ABD ABD AL HAFIZ%"
    And I click element with label: "Case Details"
    And I create Altinn Report with caseReasons: "Annet"
    And I go to Add Altinn Entity Link
    When I run test for following jira stories: "DNBPLATMIG-474"
    And I select value: "13901050000 - TAYLOR, AGNES" from dropdown list with name: "PO_SELECTED_NUMBER_A"
    And I select value: "13901050000 - TAYLOR, AGNES" from dropdown list with name: "PO_SELECTED_NUMBER_B"
    And I enter value: "Test" to text field: "PO_DESCRIPTION"
    And I click button with label: "Save and Continue"
    And I select value: "13901050000 - TAYLOR, AGNES" from dropdown list with name: "PO_SELECTED_NUMBER_A"
    And I select value: "20101050000 - STEVEN LAW, " from dropdown list with name: "PO_SELECTED_NUMBER_B"
    And I enter value: "Test2" to text field: "PO_DESCRIPTION"
    And I click button with label: "Save and Continue"
    When I run test for following jira stories: "DNBPLATMIG-847,DNBPLATMIG-474"
    And I see header with name: "Internal ID" in field: "cell_DNB_ALT_EntityLinks_InternalNo"
    When I run test for following jira stories: "DNBPLATMIG-1218"
    And I see value: "13901050000 - AGNES, TAYLOR" in field: "cell_DNB_ALT_EntityLinks_PO_NameA" in row: "1" in section id: "DNB_ALT_InfoEntityLinksList"
    And I click on link with text: "Add Entity Link"
    And I see header with name: "Internal ID" in field: "cell_DNB_ALT_EntityLinks_InternalNo"
    When I run test for following jira stories: "DNBPLATMIG-474"
    And I select value: "13901050000 - TAYLOR, AGNES" from dropdown list with name: "PO_SELECTED_NUMBER_A"
    And I select value: "20101050000 - STEVEN LAW, " from dropdown list with name: "PO_SELECTED_NUMBER_B"
    And I enter value: "Test3" to text field: "PO_DESCRIPTION"
    And I click button with label: "Save and Continue"
    And I select value: "10801050000 - ABD AL HAFIZ, ABD" from dropdown list with name: "PO_SELECTED_NUMBER_A"
    And I select value: "20101050000 - STEVEN LAW, " from dropdown list with name: "PO_SELECTED_NUMBER_B"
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
    And I see Add, Edit and Delete audit logs for Entity Linking
    And I select menu option: "Logout" to call screen
    Then I am on login page

#  @DNBPLATMIG-1071
#  Scenario: Entity section - When we add an Associated party manually, it should appear in entity link to link them with customer
#    And I log into application by login: "admin" and password: "password"
#    And I create new AML Case with narrativeCase: "Test for Associated party", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
#    And I link Case to New Customer as Main Subject with customerId: "221298888"
#    And I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
#    And I click icon button with hint: "Link an account to the Case"
#    And I enter value: "REFACCTEST56320090105" to text field: "ACCOUNT_SOURCE_REF_ID"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "ACCOUNT_SOURCE_REF_ID" in section name: "Matching Accounts"
#    And I click icon button with hint: "Account Role", in row: "1" in field " ACCOUNT_ROLE" in section name: "Accounts"
#    And I select value: "Fullmakt" from dropdown list with name: "ACCOUNT_ROLE"
#    And I click element by id: "Save"
#    And I link Case to Personal Associated Parties with personal number: "879787", first name: "Robert" and last name: "De Niro"
#    And I link Case to Corporate Associated Parties with company number: "76678346", company name: "Volkswagen"
#    And I create Altinn Report with caseReasons: "Annet"
#    And I go to Add Altinn Entity Link
#    And I select value: "76678346 - Volkswagen" from dropdown list with name: "PO_SELECTED_NUMBER_A"
#    And I select value: "879787 - De Niro, Robert" from dropdown list with name: "PO_SELECTED_NUMBER_B"
#    And I enter value: "Test" to text field: "PO_DESCRIPTION"
#    And I click button with label: "Save and Continue"
#    And I link Case to Personal Associated Parties with personal number: "6532432", first name: "Andrea" and last name: "Bocelli"
#    And I link Case to Corporate Associated Parties with company number: "09878", company name: "Neverland"
#    And I go to Add Altinn Entity Link
#    And I select value: "09878 - Neverland" from dropdown list with name: "PO_SELECTED_NUMBER_A"
#    And I select value: "6532432 - Bocelli, Andrea" from dropdown list with name: "PO_SELECTED_NUMBER_B"
#    And I enter value: "Test_2" to text field: "PO_DESCRIPTION"
#    And I click button with label: "Save and Continue"
#    And I click Key Action button with label: "Submit to Altinn"
#    And I click button with label: "Submit"
#    And I go to Altinn Form
#    And I see value: "879787" in Altinn Form
#    And I see value: "6532432" in Altinn Form
#    And I see value: "76678346" in Altinn Form
#    And I see value: "09878" in Altinn Form
#    And I select menu option: "Logout" to call screen
#    Then I am on login page
#
#