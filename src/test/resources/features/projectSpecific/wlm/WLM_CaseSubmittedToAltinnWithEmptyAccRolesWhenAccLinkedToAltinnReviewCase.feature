@all
@wlm
@P2
@WLM__CaseSubmittedToAltInnWithEmptyAccRoles

Feature: [WLM][P2][DNBPLATMIG-3264][DNBPLATMIG-1012] CDD, ODD and WLM Cases are getting submitted to Altinn with empty Account Roles when Accounts are linked to a Case in 'Altinn Review'

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-3264
    @DNBPLATMIG-1012
  Scenario Outline: [AC S2][DNBPLATMIG-3007][DNBPLATMIG-1012] Accounts-WLM Case is getting submitted to Altinn with empty Account Roles when Accounts are linked
  to a Case in 'Altinn Review' status
    When I create new Case with narrativeCase: "Test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "HILAL MUSA"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Customers"
    And I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
    And I click icon button with hint: "Link an account to the Case"
    And I enter value: "[CUSTOMER_NAME]" to text field: "CUSTOMER_NAME"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Accounts"
    And I click element by id: "DNB__SearchAccount_SearchResult_ToCaseGenericListDNB_SaveAccountLinkToCaseBtn_1_110_spanicon"
    And I click Key Action button with label: "Create Altinn Report"
    Then I see warning containing message: "Account(s) used in Account Links has empty role. Please check role of linked Account(s)."
    When I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
    And I click icon button with hint: "Unlink Account from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Accounts"
    And I create Altinn Report with caseReasons: "Annet"
    And I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
    And I click icon button with hint: "Link an account to the Case"
    And I enter value: "[CUSTOMER_NAME]" to text field: "CUSTOMER_NAME"
    And I click button with label: "Search"
    And I click on select check box in row: "1" in section name: "Matching Accounts"
    And I click element by id: "DNB__SearchAccount_SearchResult_ToCaseGenericListDNB_SaveAccountLinkToCaseBtn_1_110_spanicon"
    And I click Key Action button with label: "Submit to Altinn"
    Then I see warning containing message: "Account(s) used in Account Links has empty role. Please check role of linked Account(s)."
    When I select Entities tab in Assemble and View Case Information menu and go to: "Accounts"
    And I click icon button with hint: "Account Role", in row: "1" in field "ACCOUNT_ROLE" in section name: "Accounts"
    And I select value: "Fullmakt" from dropdown list with name: "ACCOUNT_ROLE"
    And I click button with label: "Save" in popup section
    Then I see value: "Fullmakt" in field: " ACCOUNT_ROLE" in the table
    When I click Key Action button with label: "Submit to Altinn"
    And I click button with label: "Submit"
    And I logout from application

    Examples:
      | domain                       |
      | WLM - Sanctions & PEP        |
      | WLM - Employee               |