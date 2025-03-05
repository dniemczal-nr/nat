#mvn clean verify -Dcucumber.filter.tags="@PRO_306_Refer_Action_Moved_WLM_Alert_From_UnderReview_To_Referred"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_306_Refer_Action_Moved_WLM_Alert_From_UnderReview_To_Referred
@BHFSGEP-3072
@screenshot

Feature: Project Specific - 306 - 'Refer' action moved WLM Alert from 'Under Review' to 'Referred' to status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 'Refer' action moved WLM Alert from 'Under Review' to 'Referred' to status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    #And I click element by id: "WLMBHFS_AlertsSearch_SupplementaryAttr_Static"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I clear field with title: "Age in Days From"
    And I clear field with title: "Age in Days To"
    And I select today date for field: "LATEST_ACTION_TIMESTAMP_FROM"
    And I select today date for field: "CREATION_TIMESTAMP_FROM"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Review" from dropdown list with name: "STATUS_ID"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Under Review: Key Actions"
    When I click element by id: "WLMBHFS_Refer_UnderreviewToReferred"
    #And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    #And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see link with text: "Referred: Key Actions"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "Refer" in: " ACTION_RESOURCE_KEY"
    And I see text: "<user>" in: " PERFORMED_BY"
    And I see text: "New" in: " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Referred" in: " TO_STATUS_RESOURCE_KEY"
    And I see text: "Referred" in: " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Under Review" in: " TO_STATUS_RESOURCE_KEY"

    Examples:
      | user                 | id | status id    |
      | test-wlminvestigator | w% | Under Review |
      | test-wlml3           | w% | Under Review |