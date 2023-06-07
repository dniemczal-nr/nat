@ignore
#@wlm
@P2
@SingleLookupWLMAlerts
Feature: [WLM][P2][DNBPLATMIG-34] Processing - Single Lookup

  Background:
    Given I open environment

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
    And I logout from application
    #VALUES_AND_TEXT_FIELDS PATTERN: {field1_name##field1_value},{field2_name##field2_value}, etc.
    Examples:
      | DATABASE_SOURCE | VALUES_AND_TEXT_FIELDS                                                              |
#      | SWIFT_GB        | {REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na} |
#      | SWIFT_CN        | {REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na} |
#      | SWIFT_DE        | {REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na} |
#      | SWIFT_FI        | {REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na} |
#      | SWIFT_NO        | {REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na} |
#      | SWIFT_SG        | {REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na} |
#      | SWIFT_SE        | {REVOLUTIONARY ORGANIZATION 17 NOVEMBER##50_na},{AL-JABBURI Sadi Tuma Abbas##51_na} |
      | DS_CN           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
      | DS_DE           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
      | DS_DK           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
      | DS_FI           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
      | DS_GB           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
      | DS_NO           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
      | DS_SE           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
      | DS_SG           | {Osama Bin Laden##addr},{IRVTBEBB##benbankbic},{Bin Laden##othername}               |
