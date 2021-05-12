@ignore
@REVIEW_ME
@wlm
@P2
@SingleLookupWLMAlerts
Feature: [WLM][P2] Processing - Single Lookup

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario:  Test to create test user for below scenarios
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Create User" to call screen
    And I enter value: "wlminvestigatorproc" to text field: "LOGIN"
    And I enter value: "Password1" to text field: "PASSWORD"
    And I enter value: "Password1" to text field: "CONFIRM_PASSWORD"
    And I enter value: "AT-wlmadhoc" to text field: "FIRST_NAME"
    And I enter value: "AT-investigatoradhoc" to text field: "LAST_NAME"
    #AFTERCARE And I select value: "DNB_WLM_HomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I select value: "DNB_WLM_HomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I click on tab with label: "Groups"
    And I select values: "Prg-NR_admin-DNB" from multi-choice list with name: "LIST_FROM"
    And I click button to move from left to right
    And I click button with label: "Save"
    And I select menu option: "Logout" to call screen
    And I am on login page
    And I log into application by login: "wlminvestigatorproc" and password: "Password1"
    And I select menu option: "Home Page" to call screen
    #AFTERCARE And I see page with title: "Payments Home Page"
    And I see page with title: "Payments Home Page"
    And I select menu option: "Logout" to call screen

#  @DNBPLATMIG-34
#  Scenario Outline:  Test to create Single Lookup WLM alerts
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Watchlist Manager->Ad hoc Lookup" to call screen
#    And I see page with title: "Ad hoc Lookup"
#    And I select value: "<DATABASE_SOURCE>" from dropdown list with name: "DS_ID"
#    And I click button with label: "Change"
#    And I enter values to the text fields: "<VALUES_AND_TEXT_FIELDS>"
#    And I click radio button with value : "TRUE" on field name: "storeAlert"
#    And I click button with label: "Perform"
#    And I click first link in field id: "popup_WLM_SingleLookupResults_EimInt_v"
#    And I store value in field: "cell_WLM_AlertsListPopUp_AlertIdentifier" in row: "1" in popup section name: "List of Alerts"
#    And I click button with label: "Close"
#    And I select menu option: "Logout" to call screen
#    And I log into application by login: "wlminvestigatorproc" and password: "Password1"
#    And I select menu option: "Home Page" to call screen
#    And I maximise section: "Search for Alerts"
#    And I click section with label: "Core Attributes"
#    And I enter value: "[cell_WLM_AlertsListPopUp_AlertIdentifier]" to text field with Id: "DNB_WLM_HomeAlertsSearch__WLM_AlertsSearch_AlertID"
#    And I click button with label: "Search"
#    And I see at least: "1" rows in section name: "WLM Payments"
#    And I select menu option: "Logout" to call screen
#    Then I am on login page
#
#    #VALUES_AND_TEXT_FIELDS PATTERN: {field1_name##field1_value},{field2_name##field2_value}, etc.
#    Examples:
#      | DATABASE_SOURCE | VALUES_AND_TEXT_FIELDS                                                              |
#      | SWIFT_DK        | {REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na} |

  @DNBPLATMIG-34
  Scenario Outline:  Test to create Single Lookup WLM alerts
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Watchlist Manager->Ad hoc Lookup" to call screen
    And I see page with title: "Ad hoc Lookup"
    And I select value: "<DATABASE_SOURCE>" from dropdown list with name: "DS_ID"
    And I click button with label: "Change"
    And I enter values to the text fields: "<VALUES_AND_TEXT_FIELDS>"
    And I click radio button with value : "TRUE" on field name: "storeAlert"
    And I click button with label: "Perform"
    And I click first link in field id: "popup_WLM_SingleLookupResults_EimInt_v"
    And I store value in field: "cell_WLM_AlertsListPopUp_AlertIdentifier" in row: "1" in popup section name: "List of Alerts"
    And I click button with label: "Close"
    And I select menu option: "Logout" to call screen
    #VALUES_AND_TEXT_FIELDS PATTERN: {field1_name##field1_value},{field2_name##field2_value}, etc.
    Examples:
      | DATABASE_SOURCE | VALUES_AND_TEXT_FIELDS                                                              |
#      | SWIFT_GB        | {REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na} |
#      | SWIFT_CN        | {REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na} |
#      | SWIFT_DE        | {REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na} |
#      | SWIFT_FI        | {REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na} |
      | SWIFT_NO        | {REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na} |
      | SWIFT_SG        | {REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na} |
      | SWIFT_SE        | {REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na} |
      | DS_CN           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
      | DS_DE           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
      | DS_DK           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
      | DS_FI           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
      | DS_GB           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
      | DS_NO           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
      | DS_SE           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
      | DS_SG           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
