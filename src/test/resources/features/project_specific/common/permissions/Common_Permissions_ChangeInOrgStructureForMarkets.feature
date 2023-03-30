@all
@common
@P2
@Common_ChangeInOrgStructureForMarkets

Feature: [COMMON][P2] Permissions - Change in Org structure for Markets

  Background:
    Given I open environment

    @DNBPLATMIG-4595_1
  Scenario Outline: [AC S13] Change in Org structure for Markets - only one value selected in dropdown Organization Unit
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<orgunit>" from dropdown list: "ORGUNIT_ID"
    And I click button with label: "Search"
    Then I can see only alerts with DOMAINS and ORG_UNITS like:
      | SECTION NAME    | DOMAINS | ORG_UNIT  |
      | Matching Alerts | AML     | <orgunit> |
    And I logout from application

    Examples:
      | user         | password  | orgunit        |
      | test_sweden  | Password1 | Sweden Markets |
      | test_markets | Password1 | Sweden Markets |
      | test_norway  | Password1 | Norway Markets |

  @DNBPLATMIG-4595_2
  Scenario: [AC S13] Change in Org structure for Markets - all values (empty field) selected in dropdown Organization Unit
    When I log into application by login: "test_markets" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I can see only alerts with DOMAINS and ORG_UNITS like:
      | SECTION NAME    | DOMAINS | ORG_UNIT       |
      | Matching Alerts | AML     | Markets        |
      | Matching Alerts | AML     | MINC USA       |
      | Matching Alerts | AML     | Norway Markets |
      | Matching Alerts | AML     | Sweden Markets |
      | Matching Alerts | AML     | UK Markets     |
      | Matching Alerts | AML     | USA Markets    |
    And I logout from application

  @DNBPLATMIG-4595_3
  Scenario: [AC S13] Change in Org structure for Markets - orgunits validation for creating alert
    When I log into application by login: "test_markets" and password: "Password1"
    And I select menu option: "My Work->My Alerts->Create Alert" to call screen
    Then I see page with title: "EIM: Create Alert"
    And I run test for following jira stories: "DNBPLATMIG-4826"
    And I see following values in dropdown field
      | VALUE                   | DROPDOWN FIELD NAME |
      | Inactive Norway Markets | ORGUNIT_ID          |
      | Markets                 | ORGUNIT_ID          |
      | Norway Markets          | ORGUNIT_ID          |
      | Shared                  | ORGUNIT_ID          |
      | Singapore Markets       | ORGUNIT_ID          |
      | Sweden Markets          | ORGUNIT_ID          |
      | UK Markets              | ORGUNIT_ID          |
      | USA MINC                | ORGUNIT_ID          |
      | USA Markets             | ORGUNIT_ID          |
    And I clear step specific jiras
    And I logout from application





