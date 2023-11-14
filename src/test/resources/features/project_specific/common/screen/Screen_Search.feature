@all
@screen
@P2
@AllAlerts
Feature: [BASE][P2] Screen - Check All Alerts/My Active Alerts search screen

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-988
    @DNBPLATMIG-2718
    @DNBPLATMIG-3157
  Scenario Outline: [AC S3][DNBPLATMIG-988][DNBPLATMIG-2718][DNBPLATMIG-3157] Check All Alerts/My Active Alerts search screen - Preparing data (Assigning alerts)
    When I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<value>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I logout from application

    Examples:
      | value                 |
      | WLM - Employee        |
      | WLM - Sanctions & PEP |

  @DNBPLATMIG-988
    @DNBPLATMIG-2718
    @DNBPLATMIG-3157
  Scenario Outline: [AC S3][DNBPLATMIG-988][DNBPLATMIG-2718][DNBPLATMIG-3157] Check All Alerts/My Active Alerts search screen
    When I select menu option: "<menuItem>" to call screen
    And I select View with name: "<view>"
    And I maximise section: "Search <sectionToMaximise>"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "<sectionWithData>" if it is not opened
    And I select values: "<selectedTypes>" from multi-choice list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    Then I see at least: "1" rows in section name: "<section>"
    When I enter value: "<selectedType>" to filter field: "Type/Sub-Type"
    Then I see value: "<selectedType>" in field: "DOMAIN_<field>" in row: "1" in section name: "<section>"
    When I clear filters on interactive section
    And I logout from application

    Examples:
      | menuItem                             | sectionToMaximise | sectionWithData          | view               | selectedTypes                                    | section             | selectedType              | field |
      | Group Work->All Alerts               | for Alerts        | Supplementary Attributes | Generic            | CDD - Customer Acceptance\|WLM - Sanctions & PEP | Matching Alerts     | CDD - Customer Acceptance | NAME  |
      | Group Work->All Alerts               | for Alerts        | Supplementary Attributes | Generic            | CDD - Customer Acceptance\|WLM - Sanctions & PEP | Matching Alerts     | WLM - Sanctions & PEP     | NAME  |
      | Group Work->All Alerts               | for WLM Alerts    | Supplementary Attributes | Watch List Manager | WLM - Employee\|WLM - Sanctions & PEP            | Matching WLM Alerts | WLM - Employee            | CODE  |
      | Group Work->All Alerts               | for WLM Alerts    | Supplementary Attributes | Watch List Manager | WLM - Employee\|WLM - Sanctions & PEP            | Matching WLM Alerts | WLM - Sanctions & PEP     | CODE  |
      | My Work->My Alerts->My Active Alerts | My Alerts         | Core Attributes          | Generic            | CDD - Customer Acceptance\|WLM - Sanctions & PEP | My Alerts           | CDD - Customer Acceptance | NAME  |
      | My Work->My Alerts->My Active Alerts | My Alerts         | Core Attributes          | Generic            | CDD - Customer Acceptance\|WLM - Sanctions & PEP | My Alerts           | WLM - Sanctions & PEP     | NAME  |
      | My Work->My Alerts->My Active Alerts | My WLM Alerts     | Core Attributes          | Watch List Manager | WLM - Employee\|WLM - Sanctions & PEP            | My WLM Alerts       | WLM - Employee            | CODE  |
      | My Work->My Alerts->My Active Alerts | My WLM Alerts     | Core Attributes          | Watch List Manager | WLM - Employee\|WLM - Sanctions & PEP            | My WLM Alerts       | WLM - Sanctions & PEP     | CODE  |

  @DNBPLATMIG-3169
  Scenario: [AC S2][DNBPLATMIG-3169] Error message when viewing audit log from alerts through All Alerts, My Active alerts
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "AML - External" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER" in section name: "Alert Management"
    And I click AML Key Action button with label: "Assign To Me"
    And I select tab: "Audit" in Assemble and View Alert Information menu
    And I select value: "Assign To Me" from dropdown list with name: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see value: "Assign To Me" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    When I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I select View with name: "Generic"
    And I maximise section: "Search My Alerts"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I select value: "AML - External" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "My Alerts"
    And I select tab: "Audit" in Assemble and View Alert Information menu
    And I select value: "Assign To Me" from dropdown list with name: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    Then I see value: "Assign To Me" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I logout from application

