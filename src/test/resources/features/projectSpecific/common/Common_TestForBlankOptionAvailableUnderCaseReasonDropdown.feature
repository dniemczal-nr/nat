@all
@common
@P1
@Common_TestForBlankOptionUnderCaseReasonDropdown

Feature: [BASE][P1][DNBPLATMIG-2819] Test for blank option available under Case reason dropdown

  Background:
    Given I open environment

  @DNBPLATMIG-2819
  Scenario Outline: Creating AML Case
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I create new Case with narrativeCase: "DNBPLATMIG-2819", type: "<type>", organizationUnit: "Norway Eiendom"
    And I logout from application

    Examples:
      | type                      |
      | AML - Suspicious Activity |

  @DNBPLATMIG-2819
  Scenario Outline: Validation of empty dropdown
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Link To Existing Case"
    And I enter value: "* " to text field: "CASE_IDENTIFIER"
    And I select value: "<type>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    Then I see screen ID: "DNB_WLM__SelectReasonCommentFlags"
    And I see value: "" in dropdown field: "REASON_CODE"
    When I click button with label: "Save"
    Then I see success containing message: "Workflow action completed."
    And I logout from application

    Examples:
      | type                      |
      | AML - Suspicious Activity |
      | WLM - Sanctions & PEP     |



