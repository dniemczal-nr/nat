#mvn clean verify -Dtags="@78" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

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
  @EBE000320-2288
    Scenario: CPL Requests screen (Watchlist Manager -> CPL Requests):

  Verify a possibility of searching requests by a given status using the "Status" drop-down (values: New, Rejected, Added to CPL).
  Verify that the results table contains the following columns: ID, Comment, Status, Last Updated.
  Verify a possibility of filtering search results by a given status using the filtering text-box.
  Verify that a request's ID is a hyperlink to a message content. [exact destination needs to be clarified]
  "Reject" screen - verify a possibility of selecting an action reason and adding a comment. [can be covered by test no. 4 in WORKFLOWS]
  "Add" screen - verify that the original message is present and that its values are correctly mapped into CPL list items.
  "Add" screen - verify that a comment from a requestor is present.

  3. Perform the "Add to CPL" action on a request in the "New" status on the "CPL Requests" screen.

  User role	Action	Request status before	Request status after
  CPL Administrator	Add to CPL	New	Added to CPL

  Perform the "Reject" action on a request in the "New" status on the "CPL Requests" screen.
  User role	Action	Request status before	Request status after
  CPL Administrator	Reject	New	Rejected

  5. Cannot perform the "Add to CPL" and "Reject" actions on requests in statuses other than "New" on the "CPL Requests" screen.

  User role	Action	Request status before
  CPL Administrator	Add to CPL	Added to CPL
  CPL Administrator	Add to CPL	Rejected
  CPL Administrator	Reject	Added to CPL
  CPL Administrator	Reject	Rejected

  6. The "Add to CPL" and "Reject" actions are not available for the CPL Requestor on the "CPL Requests" screen.

  User role	Action NOT available
  CPL Requestor	Add to CPL
  CPL Requestor	Reject
