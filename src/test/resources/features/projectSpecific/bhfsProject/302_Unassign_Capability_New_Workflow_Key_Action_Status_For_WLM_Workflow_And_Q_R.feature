#mvn clean verify -Dcucumber.filter.tags="@PRO_302_Unassign_Capability_New_Workflow_Key_Action_Status_For_WLM_Workflow_And_Q_R"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_302_Unassign_Capability_New_Workflow_Key_Action_Status_For_WLM_Workflow_And_Q_R
@BHFSGEP-2997
@screenshot

Feature: Project Specific - 302 - Unassign Capability (new workflow key action & status) for WLM workflow and Q+R

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Unassign Capability (new workflow key action & status) for WLM workflow and Q+R
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I enter value: "01/09/2020" to text field with ValueName: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "<keyactions>"
    And I do not see value: "Unassign" in field: "<keyactions>"

    Examples:
      | user  | domain                    | status    | id   | keyactions             |
      | admin | AML - Suspicious Activity | New       | A%   | New: Key Actions       |
      | admin | CDD - IDV                 | New (IDV) | CDD% | New (IDV): Key Actions |