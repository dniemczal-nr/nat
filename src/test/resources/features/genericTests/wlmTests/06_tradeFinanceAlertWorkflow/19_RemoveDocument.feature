#mvn clean verify -Dcucumber.filter.tags="19_RemoveDocument" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTf
@WlmTfAlerts
@19_RemoveDocument
@TESTAUTOAI-626

Feature: WLM - TF - 019 - Alert - Remove Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Remove Document from TF Alert action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Trade Finance Alerted Transactions"
    And I enter value: "All Active" to trade finance status text field
    And I enter value: "AVAL" to trade finance organization unit text field
    And I click element by id: "WLMRB_TFBOLookupTransactionsWorklist_1__WLMRB_Work_AlertDateBetween_E_DATE_1__FROM"
    And I enter value: "01/06/2024" to text field with Id: "WLMRB_TFBOLookupTransactionsWorklist_1__WLMRB_Work_AlertDateBetween_E_DATE_1__FROM"
    And I click element by id: "Search_spanicon"
    And I click link with title: "Linked Alerts: ∇"
    And I select the first not locked alert on Trade Finance All Alerts Page
    And I navigate to "Attached Files" tab on TF Alert Details Page
    And I attach document on Alert Details Page
    Then I assert that remembered document is present on Alert Details Page
    When I delete first attached document using trash icon on Alert Details Page
    Then I assert that remembered document is deleted on Alert Details Page

    Examples:
      | user      |
      | rbi-admin |
