@all
@common
@P2
@Common_ICheckHolisticCustomer

Feature: [Common][P2][DNBPLATMIG-1766][DNBPLATMIG-3118][DNBPLATMIG-3117][DNBPLATMIG-2603][DNBPLATMIG-2816] Common - I check Holistic Customer View

  Background:
    Given I open environment

    # Validation

  # Scenarios for tickets DNBPLATMIG-1766, DNBPLATMIG-3118, DNBPLATMIG-3117, DNBPLATMIG-2603, DNBPLATMIG-2816,
  # DNBPLATMIG-2875 removed because they checked visibility of tabs under All Alerts tab, which is validated
  # in the newer scenarios

  @DNBPLATMIG-1766
    @DNBPLATMIG-3118
    @DNBPLATMIG-3117
    @DNBPLATMIG-2603
    @DNBPLATMIG-2816
  Scenario Outline: [AC S1][AC S3] Adding Associated Information
    When I log into application by login: "admin" and password: "password"
    And I create new Case from Customer: "<custID>" by toolbar button with caseNarrative, type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I enter value: "<custID>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    Then I see following columns in section
      | COLUMN NAME | SECTION NAME       |
      | No. Alerts  | Matching Customers |
      | No. Cases   | Matching Customers |
    And I see value: "1" in field: "NUM_CASES" in row: "1" in section name: "Matching Customers"
    When I click icon button with hint: "Related Case"
    Then I see value: "Stoltenberg, Jens" in field: "cell_DNB_AML_CustomerListCaseMayRelatedCases_CaseName" in row: "1" in popup section
    When I click on link in row: "1" in field "cell_DNB_AML_CustomerListCaseMayRelatedCases_CaseName" in section id: "DNB_AML_CustomerListCaseMayRelatedCases"
    And I run test for following jira stories: "DNBPLATMIG-511,DNBPLATMIG-741"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section name: "Customers"
    And I run test for following jira stories: "DNBPLATMIG-870"
    Then I see field with label: "Business Sector:" in section: "Biographical Summary"
    When I run test for following jira stories: "DNBPLATMIG-511,DNBPLATMIG-741"
    And I add new Item for Address with address type: "Visiting Address", address: "Baker Street"
    And I run test for following jira stories: "DNBPLATMIG-1109"
    And I click element with label: "Audit Log"
    And I select value: "Add Associated Information" from dropdown list with name: "DNB_ACTION_ID_SUBJECT"
    And I click button with label: "Search"
    Then I see at least: "1" rows in section: "EIM_CustHistoryAuditLogMatchingList_listTable"
    And I logout from application

    Examples:
      | custID      |
     # | 0101076079B |
      | 0101075076A |