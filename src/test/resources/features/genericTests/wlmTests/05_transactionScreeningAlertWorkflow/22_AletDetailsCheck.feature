#mvn clean verify -Dcucumber.filter.tags="@01_Pass" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTs
@WlmTsAlerts
@01_Pass
@screenshot

Feature: WLM - TS - 001 - Alert - Pass key action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Pass action (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "WLM->Alerted RT Transactions"
    And I click element by id: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I enter value: "01/06/2024" to text field with Id: "WLMRB_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM"
    And I click element by id: "Search_spanicon"
    And I select the first not locked Transaction on Alerted RT Transactions
    And I select the first not locked alert on Alerted RT Transactions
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
      | user      |
      | rbi-admin |
