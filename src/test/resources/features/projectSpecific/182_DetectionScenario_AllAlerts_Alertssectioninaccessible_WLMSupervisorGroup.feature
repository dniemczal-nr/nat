#mvn clean verify -Dcucumber.filter.tags="@PRO_182_DetectionScenario_AllAlerts_Alertssectioninaccessible_WLMSupervisorGroup" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_182_DetectionScenario_AllAlerts_AlertsSectioninAccessible_WLMSupervisorGroup
@BHFSGEP-5639
@screenshot

Feature: Project Specific - 182 - QC CDD workflow - Detection Scenario - VOn GW > All Alerts (WLM), the Matching Alerts section is inaccessible to the WLM Supervisor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: QC CDD workflow - Detection Scenario - On GW > All Alerts (WLM), the Matching Alerts section is inaccessible to the WLM Supervisor Group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click element by text: "View: Generic"
    And I click element by text: "Watch List Manager"
    Then I click element by id: "Search"
    And I click element by text: "View: Watch List Manager"
    And I click element by text: "Generic"

    Examples:
      | user                 |
      | test-wlminvestigator |
      | test-wlmsupervisor   |
      | test-wlml3           |
      | test-wlml4           |
      | test-wlml5           |

