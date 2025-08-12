#mvn clean verify -Dcucumber.filter.tags="@HistoricalDataCaseSearch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@hds_regression
@release_c2.9.0.0

Feature: Historical Data - Cases Search Screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Visual verification of Historical Cases Search screen layout
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Historical Data->Search for Historical Cases"
    Then I see section with name: "Search for Cases"
    And I see section with name: "Matching Cases"
    Then I see following fields in section
      | FIELD LABEL             | SECTION NAME    |
      | Case Identifier         | Core Attributes |
      | Alternative Identifier  | Core Attributes |
      | Case Name               | Core Attributes |
      | Assigned to             | Core Attributes |
      | Created Between         | Core Attributes |
      | Closed Between          | Core Attributes |

    Examples:
      | user  |
      | admin |

  Scenario Outline: Visual verification of Historical Matching Cases section
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Historical Data->Search for Historical Cases"
    Then I see column: "Case Name" in table in section: "VMRO_EIM_HistCasesSearchResults"
    Then I see column: "Case ID" in table in section: "VMRO_EIM_HistCasesSearchResults"
    Then I see column: "Case Date" in table in section: "VMRO_EIM_HistCasesSearchResults"
    Then I see column: "Status" in table in section: "VMRO_EIM_HistCasesSearchResults"
    Then I see column: "Number of Alerts" in table in section: "VMRO_EIM_HistCasesSearchResults"
    Then I see column: "Last Change Date" in table in section: "VMRO_EIM_HistCasesSearchResults"
    Then I see column: "Last Change By" in table in section: "VMRO_EIM_HistCasesSearchResults"

    Examples:
      | user  |
      | admin |

  Scenario Outline: Verification of cases search functionality
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Historical Data->Search for Historical Cases"
    And I click button with label: "Clear"
    And I click button with label: "Submit"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    Then I should see message: "VMHISTWRN001 - At least one search criteria must be specified in either the 'CORE ATTRIBUTES' region of the screen."
    When I click button with label: "Clear"
    And I enter value: "<wrong_value>" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Submit"
    Then I should see message: "CFG-10059 - There were validation errors, see below."
    Then I should see message: "CFG-10027 - Case Identifier exceeds maximum length of 32."
    When I enter value: "%1033%" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Submit"
    #And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I click first link on table with id: "VMRO_EIM_HistCasesSearchResults_interactiveListTable"
    Then I am on Historical Case Details Page

    Examples:
      | user  | wrong_value |
      | admin | Lorem ipsum dolor sit amet, consectetuer adipiscing elit. Aenean commodo ligula eget dolor. Aenean massa. Cum sociis natoque penatibus et magnis dis parturient montes, nascetur ridiculus mus. Donec quam felis, ultricies nec, pellentesque |