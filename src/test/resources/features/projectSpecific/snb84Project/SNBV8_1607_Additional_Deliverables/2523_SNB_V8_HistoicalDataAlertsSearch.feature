#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2523_SNB_V8_HistoicalDataAlertsSearch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBV8_2282_SNB_V8_HistoricalWLMAlerts
@SNBV8-2523_SNB_V8_HistoicalDataAlertsSearch

Feature: SNBV8-2282 - Historical Data - Alert Search Screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Visual verification of Historical Alerts Search screen layout
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Historical Data->Search for Historical Alerts"
    And I see section with name: "Search for Alerts"
    And I see section with name: "Matching Alerts"
    Then I see following fields in section
      | FIELD LABEL          | SECTION NAME    |
      | Alert Identifier     | Core Attributes |
      | Assigned To          | Core Attributes |
      | Created Between      | Core Attributes |
      | Assigned By          | Core Attributes |
      | Last Updated Between | Core Attributes |

    Examples:
      | user  |
      | admin |

  Scenario Outline: Visual verification of Historical Matching Alerts section
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Historical Data->Search for Historical Alerts"
    Then I see column: "Alert Identifier" in table in section: "SNB_EIM_HistAlertsSearchResults"
    Then I see column: "Type/Sub-Type" in table in section: "SNB_EIM_HistAlertsSearchResults"
    Then I see column: "Description" in table in section: "SNB_EIM_HistAlertsSearchResults"
    Then I see column: "Assigned By" in table in section: "SNB_EIM_HistAlertsSearchResults"
    Then I see column: "Assigned To" in table in section: "SNB_EIM_HistAlertsSearchResults"
    Then I see column: "Case Name" in table in section: "SNB_EIM_HistAlertsSearchResults"
    Then I see column: "Status" in table in section: "SNB_EIM_HistAlertsSearchResults"
    Then I see column: "Last Action Date" in table in section: "SNB_EIM_HistAlertsSearchResults"
    Then I see column: "Last Action By" in table in section: "SNB_EIM_HistAlertsSearchResults"

    Examples:
      | user  |
      | admin |

  Scenario Outline: Verification of alerts search functionality
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Historical Data->Search for Historical Alerts"
    And I click button with label: "Clear"
    And I click button with label: "Submit"
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below. SNBWRN001 - At least one search criteria must be specified in either the 'CORE ATTRIBUTES' region of the screen."
    When I click button with label: "Clear"
    And I enter value: "<wrong_value>" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Submit"
    Then I see warning containing message: "CFG-10059 - There were validation errors, see below. CFG-10027 - Alert Identifier exceeds maximum length of 64."
    When I enter value: "%0%" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Submit"
    And I select the first available alert on All Alerts Page
    Then I am on Historical Alert Details Page
    When I am on Main Menu
    And I open menu item: "Group Work->Historical Data->Search for Historical Alerts"
    And I click button with label: "Clear"
    And I enter value: "%0%" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Submit"
    And I click element by id: "ToolTables_SNB_EIM_HistAlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_EIM_HistAlertsSearchResults_interactiveListTable_4"
    And I enter value: "%0%" to filter field with title: "Case Name"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Alerts"
    Then I am on Historical Case Details Page

    Examples:
      | user  | wrong_value                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
      | admin | Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque eu, pretium quis, sem. Nulla consequat massa quis enim. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Nullam dictum felis |
