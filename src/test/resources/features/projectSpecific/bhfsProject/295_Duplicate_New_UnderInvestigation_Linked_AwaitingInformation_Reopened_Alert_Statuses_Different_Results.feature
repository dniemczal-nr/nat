#mvn clean verify -Dcucumber.filter.tags="@PRO_295_Duplicate_New_UnderInvestigation_Linked_AwaitingInformation_Reopened_Alert_Statuses_Different_Results" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_295_Duplicate_New_UnderInvestigation_Linked_AwaitingInformation_Reopened_Alert_Statuses_Different_Results
@BHFS-2648
@screenshot

Feature: Project Specific - 295 - Duplicate "New", "Under Investigation", "Linked", "Awaiting Information", "Reopened" Alert statuses with different results

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Duplicate "New", "Under Investigation", "Linked", "Awaiting Information", "Reopened" Alert statuses with different results
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I click on maximise with id: "outerSectionEIMBHFS_MyAlertsSearch"
    And I enter value: "03/04/2014" to text field with ValueName: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "EIMBHFS_AlertStatus_3_tokenised_dropdown_EIMBHFS_MyAlertsSearch"
    And I select value: "<status id>" from multi-choice dropdown list with name: "STATUS_ID"
    And I select value: "<domain id>" from dropdown list with name: "DOMAIN_ID"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    Then I see link with text: "<keyactions>"
    And I am logging out

    Examples:
      | user  | domain id | status id                  | keyactions                              |
#      | admin | CDD - IDV | New (IDV)                  | New (IDV): Key Actions                  |
      | admin | CDD - IDV | Linked (IDV)               | Linked (IDV): Key Actions               |
      | admin | CDD - IDV | Under Investigation (IDV)  | Under Investigation (IDV): Key Actions  |
      | admin | WLM       | Awaiting Information (WLM) | Awaiting Information (WLM): Key Actions |
      | admin | WLM       | Reopened (WLM)             | Reopened (WLM): Key Actions             |