#mvn clean verify -Dtags="@79" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=AWSDEV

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
    When I log into application by login: "pioz" and password: "password"
#    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    Then I assert that the following values are present in the Status dropdown on CPL Requests screen:
      | New          |
      | Rejected     |
      | Added to CPL |
    Then I assert that following columns are visible in the results table on CPL Requests screen:
      | ID           |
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
  @Positive
  @Permissions
  @EBE000320-2288
  Scenario Outline: 79-2 Verify that logged user with <User role> role can perform "Reject" action on requests in <Status before> status
    When I log into NetReveal as "<User role>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "<Status before>" status on CPL Requests screen
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    And I perform "<Action>" key action on Cancelled Payment List Entry screen
    And I select "<Reason>" from Reason dropdown on EIM Action Comment screen
    And I add "comment" comment and click save button on EIM Action Comment screen
    Then I assert that I do not see any error or warning message
    When I filter requests by already stored ID on CPL Requests screen
    Then I assert that request in the "1" row has "<Status after>" in "<Status>" column on CPL Requests screen
    And I am on Main Menu
    And I log out

    Examples:
      | User role | Status before | Action | Reason | Status after |
      | amin      | New           | Reject | reason | Rejected     |
#      | CPL Administrator | New           | Reject | reason | Rejected     |

#  "Reject" screen - verify a possibility of selecting an action reason and adding a comment. [can be covered by test no. 4 in WORKFLOWS]

#  Perform the "Reject" action on a request in the "New" status on the "CPL Requests" screen.
#  User role	Action	Request status before	Request status after
#  CPL Administrator	Reject	New	Rejected

  @79-3
  @P2
  @Negative
  @Permissions
  @EBE000320-2288
  Scenario: 79-3 Verify that logged user with <User role> role cannot perform <Action> actions are not available for requests in status <Status>
    When I log into application by login: "pioz" and password: "password"
#    When I log into NetReveal as "<User role>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
#    And I search for requests with "<Status>" status on CPL Requests screen
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    Then I assert that "Cance" button is not present in "Requestor's Comment" section
    And I am on Main Menu
    And I log out

#    Examples:
#      | User role         | Status       | Action |
#      | CPL Administrator | Added to CPL | Add    |
#      | CPL Administrator | Rejected     | Add    |
#      | CPL Administrator | Added to CPL | Reject |
#      | CPL Administrator | Rejected     | Reject |
#
#      | CPL Requestor     | Added to CPL | Add    |
#      | CPL Requestor     | Rejected     | Add    |
#      | CPL Requestor     | New          | Add    |
#      | CPL Requestor     | Added to CPL | Reject |
#      | CPL Requestor     | Rejected     | Reject |
#      | CPL Requestor     | New          | Reject |

#  5. Cannot perform the "Add to CPL" and "Reject" actions on requests in statuses other than "New" on the "CPL Requests" screen.
#
#  User role	Action	Request status before
##  CPL Administrator	Add to CPL	Added to CPL
##  CPL Administrator	Add to CPL	Rejected
##  CPL Administrator	Reject	Added to CPL
##  CPL Administrator	Reject	Rejected

#  6. The "Add to CPL" and "Reject" actions are not available for the CPL Requestor on the "CPL Requests" screen.
#
#  User role	Action NOT available
#  CPL Requestor	Add to CPL
#  CPL Requestor	Reject