#mvn clean verify -Dcucumber.filter.tags="@PRO_294_Duplicate_New_UnderInvestigation_Linked_AwaitingInformation_Reopened_Alert_Statuses_Different_Results" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_294_Duplicate_New_UnderInvestigation_Linked_AwaitingInformation_Reopened_Alert_Statuses_Different_Results
@BHFSGEP-2648
@screenshot

Feature: Project Specific - 294 - Duplicate "New", "Under Investigation", "Linked", "Awaiting Information", "Reopened" Alert statuses with different results

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Duplicate "New", "Under Investigation", "Linked", "Awaiting Information", "Reopened" Alert statuses with different results
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "<domain id>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see link with text: "<keyactions>"

    Examples:
      | user  | id   | domain id | status id                  | keyactions                              |
      | admin | CDD% | CDD - IDV | New (IDV)                  | New (IDV): Key Actions                  |
      | admin | CDD% | CDD - IDV | Linked (IDV)               | Linked (IDV): Key Actions               |
      | admin | CDD% | CDD - IDV | Under Investigation (IDV)  | Under Investigation (IDV): Key Actions  |
      | admin | W%   | WLM       | Awaiting Information (WLM) | Awaiting Information (WLM): Key Actions |
      | admin | W%   | WLM       | Reopened (WLM)             | Reopened (WLM): Key Actions             |