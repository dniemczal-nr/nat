#mvn clean verify -Dcucumber.filter.tags="@PRO_305_Rework_Action_Moved_WLM_Alert_From_Referred_To_Under_Review_Status"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_305_Rework_Action_Moved_WLM_Alert_From_Referred_To_Under_Review_Status
@BHFSGEP-3071
@screenshot

Feature: Project Specific - 305 - 'Rework' action moved WLM Alert from 'Referred' to 'Under Review' status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 'Rework' action moved WLM Alert from 'Referred' to 'Under Review' status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I click on maximise with id: "outerSectionWLMBHFS_MyAlertsSearch"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I enter value: "01/09/2020" to text field with ValueName: "CREATION_TIMESTAMP_FROM"
    #And I click element by id: "WLM_MyAlertsSearch_Status_tokenised_dropdown_WLM_MyAlertsSearch_select_tokenised_chosen"
    #And I enter value: "<status id>" to status type: "WLM_MyAlertsSearch_Status_tokenised_dropdown_WLM_MyAlertsSearch_select_tokenised_chosen"
    And I select value: "<status id>" from multi-choice dropdown list with name: "STATUS_ID"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "New: Key Actions"
    When I click element by id: "WLM__uReferSingleAlert(New)_EimInt"
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see link with text: "Referred: Key Actions"
    And I do not see field with label: "Rework" in section: "Referred: Key Actions"

    Examples:
      | user                 | id | status id |
      | test-wlminvestigator | w% | New       |