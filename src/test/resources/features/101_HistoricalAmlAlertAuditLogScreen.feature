#mvn clean verify -Dtags="@101" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@101
@NetReveal
@HistoricalAmlAlertAuditLogScreen
@AML
@HistoricalAlert

Feature: 101 Historical AML Alert Audit Log screen

  Background:
    Given I open NetReveal Environment

  @101-1
  @AuditLog
  @Screens
  @Positive
  @Functional
  @ignore
  Scenario: 101-1 Verify that action is visible on audit log screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value           |
      | Alert ID | A20150901001254 |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Audit Log" screen from the Historical AML Alert Details screen
    And I provide and submit a search criteria on EIM Audit Log Search screen:
      | field        | value |
      | Performed By | %     |
    Then I assert that I see following actions on EIM Audit Log screen:
      | Link Transaction To Alert |
      | Link Customer To Alert    |

  @101-2
  @AuditLog
  @Screens
  @Positive
  @Functional
  @ignore
  Scenario Outline: 101-2 Verify that comment "<Comment>" is visible on audit log screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value      |
      | Alert ID | <Alert ID> |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Audit Log" screen from the Historical AML Alert Details screen
    And I provide and submit a search criteria on EIM Audit Log Search screen:
      | field        | value |
      | Performed By | %     |
    Then I assert that audit log contains following data on Eim Audit Log Search screen:
      | Action   | Comment Text | Performed By   |
      | <Action> | <Comment>    | admin lastname |
    And I am on Main Menu
    And I log out

  @EBE000320-3592
    Examples:
      | Comment | Alert ID    | Action                 |
      | test    | A1701117397 | Alert Close ( Triage ) |

  @101-3
  @ignore
  @Functional
  @Positive
  @BasePlat
  @Screens
  @Permissions
  Scenario Outline: 101-3 Verify that the "<User>" user can access the Historical AML Alert Audit Log screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Historical AML Alerts"
    And I provide and submit a search criteria on the All Historical AML Alerts screen:
      | field    | value |
      | Alert ID | %1%   |
    And I click on the first "Alert ID" value in the alerts table on the All Historical AML Alerts screen
    And I go to the "Audit Log" screen from the Historical AML Alert Details screen
    Then I assert that the title of the page contains: "Audit Log for Historical Alert"
    And I am on Main Menu
    And I log out

  @P3
  @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |