#mvn clean verify -Dcucumber.filter.tags="@PRO_304_Rework_Action_Moved_WLM_Alert_From_Referred_To_Under_Review_Status"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_304_Rework_Action_Moved_WLM_Alert_From_Referred_To_Under_Review_Status
@BHFSGEP-3071
@screenshot

Feature: Project Specific - 304 - 'Rework' action moved WLM Alert from 'Referred' to 'Under Review' status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 'Rework' action moved WLM Alert from 'Referred' to 'Under Review' status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "WLMBHFS_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    #And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I select value: "<status id>" from multi-choice dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in Days From"
    And I clear field with title: "Age in Days To"
    And I select today date for field: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "New: Key Actions"
    When I click element by id: "WLM__uReferSingleAlert(New)_EimInt"
    And I enter value: "test" to text field with Id: "WLM__ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see link with text: "Referred: Key Actions"
    When I click element by id: "WLMBHFS_Rework_ReferredToUnderreview"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see link with text: "Under Review: Key Actions"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "Refer" in: " ACTION_RESOURCE_KEY"
    And I see text: "test wlmsupervisor" in: " PERFORMED_BY"
    And I see text: "New" in: " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Referred" in: " TO_STATUS_RESOURCE_KEY"
    And I see text: "Referred" in: " FROM_STATUS_RESOURCE_KEY"
    And I see text: "Under Review" in: " TO_STATUS_RESOURCE_KEY"
    And I see value: "test wlmsupervisor" in cell: "5" in row: "1" in section id: "sectionContent-section2987"
    And I see value: "New" in cell: "6" in row: "1" in section id: "sectionContent-section2987"
    And I see value: "Referred" in cell: "7" in row: "1" in section id: "sectionContent-section2987"
    And I see value: "test wlmsupervisor" in cell: "5" in row: "2" in section id: "sectionContent-section2987"
    And I see value: "Referred" in cell: "6" in row: "2" in section id: "sectionContent-section2987"
    And I see value: "Under Review" in cell: "7" in row: "2" in section id: "sectionContent-section2987"
    When I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    #And I click on maximise with id: "outerSectionWLM_MyAlertsSearch"
    And I click on maximise with id: "outerSectionWLMBHFS_MyAlertsSearch"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select today date for field: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "Under Review: Key Actions"

    Examples:
      | user               | id | status id |
      | test-wlmsupervisor | w% | New       |