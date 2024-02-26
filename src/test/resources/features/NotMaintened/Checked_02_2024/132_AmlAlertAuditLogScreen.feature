#mvn clean verify -Dtags="@132" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@132
@NetReveal
@AmlAlertAuditLogScreen
@AML

Feature: 132 AML Alert Audit Log Screen

  Background:
    Given I open NetReveal Environment

  @132-1
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 132-1 Verify that the "<User>" user can access the AML Alert Audit Log screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click button with label: "Audit"
    Then I assert that screen ID of the page contains: "EIM_Alert_AuditLog"
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

#  @132-2
#    @ignore
#    @Functional
#    @Positive
#    @BasePlat
#    @Permissions
#  Scenario Outline: 132-2 Verify that the "<User>" user can perform a search on the AML Alert Audit Log screen
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Generic"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field    | value      |
#      | Alert ID | <Alert ID> |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I click button with label: "Audit"
#    And I provide and submit a search criteria on EIM Audit Log Search screen:
#      | field        | value |
#      | Performed By | %     |
#    Then I assert that audit log contains following data on Eim Audit Log Search screen:
#      | Action   | Comment   | Performed By   |
#      | <Action> | <Comment> | <Performed By> |
#    And I am on Main Menu
#    And I log out
#
#    @P3
#    @EBE000320-3737
#    Examples:
#      | User                            | Alert ID    | Action       | Comment        | Performed By   |
#      | AML Read-Only Nordea Bank group | A2104026928 | Create Alert | Creating Alert | admin lastname |