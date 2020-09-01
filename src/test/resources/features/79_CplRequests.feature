#mvn clean verify -Dtags="@79" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@79
@NetReveal
@CplRequestsScreen

Feature: 79 CPL Requests

  Background:
    Given I open NetReveal Environment

  @ignore
  @79-1
  @P2
  @Positive
  @Permissions
  @EBE000320-2288
  Scenario: 79-1 CPL Requests screen (Watchlist Manager -> CPL Requests):
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    Then I assert that the following values are present in the Status dropdown on CPL Requests screen:
      | New          |
      | Rejected     |
      | Added to CPL |
    Then I assert that following columns are visible in the results table on CPL Requests screen:
      | Request ID   |
      | Comment      |
      | Status       |
      | Last Updated |
    When I open request in the "1" row on by clicking on its ID on CPL Requests screen
    Then I assert that the title of the page contains: "Cancelled Payment List Entry"
    And I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

    #  Verify a possibility of searching requests by a given status using the "Status" drop-down (values: New, Rejected, Added to CPL).
#    Verify that the results table contains the following columns: ID, Comment, Status, Last Updated.
#    Verify a possibility of filtering search results by a given status using the filtering text-box.
#    Verify that a request's ID is a hyperlink to a message content. [exact destination needs to be clarified]

  @79-2
  @P2
  @Negative
  @Permissions
  @EBE000320-2288
  Scenario Outline: 79-2 Verify that logged user with <User role> role cannot perform <Action> actions are not available for requests in status <Status>
    When I log into NetReveal as "<User role>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "<Status>" status on CPL Requests screen
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    Then I assert that "<Action>" button is not present in "Cancelled Payment List Entry Info" section
    And I am on Main Menu
    And I log out

    Examples:
      | User role     | Status       | Action |
      | CPL Requestor | Added to CPL | Add    |
      | CPL Requestor | Rejected     | Add    |
      | CPL Requestor | New          | Add    |
      | CPL Requestor | Added to CPL | Reject |
      | CPL Requestor | Rejected     | Reject |
      | CPL Requestor | New          | Reject |

  @79-3
  @P2
  @Negative
  @Permissions
  @EBE000320-2288
  Scenario Outline: 79-3 Verify that logged user with 'CPL Administrator' role cannot perform 'Add' action are not available for requests in status <Status>
    When I log into NetReveal as "CPL Administrator"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "<Status>" status on CPL Requests screen
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    And I perform "Add" key action on Cancelled Payment List Entry screen
    Then I assert that I see an error or warning message
    And I am on Main Menu
    And I log out

    Examples:
      | Status       |
      | Added to CPL |
      | Rejected     |

  @79-4
  @P2
  @Negative
  @Permissions
  @EBE000320-2288
  Scenario Outline: 79-4 Verify that logged user with 'CPL Administrator' role cannot perform 'Reject' action are not available for requests in status <Status>
    When I log into NetReveal as "CPL Administrator"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "<Status>" status on CPL Requests screen
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    And I perform "Reject" key action on Cancelled Payment List Entry screen
    And I select "Reject" from Reason dropdown on EIM Action Comment screen
    And I add "<Administrator's comment>" and click Save on EIM Action Comment screen
    Then I assert that I see an error or warning message
    And I am on Main Menu
    And I log out

    Examples:
      | Status       | Administrator's comment  |
      | Added to CPL | Administrator's comment1 |
      | Rejected     | Administrator's comment2 |

  @79-5
  @P2
  @Positive
  @Permissions
  @EBE000320-2288
  Scenario Outline: 79-5 Verify that logged user with 'CPL Administrator' role can perform 'Reject' action on requests in <Status before> status
    When I log into NetReveal as "CPL Administrator"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "<Status before>" status on CPL Requests screen
    And I note ID of the request in the "1" row on CPL Requests screen
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    And I perform "Reject" key action on Cancelled Payment List Entry screen
    And I select "Reject" from Reason dropdown on EIM Action Comment screen
    And I add "<Administrator's comment>" and click Save on EIM Action Comment screen
    Then I assert that I do not see any error or warning message
    And I search for requests with "<Status after>" status on CPL Requests screen
    When I filter requests by already stored ID on CPL Requests screen
    And I assert that request in the "1" row has "<Status after>" in "Status" column on CPL Requests screen
    And I am on Main Menu
    And I log out
    When I log into NetReveal as "<User role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications"
    Then I assert that I can see notification with following data on Notifications screen:
      | First Line Of Notification Text | From             |
      | <Administrator's comment>       | <User role name> |
    And I am on Main Menu
    And I log out

    Examples:
      | User role                                | User role name                | Status before | Administrator's comment | Status after |
      | L3 Sanction Investigator + CPL Requestor | qa_cpl_administrator lastname | New           | Administrator's comment | Rejected     |

#  NOTIFICATIONS:
#
#  1. Verify that when a request is rejected, a notification is sent to the requestor containing a comment added by the
#  CPL Administrator during performing the "Reject" action. (FF planning) - FF not designed yet

  #  "Reject" screen - verify a possibility of selecting an action reason and adding a comment. [can be covered by test no. 4 in WORKFLOWS]

#  Perform the "Reject" action on a request in the "New" status on the "CPL Requests" screen.
#  User role	Action	Request status before	Request status after
#  CPL Administrator	Reject	New	Rejected

  @79-6
  @P2
  @Positive
  @Permissions
  @EBE000320-2288
  Scenario: 79-6 Verify that logged user with 'CPL Administrator' role can perform 'Reject' action on requests in 'New' status
    When I log into NetReveal as "CPL Administrator"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "New" status on CPL Requests screen
    And I note ID of the request in the "1" row on CPL Requests screen
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    And I perform "Add" key action on Cancelled Payment List Entry screen
    Then I assert that I do not see any error or warning message
    When I search for requests with "Added to CPL" status on CPL Requests screen
    And I filter requests by already stored ID on CPL Requests screen
    Then I assert that I see at least one request in Selected Requests table on CPL Requests screen
    And I am on Main Menu
    And I log out