#mvn clean verify -Dcucumber.filter.tags="@SNBV8_QAsinglelookup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PsBackground
@SNBV8_QAsinglelookup

Feature: SNBV8-QA Data - Generate Single Lookup Alerts

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Generate Single Lookup Alerts for QA environment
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
      | users | values          |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | George Chambers |
      | admin | Ronald Frost    |
      | admin | Ronald Frost    |
      | admin | Ronald Frost    |
      | admin | Ronald Frost    |
      | admin | Ronald Frost    |
      | admin | Ronald Frost    |
      | admin | Ronald Frost    |
      | admin | Ronald Frost    |
      | admin | Ronald Frost    |
      | admin | Ronald Frost    |
      | admin | Ronald Frost    |
      | admin | Ronald Frost    |
      | admin | Ronald Frost    |
      | admin | Ricky Davies    |
      | admin | Ricky Davies    |
      | admin | Ricky Davies    |
      | admin | Ricky Davies    |
      | admin | Ricky Davies    |
      | admin | Ricky Davies    |
      | admin | Ricky Davies    |
      | admin | Ricky Davies    |
      | admin | Ricky Davies    |
      | admin | Ricky Davies    |
      | admin | Ricky Davies    |
      | admin | Ricky Davies    |
      | admin | Ricky Davies    |
      | admin | Ricky Davies    |
      | admin | Julia Barrett   |
      | admin | Julia Barrett   |
      | admin | Julia Barrett   |
      | admin | Julia Barrett   |
      | admin | Julia Barrett   |
      | admin | Julia Barrett   |
      | admin | Julia Barrett   |
      | admin | Julia Barrett   |
      | admin | Julia Barrett   |