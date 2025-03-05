#mvn clean verify -Dcucumber.filter.tags="@PRO_311_Refer_Key_Action_Moved_WLM_Alert_From_Reopened_To_Referred_Status"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_311_Refer_Key_Action_Moved_WLM_Alert_From_Reopened_To_Referred_Status
@BHFSGEP-3527
@screenshot

Feature: Project Specific - 311 - 'Refer' Key action moved WLM Alert from Reopened to 'Referred' Status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 'Refer' Key action moved WLM Alert from Reopened to 'Referred' Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I select today date for field: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "New: Key Actions"
    When I click element by id: "WLM__uAlertAssign_EimInt"
    And I enter value: "qa admin" to text field with ValueName: "USER_NAME"
    And I select value: "EIM Administration group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link navigate to Page
    And I enter value: "test" to text field with Id: "WLMBHFS__ReasonAndCommentEdit__WLMBHFS_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see link with text: "New: Key Actions"
    When I click element by id: "WLM__uReferSingleAlert(New)_EimInt"
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see link with text: "Referred: Key Actions"
    And I am logging out
    When I log into NetReveal as "test-wlml5"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Referred" from dropdown list with name: "STATUS_ID"
    And I select today date for field: "CREATION_TIMESTAMP_FROM"
    And I select today date for field: "LATEST_ACTION_TIMESTAMP_FROM"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    And I hove over element with title: "WLM__uAlertAssign_EimInt"
    And I click element by id: "WLM__uCloseAlert(Referred)_EimInt"
    And I enter value: "test" to text field with Id: "WLM__ReasonCommentFlags__EIM_Comment"
    And I click element by text: "On Other Watch List"
    And I click radio button with label: "Stay on this alert"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see link with text: "Confirmed: Key Actions"
    When I click element by id: "WLM__uAlertReopen_EimInt"
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see link with text: "Reopened (WLM): Key Actions"
    When I click element by id: "WLM__uAlertAssign_EimInt"
    And I enter value: "WLM L5" to text field with ValueName: "USER_NAME"
    And I select value: "WLM L5 Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link navigate to Page
    And I enter value: "test" to text field with Id: "WLMBHFS__ReasonAndCommentEdit__WLMBHFS_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see link with text: "Reopened (WLM): Key Actions"
    When I click element by id: "WLM__uReferSingleAlert(Reopened)_EimInt_spanicon"
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see link with text: "Referred: Key Actions"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "WLM L5" in: " PERFORMED_BY"
    And I see text: "New" in: " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Referred" in: " TO_STATUS_RESOURCE_KEY"

    Examples:
      | user  | id | status id |
      | admin | w% | New       |