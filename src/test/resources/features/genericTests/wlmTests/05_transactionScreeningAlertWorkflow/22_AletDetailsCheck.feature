#mvn clean verify -Dcucumber.filter.tags="@01_Pass" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTs
@WlmTsAlerts
@22_AletDetailsCheck
@screenshot
@QuickRegressionAlerts

Feature: WLM - TS - 022 - Alert - Alert Details check

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if screen contains expected information
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "WLM->Alerted RT Transactions"
    And I click element by id: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I enter value: "01/06/2024" to text field with Id: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I click element by id: "Search_spanicon"
    And I enter value: "<status>" to text field with title: "Consolidated Status"
    And I select the first not locked Transaction on Alerted RT Transactions
    And I select the first not locked "<status>" alert on Alerted RT Transactions
    Then I see any text in section: "pairRight fieldspan_WLM_AlertDetails_AlertID"
    And I see any text in section: "pairRight fieldspan_WLM_AlertDetails_ModelName"
    And I see any text in section: "pairRight fieldspan_WLM_AlertDetails_Status "
    And I see any text in section: "pairRight fieldspan_WLM_AlertDetails_DataSource"
    And I see any text in section: "pairRight fieldspan_WLM_AlertDetails_DetectionCheck"
    And I see any text in section: "pairRight fieldspan_WLM_AlertDetails_LastUpdatedBy"
    And I see any text in section: "sectionDetailRow  row-0 col-1 first-row "
    And I see text: "Transaction Screening" in: "pairRight fieldspan_WLM_AlertDetails_TypeSubType"
    And I see any text in section: "pairRight fieldspan_WLM_AlertDetails_OpenedFor"
    And I see any text in section: "ab-percentage-field-bar"
    And I see any text in section: "pairRight fieldspan_WLM_AlertDetails_LastUpdatedOn ab-control ab-date-field ab-date-time-field"
    And I see any text in section: "pairRight fieldspan_WLM_AlertDetails_MessageID"
    And I see any text in parsed fields section: "WLM_SwiftMessageInfo_EimInt_v46row13"
    And I see any text in parsed fields section: "WLM_SwiftMessageInfo_EimInt_v46row39"
    And I see any text in parsed fields section: "WLM_SwiftMessageInfo_EimInt_v46row105"

    Examples:
      | user      | status |
      | rbi-admin | Hit    |
