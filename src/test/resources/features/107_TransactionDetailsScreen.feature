#mvn clean verify -Dtags="@107" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@107
@TransactionDetailsScreen
@NetReveal
@Transactions

Feature: 107 Transaction Details Screen

  Background:
    Given I open NetReveal Environment

  @107-1
    @ignore
    @P3
    @Functional
    @Positive
    @Screens
    @Permissions
  Scenario Outline: 107-1 Verify that <User> can access the Transaction Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I provide and submit a search criteria on the Transactions screen:
      | field          | value |
      | Transaction ID | %1%   |
    And I click on the first "Transaction ID" value in the transactions table on the Transactions screen
    Then I assert that the footer of the page contains: "EIM__iTransactionSummaryDetails"
    And I am on Main Menu
    And I log out

    @EBE000320-3407
    Examples:
      | User               |
      | AML Read-Only role |

    @EBE000320-3795
    Examples:
      | User                  |
      | AML Investigator role |
      | AML Supervisor role   |

    @EBE000320-3796
    Examples:
      | User           |
      | Group CRO role |

  @107-2
    @ignore
    @P3
    @Functional
    @Positive
    @Screens
    @Permissions
  Scenario Outline: 107-2 Verify that <User> can access the "<Tab>" tab on the Transaction Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I provide and submit a search criteria on the Transactions screen:
      | field          | value |
      | Transaction ID | %1%   |
    And I click on the first "Transaction ID" value in the transactions table on the Transactions screen
    And I open the "<Tab>" tab on the Transaction Details screen
    Then I assert that the footer of the page contains: "<Footer>"
    And I am on Main Menu
    And I log out

    @EBE000320-3407
    Examples:
      | User               | Tab    | Footer                 |
      | AML Read-Only role | Alerts | EIM_Transaction_Alerts |
      | AML Read-Only role | Cases  | EIM_Transaction_Cases  |

    @EBE000320-3795
    Examples:
      | User                  | Tab    | Footer                 |
      | AML Investigator role | Alerts | EIM_Transaction_Alerts |
      | AML Investigator role | Cases  | EIM_Transaction_Cases  |
      | AML Supervisor role   | Alerts | EIM_Transaction_Alerts |
      | AML Supervisor role   | Cases  | EIM_Transaction_Cases  |

    @EBE000320-3796
    Examples:
      | User           | Tab    | Footer                 |
      | Group CRO role | Alerts | EIM_Transaction_Alerts |
      | Group CRO role | Cases  | EIM_Transaction_Cases  |

  @107-3
    @ignore
    @P3
    @Functional
    @Negative
    @Screens
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 107-3 Verify that for <User> the "<Action>" action is unavailable under the "<Tab>" tab on the Transaction Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I provide and submit a search criteria on the Transactions screen:
      | field          | value |
      | Transaction ID | %1%   |
    And I click on the first "Transaction ID" value in the transactions table on the Transactions screen
    And I open the "<Tab>" tab on the Transaction Details screen
    Then I assert that the "<Action>" action is unavailable on the Transaction Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-3407
    Examples:
      | User               | Tab    | Action                                               |
      | AML Read-Only role | Alerts | Attach new Note to selected alert(s)                 |
      | AML Read-Only role | Alerts | Send notification                                    |
      | AML Read-Only role | Alerts | Send Email                                           |
      | AML Read-Only role | Alerts | Create new task and associate with selected alert(s) |
      | AML Read-Only role | Alerts | Link alert(s) to a new case                          |
      | AML Read-Only role | Alerts | Link selected Alert(s) to current Case               |
      | AML Read-Only role | Alerts | Link alert(s) to an existing case                    |
      | AML Read-Only role | Alerts | Assign                                               |
      | AML Read-Only role | Alerts | Create an Alert on Transaction                       |
      | AML Read-Only role | Cases  | Add Note                                             |
      | AML Read-Only role | Cases  | Send notification                                    |
      | AML Read-Only role | Cases  | Send Email                                           |
      | AML Read-Only role | Cases  | Create new task                                      |
      | AML Read-Only role | Cases  | Link selected cases to current case                  |
      | AML Read-Only role | Cases  | Create New Minor Group on selected Cases             |
      | AML Read-Only role | Cases  | Link to existing Minor Group                         |
      | AML Read-Only role | Cases  | Assign                                               |
      | AML Read-Only role | Cases  | Create a new Case on this transaction                |