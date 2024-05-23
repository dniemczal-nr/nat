#mvn clean verify -Dcucumber.filter.tags="@generateNewAlerts" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@GenerateNewAlerts

Feature: QA Data - Generate Single Lookup Alerts in Transaction Filtering type

  Background:
    Given I open NetReveal Environment

  @GenerateTfAlerts
  Scenario Outline: Generate Single Lookup Transaction Filtering Alert for value: "<values>"
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    And I select value: "GenericTransaction" from dropdown list with name: "DS_ID"
    And I click button with label: "Change"
    And I enter value: "<values>" to text field with Id: "sys_singlelookup_section_DSFields__charges_account_acc_name_mvf_0"
    And I enter value: "<accountType>" to text field with Id: "sys_singlelookup_section_DSFields__charges_account_acc_type_mvf_0"
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click popup field by id: "popup_WLM_SingleLookupResults_EimInt"
    And I click element by id: "WLM_SingleLookup_AlertsListPopUprow0"
    Then I see value: "Message Details" in field: "WLM_AlertDetailsMessageDetails_EimInt_v46tab"

    Examples:
      | users | values         | accountType |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Kaitlyn Heaphy | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |
      | admin | Adam Kowalski  | P           |

  @GenerateSanPepAlerts
  Scenario Outline: Generate Single Lookup San & PEP Alerts for QA environment
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    And I select value: "Subject" from dropdown list with name: "DS_ID"
    And I click button with label: "Change"
    And I enter value: "Y" to text field with Id: "sys_singlelookup_section_DSFields__delta_record_flag_mvf_0"
    And I enter value: "<values>" to text field with Id: "sys_singlelookup_section_DSFields__subject_name_mvf_0"
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click popup field by id: "popup_WLM_SingleLookupResults_EimInt"
    And I click element by id: "WLM_SingleLookup_AlertsListPopUprow0"
    Then I see value: "Assemble and View Alert Information" in text field: "EIM_AssembleViewAlertInformationtab"

    Examples:
      | users | values         |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Ubi Lipae      |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |
      | admin | Kurt Yeansford |

  @GenerateAMLAlerts
  Scenario Outline: Generate AML Alerts for QA environment
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I am providing and submitting a search criteria on Create Alert:
      | field             | value   |
      | Type/Sub-Type     | AML     |
      | Description       | BEST    |
      | Organization Unit | Europe  |
      | Score             | 55      |
      | Due Date          | default |
    Then I assert that Alert is created on Alert Details Page
    And I assert that Alert status is "Triage" on Alert Details Page

    Examples:
      | users |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |

  @GenerateAMLAlerts
  Scenario Outline: Generate AML Alerts for QA environment
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I am providing and submitting a search criteria on Create Alert:
      | field             | value                     |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Description       | BEST                      |
      | Organization Unit | Europe                    |
      | Score             | 55                        |
      | Due Date          | default                   |
    Then I assert that Alert is created on Alert Details Page
    And I assert that Alert status is "Triage" on Alert Details Page

    Examples:
      | users |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |

  @GenerateCddAlerts
  Scenario Outline: Generate AML Alerts for QA environment
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I am providing and submitting a search criteria on Create Alert:
      | field             | value      |
      | Type/Sub-Type     | CDD - ODD  |
      | Description       | test alert |
      | Organization Unit | Group      |
      | Score             | 77         |
      | Due Date          | default    |
    Then I assert that Alert is created on Alert Details Page
    And I assert that Alert status is "Under Investigation" on Alert Details Page

    Examples:
      | users |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |