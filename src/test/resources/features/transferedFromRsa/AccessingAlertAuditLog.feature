#mvn clean verify -Dtags="@AWorkflow_42" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealAxaUs
@AWorkflow
@AuditLog

Feature: Alert Workflow - Validate Audit Log Headers

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "wlmsupervisor"

  @AWorkflow_42
  Scenario Outline: Validate Audit Log Headers
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I provide and submit a search criteria on All Alerts page:
    | field           | value        |
    | Active/Inactive | Active       |
    | Data Source     | Subject      |
    | Date From       | 01/01/2005   |
    Then I open first available alert
    When I click Audit button on WLM Alert Details Page
    And I provide and submit a search criteria on Alert Audit Log page:
      | field                  | value           |
      | Performed Between From | 10/10/2005      |
    Then I assert that fields "<AuditLogHeadings>" are displayed in Audit Log
    And I check is export button is displayed on Alert Log
    And I am on Main Menu
    And I am logging out

    Examples:
    | AuditLogHeadings                                                    |
    | Date, Action, Comment, Performed By, From Status, To Status, Reason |