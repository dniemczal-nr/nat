#mvn clean verify -Dtags="@138" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@138
@NetReveal
@AmlCaseAuditLogScreen
@AML

Feature: 138 AML Case Audit Log Screen

  Background:
    Given I open NetReveal Environment

  @138-1
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 138-1 Verify that the "<User>" user can access the AML Case Audit Log screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Audit"
    Then I assert that screen ID of the page contains: "EIM_Case_AuditLog"
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

#  @138-2
#    @ignore
#    @Functional
#    @Positive
#    @BasePlat
#    @Permissions
#  Scenario Outline: 138-2 Verify that the "<User>" user can perform a search on the AML Case Audit Log screen
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Cases"
#    And I provide and submit a search criteria on All Cases screen:
#      | field           | value             |
#      | Case Identifier | <Case Identifier> |
#    And I open the first not locked case from the search results list on All Cases screen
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
#      | User                            | Case Identifier | Action      | Comment       | Performed By   |
#      | AML Read-Only Nordea Bank group | C210401387      | Create Case | Creating Case | admin lastname |