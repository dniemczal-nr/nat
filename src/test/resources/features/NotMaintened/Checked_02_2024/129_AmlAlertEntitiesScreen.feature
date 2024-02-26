#mvn clean verify -Dtags="@129" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@129
@NetReveal
@AmlAlertEntitiesScreen
@AML

Feature: 129 AML Alert Entities Screen

  Background:
    Given I open NetReveal Environment

  @129-1
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 129-1 Verify that the "<User>" user can access the AML Alert Entities screen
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
    And I click button with label: "Entities"
    Then I assert that screen ID of the page contains: "EIM_Alert_Entities"
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @129-2
    @ignore
    @Functional
    @Positive
    @BasePlat
    @Screens
    @Permissions
  Scenario Outline: 129-2 Verify that the "<User>" user can access the "<Tab>" tab on the AML Alert Entities screen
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
    And I click button with label: "Entities"
    Then I assert that screen ID of the page contains: "EIM_Alert_Entities"
    When I click on tab with label: "<Tab>"
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab            |
      | AML Read-Only Nordea Bank group | Related Alerts |
      | AML Read-Only Nordea Bank group | Related Cases  |
      | AML Read-Only Nordea Bank group | Accounts       |
      | AML Read-Only Nordea Bank group | Cards          |
      | AML Read-Only Nordea Bank group | Transactions   |
      | AML Read-Only Nordea Bank group | Events         |

  @129-3
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 129-3 Verify that the "<User>" user cannot see the "<Action>" action button under the "<Tab>" tab on the AML Alert Entities screen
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
    And I click button with label: "Entities"
    And I click on tab with label: "<Tab>"
    Then I assert that I cannot see the "<Action>" action button on the AML Alert Entities screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab            | Action                                               |
      | AML Read-Only Nordea Bank group | Related Alerts | Send notification                                    |
      | AML Read-Only Nordea Bank group | Related Alerts | Send Email                                           |
      | AML Read-Only Nordea Bank group | Related Alerts | Create new task and associate with selected alert(s) |
      | AML Read-Only Nordea Bank group | Related Alerts | Link alert(s) to a new case                          |
      | AML Read-Only Nordea Bank group | Related Alerts | Link selected alert(s) to the current case           |
      | AML Read-Only Nordea Bank group | Related Alerts | Link alert(s) to an existing case                    |
      | AML Read-Only Nordea Bank group | Related Alerts | Assign                                               |
      | AML Read-Only Nordea Bank group | Related Cases  | Add Note                                             |
      | AML Read-Only Nordea Bank group | Related Cases  | Send notification                                    |
      | AML Read-Only Nordea Bank group | Related Cases  | Send Email                                           |
      | AML Read-Only Nordea Bank group | Related Cases  | Create New Task                                      |
      | AML Read-Only Nordea Bank group | Related Cases  | Link to a New Minor Group                            |
      | AML Read-Only Nordea Bank group | Related Cases  | Link selected cases to current case                  |
      | AML Read-Only Nordea Bank group | Related Cases  | Link to an Existing Minor Group                      |
      | AML Read-Only Nordea Bank group | Related Cases  | Assign                                               |
      | AML Read-Only Nordea Bank group | Accounts       | Create case on selected account(s)                   |
      | AML Read-Only Nordea Bank group | Accounts       | Link selected account(s) to the current case         |
      | AML Read-Only Nordea Bank group | Accounts       | Link selected account(s) to an existing case         |
      | AML Read-Only Nordea Bank group | Accounts       | Create new alert on selected account(s)              |
      | AML Read-Only Nordea Bank group | Accounts       | Link an account to the Alert                         |
      | AML Read-Only Nordea Bank group | Cards          | Create a new case on selected card(s)                |
      | AML Read-Only Nordea Bank group | Cards          | Link selected card(s) to the current case            |
      | AML Read-Only Nordea Bank group | Cards          | Link selected card(s) to an existing case            |
      | AML Read-Only Nordea Bank group | Cards          | Create a new alert on selected card(s)               |
      | AML Read-Only Nordea Bank group | Cards          | Link a card to the Alert                             |
      | AML Read-Only Nordea Bank group | Transactions   | Create a new case on selected Transaction(s)         |
      | AML Read-Only Nordea Bank group | Transactions   | Link selected Transaction(s) to the current case     |
      | AML Read-Only Nordea Bank group | Transactions   | Link selected Transaction(s) to an existing case     |
      | AML Read-Only Nordea Bank group | Transactions   | Create a new alert on selected Transaction(s)        |
      | AML Read-Only Nordea Bank group | Transactions   | Link another transaction to the Alert                |
      | AML Read-Only Nordea Bank group | Events         | Create a new case on selected Event(s)               |
      | AML Read-Only Nordea Bank group | Events         | Link selected Event(s) to the current case           |
      | AML Read-Only Nordea Bank group | Events         | Link selected Event(s) to an existing case           |
      | AML Read-Only Nordea Bank group | Events         | Create a new alert on selected Event(s)              |

#  @129-4
#    @ignore
#    @Functional
#    @Negative
#    @AML
#    @BasePlat
#    @Permissions
#    @Visibility
#    @ActionUnavailable
#  Scenario Outline: 129-4 Verify that the "<User>" user cannot click on the "<Action>" action button under the "<Tab>" tab on the AML Alert Entities screen
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Generic"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field    | value      |
#      | Alert ID | <Alert ID> |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I click button with label: "Entities"
#    And I click on tab with label: "<Tab>"
#    Then I assert that the "<Action>" action button is inactive on the AML Alert Entities screen
#    And I am on Main Menu
#    And I log out
#
#    @P3
#    @EBE000320-3737
#    Examples:
#      | User                            | Alert ID    | Tab          | Action                          |
#      | AML Read-Only Nordea Bank group | A2104026930 | Accounts     | Unlink                          |
##      | AML Read-Only Nordea Bank group | A2104026930 | Transactions | Unlink                          |
##      | AML Read-Only Nordea Bank group | A2104026930 | Events       | Link another event to the Alert |
#
#  @129-5
#    @ignore
#    @Functional
#    @Negative
#    @AML
#    @BasePlat
#    @Permissions
#    @Visibility
#    @AddNoteAction
#    @ActionUnavailable
#  Scenario Outline: 129-5 Verify that the "<User>" user cannot perform the "Add Note" action under the "Related Alerts" tab on the AML Alert Entities screen
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Generic"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field    | value      |
#      | Alert ID | <Alert ID> |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I click button with label: "Entities"
#    And I click on tab with label: "Related Alerts"
#    And I select the first alert under the Related Alerts tab on the AML Alert Entities screen
#    And I click on the "Add Note" action button on the AML Alert Entities screen
#    Then I assert that I cannot see the "Save" action button on the AML Alert Entities screen
#    And I click on the "Cancel" action button on the AML Alert Entities screen
#    And I am on Main Menu
#    And I log out
#
#    @P3
#    @EBE000320-3737
#    Examples:
#      | User                            | Alert ID    |
#      | AML Read-Only Nordea Bank group | A2104026930 |

#  @129-6
#    @ignore
#    @Functional
#    @Positive
#    @AML
#    @BasePlat
#    @Permissions
#  Scenario Outline: 129-6 Verify that the "<User>" user can access the <Entity> Details screen from the AML Alert Entities screen
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Generic"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field    | value      |
#      | Alert ID | <Alert ID> |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I click button with label: "Entities"
#    And I click on tab with label: "<Tab>"
#    And I click on the first "<Value>" value in the results table on the AML Alert Entities screen
#    Then I assert that screen ID of the page contains: "<Screen ID>"
#    And I am on Main Menu
#    And I log out
#
#    @P3
#    @EBE000320-3737
#    Examples:
#      | User                            | Alert ID    | Tab            | Value            | Entity      | Screen ID                       |
#      | AML Read-Only Nordea Bank group | A2104026930 | Related Alerts | Alert Identifier | Alert       | AML__iAlertDetails_Manual_v32   |
#      | AML Read-Only Nordea Bank group | A2104026930 | Related Cases  | Case Name        | Case        | AML__iCaseDetails_v32           |
#      | AML Read-Only Nordea Bank group | A2104026930 | Accounts       | Account ID       | Account     | EIM_Case_SubjectAccountDetails  |
#      | AML Read-Only Nordea Bank group | A2104026930 | Transactions   | Transaction ID   | Transaction | EIM__iTransactionSummaryDetails |