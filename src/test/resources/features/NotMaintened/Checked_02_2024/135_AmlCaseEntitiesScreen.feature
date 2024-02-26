#mvn clean verify -Dtags="@135" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@135
@NetReveal
@AmlCaseEntitiesScreen
@AML

Feature: 135 AML Case Entities Screen

  Background:
    Given I open NetReveal Environment

  @135-1
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 135-1 Verify that the "<User>" user can access the AML Case Entities screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Entities"
    Then I assert that screen ID of the page contains: "EIM_Case_Entities"
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @135-2
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 135-2 Verify that the "<User>" user can access the "<Tab>" tab on the AML Case Entities screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Entities"
    Then I assert that screen ID of the page contains: "EIM_Case_Entities"
    When I click on tab with label: "<Tab>"
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab            |
      | AML Read-Only Nordea Bank group | Current Alerts |
      | AML Read-Only Nordea Bank group | Related Alerts |
      | AML Read-Only Nordea Bank group | Related Cases  |
      | AML Read-Only Nordea Bank group | Accounts       |
      | AML Read-Only Nordea Bank group | Cards          |
      | AML Read-Only Nordea Bank group | Transactions   |
      | AML Read-Only Nordea Bank group | Events         |
      | AML Read-Only Nordea Bank group | Minor Groups   |

  @135-3
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 135-3 Verify that the "<User>" user cannot see any active workflow action button under the "<Tab>" tab on the AML Case Entities screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click button with label: "Entities"
    And I click on tab with label: "<Tab>"
    Then I assert that I cannot see any active workflow action button under the "<Tab>" tab on the AML Case Entities screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab            |
      | AML Read-Only Nordea Bank group | Current Alerts |
      | AML Read-Only Nordea Bank group | Related Alerts |
      | AML Read-Only Nordea Bank group | Related Cases  |
      | AML Read-Only Nordea Bank group | Accounts       |
      | AML Read-Only Nordea Bank group | Cards          |
      | AML Read-Only Nordea Bank group | Transactions   |
      | AML Read-Only Nordea Bank group | Events         |
      | AML Read-Only Nordea Bank group | Minor Groups   |

#  @135-4
#    @ignore
#    @Functional
#    @Negative
#    @AML
#    @BasePlat
#    @Permissions
#    @Visibility
#    @ActionUnavailable
#  Scenario Outline: 135-4 Verify that the "<User>" user cannot unlink an entity under the "<Tab>" tab on the AML Case Entities screen
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Cases"
#    And I provide and submit a search criteria on All Cases screen:
#      | field           | value             |
#      | Case Identifier | <Case Identifier> |
#    And I open the first not locked case from the search results list on All Cases screen
#    And I click button with label: "Entities"
#    And I click on tab with label: "<Tab>"
#    Then I assert that the Unlink action button is inactive on the AML Case Entities screen
#    And I am on Main Menu
#    And I log out
#
#    @P3
#    @EBE000320-3737
#    Examples:
#      | User                            | Case Identifier | Tab            |
#      | AML Read-Only Nordea Bank group | C210401390      | Current Alerts |
##      | AML Read-Only Nordea Bank group | C210401390      | Related Cases  |
##      | AML Read-Only Nordea Bank group | C210401390      | Accounts       |
##      | AML Read-Only Nordea Bank group | C210401390      | Transactions   |
#
#  @135-5
#    @ignore
#    @Functional
#    @Positive
#    @AML
#    @BasePlat
#    @Permissions
#  Scenario Outline: 135-5 Verify that the "<User>" user can access the <Entity> Details screen from the AML Case Entities screen
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Cases"
#    And I provide and submit a search criteria on All Cases screen:
#      | field           | value             |
#      | Case Identifier | <Case Identifier> |
#    And I open the first not locked case from the search results list on All Cases screen
#    And I click button with label: "Entities"
#    And I click on tab with label: "<Tab>"
#    And I click on the first "<Value>" value in the results table on the AML Case Entities screen
#    Then I assert that screen ID of the page contains: "<Screen ID>"
#    And I am on Main Menu
#    And I log out
#
#    @P3
#    @EBE000320-3737
#    Examples:
#      | User                            | Case Identifier | Tab            | Value            | Entity      | Screen ID                       |
#      | AML Read-Only Nordea Bank group | C210401390      | Current Alerts | Alert Identifier | Alert       | AML__iAlertDetails_Manual_v32   |
#      | AML Read-Only Nordea Bank group | C210401390      | Related Cases  | Case Name        | Case        | AML__iCaseDetails_v32           |
#      | AML Read-Only Nordea Bank group | C210401390      | Accounts       | Account ID       | Account     | EIM_Case_SubjectAccountDetails  |
#      | AML Read-Only Nordea Bank group | C210401390      | Transactions   | Transaction ID   | Transaction | EIM__iTransactionSummaryDetails |