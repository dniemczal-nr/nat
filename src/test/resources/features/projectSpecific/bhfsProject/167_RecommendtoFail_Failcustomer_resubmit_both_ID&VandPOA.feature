#mvn clean verify -Dcucumber.filter.tags="@PRO_167_RecommendtoFail_Failcustomer_resubmit_both_ID&VandPOA"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_167_RecommendtoFail_Failcustomer_resubmit_both_ID&VandPOA
@BHFSGEP-5411
@screenshot

Feature: Project Specific - 167 - Recommend to Fail - 'Fail - customer to resubmit both ID&V and POA'

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Recommend to Fail - 'Fail - customer to resubmit both ID&V and POA'
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click on supplementary attributes : "ab-section-divider"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<value>" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I see link with text: "<text>"
    And I see value: "Recommend to Fail" in field: "textbutton left" in section name: "<text>"
    When I click element by id: "<assignid>"
    And I select value: "Fail-customer to resubmit POA" from dropdown list with name: "REASON_CODE"
    And I select value: "Fail-customer to resubmit bank verification" from dropdown list with name: "REASON_CODE"
    And I select value: "Fail-disqualifying applicant from on-boarding" from dropdown list with name: "REASON_CODE"
    And I select value: "Fail-further information required" from dropdown list with name: "REASON_CODE"
    And I select value: "Fail-customer to resubmit ID&V" from dropdown list with name: "REASON_CODE"
    And I select value: "Fail-customer to resubmit both ID&V and POA" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "There were validation errors" in: "ab-notification error"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "Recommend to Fail" in: " ACTION_RESOURCE_KEY"
    And I see text: "<value>" in: " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Recommend to Fail" in: " TO_STATUS_RESOURCE_KEY"
    And I see text: "Fail-customer to resubmit both ID&V and POA" in: " REASON_RESOURCE_KEY"

    Examples:
      | user  | id | value                     | text                                   | assignid                  |
      | admin |    | Under Investigation (IDV) | Under Investigation (IDV): Key Actions | BHFSIDV__uRecommendToFail |