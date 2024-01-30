@all
@smoke
@P2
@Smoke_ColumnDetectionCheckIsMissingWlmViewAllAlertsScreen

Feature: [Smoke][P2][DNBPLATMIG-5605] Column Detection Check is missing in Watch List Manager View All Alerts Screen

  Background:
    Given I open environment

  @DNBPLATMIG-5605
  Scenario Outline: Presence of Detection Check dropdown
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I see value: "" in dropdown field: "REASON_GROUP_DEF_ID"
    And I logout from application

    Examples:
      | user            | password  |
      | admin           | password  |
      | dnb_aml_analyst | Password1 |

  @DNBPLATMIG-5605
  Scenario Outline: Comparing Detection Check from a column and from a bubble
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I store value in field: "CHECK_NAME" in row: "1" in section name: "Matching WLM Alerts"
    And I click icon button with hint: "Detection Check"
    Then I see value: "[CHECK_NAME]" in field: "cell_WLM_DetectionCheck_PopUp_DetectionCheck" in popup section
    And I click button with label: "Close" in popup section
    And I logout from application

    Examples:
      | user            | password  |
      | admin           | password  |
      | dnb_aml_analyst | Password1 |

  @DNBPLATMIG-5605
  Scenario Outline: Validation of sorting
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I sort and validate sorted values for column: "Detection Check" with field "CHECK_NAME" in section: "Matching WLM Alerts"
    And I logout from application

    Examples:
      | user            | password  |
      | admin           | password  |
      | dnb_aml_analyst | Password1 |

  @DNBPLATMIG-5605
  Scenario Outline: Validation of filtering
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I enter value: "<filteredValue>" to filter field: "Detection Check"
    Then I am validating filtering for column with fieldname: "CHECK_NAME" and value: "<filteredValue>"
    And I logout from application

    Examples:
      | user            | password  | filteredValue                                 |
      | admin           | password  | Self_Declared_PEP_Bank                        |
      | dnb_aml_analyst | Password1 | Changed_Customer_NameDOB_WC_PEP_Domestic_Bank |