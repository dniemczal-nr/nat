@all
@screen
@P2
@Screen_FilteringByType/SubtypeForKYC-Event
@MStag
Feature: [DNBPLATMIG-6667] Incorrect filtering by Type/Subtype for KYC-Event domains - All Alerts and My Alerts screens

  Background:
    Given I open environment

  @DNBPLATMIG-6667
  Scenario Outline: GUI check for filtering by domains on All Alerts Screen
    When I log into application by login: "<login>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertsSearchResults_interactiveListTable_4"
    And I click on column header with label: "Type/Sub-Type" to sort
    Then I see value: "AML - External" in field: "DOMAIN_NAME" in row: "1" in section name: "Matching Alerts"
    When I click on column header with label: "Type/Sub-Type" to sort
    And I see value: "WLM - Sanctions & PEP" in field: "DOMAIN_NAME" in row: "1" in section name: "Matching Alerts"
    When I open section with text: "Supplementary Attributes" if it is not opened
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | AML - Employee                    | DOMAIN_ID           |
      | AML - External                    | DOMAIN_ID           |
      | AML - External Employee           | DOMAIN_ID           |
      | AML - External KYC-Event          | DOMAIN_ID           |
      | AML - External KYC-Event Employee | DOMAIN_ID           |
      | AML - Manual                      | DOMAIN_ID           |
      | AML - Suspicious Activity         | DOMAIN_ID           |
      | CDD - Customer Acceptance         | DOMAIN_ID           |
      | CDD - Employee                    | DOMAIN_ID           |
      | CDD - ODD                         | DOMAIN_ID           |
      | ODD - Employee                    | DOMAIN_ID           |
      | WLM - Employee                    | DOMAIN_ID           |
      | WLM - Filtering Transactions      | DOMAIN_ID           |
      | WLM - Sanctions & PEP             | DOMAIN_ID           |
    When I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    Then I am validating filtering for column with fieldname: "DOMAIN_CODE" and value: "<domain>"
    When I select value: "<domain2>" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    Then I am validating filtering for column with fieldname: "DOMAIN_CODE" and value: "<domain2>"

    Examples:
      | login | password | domain                   | domain2                           |
      | admin | password | AML - External KYC-Event | AML - External KYC-Event Employee |

  @DNBPLATMIG-6667
  Scenario Outline: GUI check for filtering by domains on My Alerts Screen
    When I log into application by login: "<login>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I clear filters on interactive section
    Then I click on link in row: "1" in field "ASSIGNED_TO" in section name: "Matching Alerts"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain2>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I clear filters on interactive section
    Then I click on link in row: "1" in field "ASSIGNED_TO" in section name: "Matching Alerts"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select value: "<domain3>" from dropdown list with name: "DOMAIN_ID"
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I clear filters on interactive section
    Then I click on link in row: "1" in field "ASSIGNED_TO" in section name: "Matching Alerts"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain4>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I clear filters on interactive section
    Then I click on link in row: "1" in field "ASSIGNED_TO" in section name: "Matching Alerts"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain5>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I clear filters on interactive section
    Then I click on link in row: "1" in field "ASSIGNED_TO" in section name: "Matching Alerts"
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain6>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I clear filters on interactive section
    Then I click on link in row: "1" in field "ASSIGNED_TO" in section name: "Matching Alerts"
    When I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I select values: "AML - External|AML - External KYC-Event|AML - External KYC-Event Employee|AML - Suspicious Activity|WLM - Filtering Transactions|WLM - Sanctions & PEP" from multi-choice list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I add column "Type/Sub-Type" to Table
    And I click element by id: "ToolTables_EIM_MyAlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_MyAlertsSearchResults_interactiveListTable_4"
    And I click on column header with label: "Type/Sub-Type" to sort
    Then I see value: "AML - External" in field: "DOMAIN_NAME" in row: "1" in section name: "My Alerts"
    When I click on column header with label: "Type/Sub-Type" to sort
    And I see value: "WLM - Sanctions & PEP" in field: "DOMAIN_NAME" in row: "1" in section name: "My Alerts"

    Examples:
      | login | password | domain         | domain2                  | domain3                           | domain4                   | domain5                      | domain6               |
      | admin | password | AML - External | AML - External KYC-Event | AML - External KYC-Event Employee | AML - Suspicious Activity | WLM - Filtering Transactions | WLM - Sanctions & PEP |