#mvn clean verify -Dcucumber.filter.tags="@PRO_310_Single_Key_Action_Refer_Moved_WLM_Alert_From_New_To_Referred_Status"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_310_Single_Key_Action_Refer_Moved_WLM_Alert_From_New_To_Referred_Status
@BHFSGEP-3526
@screenshot

Feature: Project Specific - 310 - Single Key Action 'Refer' moved WLM Alert from New to 'Referred' status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Single Key Action 'Refer' moved WLM Alert from New to 'Referred' status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I click on maximise with id: "outerSectionWLM_MyAlertsSearch"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I enter value: "01/09/2020" to text field with ValueName: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "WLM_MyAlertsSearch_Status_tokenised_dropdown_WLM_MyAlertsSearch_select_tokenised_chosen"
    And I enter value: "<status id>" to status type: "WLM_MyAlertsSearch_Status_tokenised_dropdown_WLM_MyAlertsSearch_select_tokenised_chosen"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "New: Key Actions"
    When I click element by id: "WLM__uReferSingleAlert(New)_EimInt"
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see link with text: "Referred: Key Actions"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click element by id: "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_GoToAlertDetails110_spanicon"
    Then I see link with text: "Referred: Key Actions"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "Refer" in: " ACTION_RESOURCE_KEY"
    And I see text: "test wlmsupervisor" in: " PERFORMED_BY"
    And I see text: "New" in: " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Referred" in: " TO_STATUS_RESOURCE_KEY"
    When I click element by id: "back"
    Then I see link with text: "Referred: Key Actions"
    When I click element by id: "WLM__uAlertAssign_EimInt"
    And I enter value: "WLM09 Supervisor" to text field with ValueName: "USER_NAME"
    And I select value: "WLM Supervisor Group" from dropdown list with name: "GROUP_ID"
    And I click element by id: "Search"
    And I click on link navigate to Page
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click icon button with hint: "Alert Audit Log"
    Then I see value: "test wlmsupervisor" in cell: "5" in row: "1" in section id: "sectionContent-section2987"
    And I see value: "New" in cell: "6" in row: "3" in section id: "sectionContent-section2987"
    And I see value: "Referred" in cell: "7" in row: "3" in section id: "sectionContent-section2987"
    And I see value: "test wlmsupervisor" in cell: "5" in row: "3" in section id: "sectionContent-section2987"
    And I see value: "Referred" in cell: "6" in row: "4" in section id: "sectionContent-section2987"
    And I see value: "Referred" in cell: "7" in row: "4" in section id: "sectionContent-section2987"
    And I see value: "test wlmsupervisor" in cell: "5" in row: "4" in section id: "sectionContent-section2987"

    Examples:
      | user               | id | status id |
      | test-wlmsupervisor | w% | New       |