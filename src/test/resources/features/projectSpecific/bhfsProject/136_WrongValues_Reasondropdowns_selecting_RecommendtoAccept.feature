#mvn clean verify -Dcucumber.filter.tags="@PRO_136_WrongValues_Reasondropdowns_selecting_RecommendtoAccept"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_136_WrongValues_Reasondropdowns_selecting_RecommendtoAccept
@BHFSGEP-4351
@screenshot

Feature: Project Specific - 136 - Wrong values of reason dropdowns when selecting 'Recommend to Accept' action for CDD alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Wrong values of reason dropdowns when selecting 'Recommend to Accept' action for CDD alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I click element with label: "Recommend to Accept"
    And I select value: "Client Identified" from dropdown list with name: "REASON_CODE"
    And I select value: "Economic Justification" from dropdown list with name: "REASON_CODE"
    And I select value: "Irrelevant Alert" from dropdown list with name: "REASON_CODE"
    And I select value: "No Match" from dropdown list with name: "REASON_CODE"
    And I select value: "Other" from dropdown list with name: "REASON_CODE"
    And I select value: "Source Of Funds Identified" from dropdown list with name: "REASON_CODE"
    And I select value: "Client Identified" from dropdown list with name: "REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit_GetNextAlert__EIM_Comment"
    And I click element by text: "Stay on this alert"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    # SAME USER CAN NOT CLOSE
    #When I click element with label: "Close Accept"
    #And I select value: "Client Identified" from dropdown list with name: "REASON_CODE"
    #And I select value: "Economic Justification" from dropdown list with name: "REASON_CODE"
    #And I select value: "Irrelevant Alert" from dropdown list with name: "REASON_CODE"
    #And I select value: "No Match" from dropdown list with name: "REASON_CODE"
    #And I select value: "Client Identified" from dropdown list with name: "REASON_CODE"
    #And I enter value: "test" to text field with Id: "CDD_ReasonAndCommentEdit_GNA__EIM_Comment"
    #And I click element by text: "Stay on this alert"
    #And I click element by id: "Save"
    #Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "Recommend to Accept" in: " ACTION_RESOURCE_KEY"
    And I see text: "<performed by>" in: " PERFORMED_BY"
    And I see text: "Under Investigation" in: " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Recommend to Accept" in: " TO_STATUS_RESOURCE_KEY"
    And I see text: "Client Identified" in: " REASON_RESOURCE_KEY"
    #Then I see text: "Close Accept" in: " ACTION_RESOURCE_KEY"
    #And I see text: "<performed by>" in: " PERFORMED_BY"
    #And I see text: "Recommend to Accept" in: " FROM_STATUS_RESOURCE_KEY"
    #And I see text: "Closed - Accepted" in: " TO_STATUS_RESOURCE_KEY"
    #And I see text: "Client Identified" in: " REASON_RESOURCE_KEY"


    Examples:
      | user               | id | performed by       |
      | test-cddsupervisor |    | test-cddsupervisor |
