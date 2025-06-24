#mvn clean verify -Dcucumber.filter.tags="@10_ConfirmDomesticRelatedPEP" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmAlerts
@WlmEs
@WlmEsAlerts
@10_ConfirmDomesticRelatedPEP
#@QuickRegressionAlerts

Feature: WLM - ES - 010 - Alert - Confirm Domestic Related PEP key action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Undo Fail action (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "WLM->Alerted Entities"
    And I click element by id: "WLMRB_CustomerFilter__WLMRB_Work_AlertDateBetween_DATE__FROM"
    And I select today date for field: "WLMRB_CustomerFilter__WLMRB_Work_AlertDateBetween_DATE__FROM"
    And I enter value: "AVAL" to alerted entities organization unit text field
    And I click element by id: "Search_spanicon"
    And I enter value: "<status>" to text field with title: "Consolid. Status"
    And I wait for end of the processing
    And I click link with title: "Linked Alerts: ∇"
    And I wait for end of the processing
    And I select the first not locked alert on Alerted Entities All Alerts Page
    And I select key action "Fail" and reason "Other" on RBI Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is exactly "Failed" on Alert Details Page
    And I select key action "Confirm Domestic Related PEP" and reason "Other" on RBI Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is exactly "Failed Domestic Related PEP" on Alert Details Page

    Examples:
      | user      | status |
      | rbi-admin | Hit    |