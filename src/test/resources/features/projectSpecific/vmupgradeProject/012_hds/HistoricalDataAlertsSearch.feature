#mvn clean verify -Dcucumber.filter.tags="@HistoricalDataAlertsSearch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@hds_regression
@release_c2.9.0.0

Feature: Historical Data - Alert Search Screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Visual verification of Historical Alerts Search screen layout
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Historical Data->Search for Historical Alerts"
    Then I see section with name: "Search for Alerts"
    And I see section with name: "Matching Alerts"
    Then I see following fields in section
      | FIELD LABEL          | SECTION NAME    |
      | Alert ID             | Core Attributes |
      | Assigned to          | Core Attributes |
      | Created Between      | Core Attributes |
      | Assigned by          | Core Attributes |
      | Last Updated Between | Core Attributes |

    Examples:
      | user  |
      | admin |

  Scenario Outline: Visual verification of Historical Matching Alerts section
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Historical Data->Search for Historical Alerts"
    Then I see column: "Alert ID" in table in section: "VMRO_EIM_HistAlertsSearchResults"
    Then I see column: "Alert Type/Sub-Type" in table in section: "VMRO_EIM_HistAlertsSearchResults"
    Then I see column: "Alert Description" in table in section: "VMRO_EIM_HistAlertsSearchResults"
    Then I see column: "Case Name" in table in section: "VMRO_EIM_HistAlertsSearchResults"
    Then I see column: "Alert Status" in table in section: "VMRO_EIM_HistAlertsSearchResults"
    Then I see column: "Last Action Date" in table in section: "VMRO_EIM_HistAlertsSearchResults"
    Then I see column: "Last Change By" in table in section: "VMRO_EIM_HistAlertsSearchResults"
    Then I see column: "Customer ID" in table in section: "VMRO_EIM_HistAlertsSearchResults"

    Examples:
      | user  |
      | admin |

  Scenario Outline: Verification of alerts search functionality
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Historical Data->Search for Historical Alerts"
    And I click button with label: "Clear"
    And I click button with label: "Submit"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    Then I should see message: "VMHISTWRN001 - At least one search criteria must be specified in either the 'CORE ATTRIBUTES' region of the screen."
    When I click button with label: "Clear"
    And I enter value: "<wrong_value>" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Submit"
    Then I should see message: "CFG-10059 - There were validation errors, see below. CFG-10027 - Alert ID exceeds maximum length of 64."
    When I enter value: "%0%" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Submit"
    And I select the first available alert on All Alerts Page
    #Then I am on Historical Alert Details Page
    When I am on Main Menu
    And I open menu item: "Group Work->Historical Data->Search for Historical Alerts"
    And I click button with label: "Clear"
    And I enter value: "%0%" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Submit"
    And I click element by id: "ToolTables_VMRO_EIM_HistAlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_VMRO_EIM_HistAlertsSearchResults_interactiveListTable_4"
    And I enter value: "%A20150618001415%" to filter field with title: "Alert ID"
    And I wait here for: "5" seconds
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    #And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "VMRO_EIM_HistAlertsSearchResults_interactiveListTable_wrapper"
    #And I click first link on table with id: "VMRO_EIM_HistAlertsSearchResults_interactiveListTable"
    Then I am on Historical Alert Details Page

    Examples:
      | user  | wrong_value |
      | admin | Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque eu, pretium quis, sem. Nulla consequat massa quis enim. Donec pede justo, fringilla vel, aliquet nec, vulputate eget, arcu. In enim justo, rhoncus ut, imperdiet a, venenatis vitae, justo. Nullam dictum felis |