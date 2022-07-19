##mvn clean verify -Dtags="@79" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@79
#
#Feature: 79 CPL Requests
#
#  Background:
#    Given I open NetReveal Environment
#
#  @79-1
#  @Positive
#  @Permissions
#  @EBE000320-2288
#  Scenario: 79-1 CPL Requests screen (Watchlist Manager -> CPL Requests):
#    When I log into NetReveal as "admin"
#    And I am on Main Menu
#    And I open menu item: "Watchlist Manager->CPL Requests"
#    Then I assert that the following values are present in the Status dropdown on CPL Requests screen:
#      | New          |
#      | Rejected     |
#      | Added to CPL |
#    And I assert that following columns are visible in the results table on CPL Requests screen:
#      | Request ID   |
#      | Comment      |
#      | Status       |
#      | Last Updated |
#    When I open request in the "1" row on by clicking on its ID on CPL Requests screen
#    Then I assert that the title of the page contains: "Cancelled Payment List Entry"
#    And I assert that I do not see any error or warning message
#    And I am on Main Menu
#    And I log out
#
#  #Before executing scenario run tests with tags: @CreateCplRequest_EBE000320-2288, @AddRequestToCpl_EBE000320-2288, @RejectCplRequest_EBE000320-2288
#  @79-2
#  @Negative
#  @Permissions
#  Scenario Outline: 79-2 Verify that logged user with <User role> role cannot perform <Action> action for requests in status <Status>
#    When I log into NetReveal as "<User role>"
#    And I am on Main Menu
#    And I open menu item: "Watchlist Manager->CPL Requests"
#    And I search for requests with "<Status>" status on CPL Requests screen
#    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
#    Then I assert that "<Action>" button is not present in "Cancelled Payment List Entry Info" section
#    And I am on Main Menu
#    And I log out
#
#    @EBE000320-2288
#    Examples:
#      | User role                                | Status       | Action |
#      | L3 Sanction Investigator + CPL Requestor | Added to CPL | Add    |
#      | L3 Sanction Investigator + CPL Requestor | Rejected     | Add    |
#      | L3 Sanction Investigator + CPL Requestor | New          | Add    |
#      | L3 Sanction Investigator + CPL Requestor | Added to CPL | Reject |
#      | L3 Sanction Investigator + CPL Requestor | Rejected     | Reject |
#      | L3 Sanction Investigator + CPL Requestor | New          | Reject |
#
#  #Before executing scenario run tests with tags: @CreateCplRequest_EBE000320-2288, @AddRequestToCpl_EBE000320-2288, @RejectCplRequest_EBE000320-2288
#  @79-3
#  @Negative
#  @Permissions
#  @EBE000320-2288
#  Scenario Outline: 79-3 Verify that logged user with 'CPL Administrator' role cannot perform 'Add' action for requests in status <Status>
#    When I log into NetReveal as "CPL Administrator Role"
#    And I am on Main Menu
#    And I open menu item: "Watchlist Manager->CPL Requests"
#    And I search for requests with "<Status>" status on CPL Requests screen
#    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
#    And I perform "Add" key action on Cancelled Payment List Entry screen
#    Then I assert that I see an error or warning message
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | Status       |
#      | Added to CPL |
#      | Rejected     |
#
#  #Before executing scenario run tests with tags: @CreateCplRequest_EBE000320-2288, @AddRequestToCpl_EBE000320-2288, @RejectCplRequest_EBE000320-2288
#  @79-4
#  @Negative
#  @Permissions
#  @EBE000320-2288
#  Scenario Outline: 79-4 Verify that logged user with 'CPL Administrator' role cannot perform 'Reject' action for requests in status <Status>
#    When I log into NetReveal as "CPL Administrator Role"
#    And I am on Main Menu
#    And I open menu item: "Watchlist Manager->CPL Requests"
#    And I search for requests with "<Status>" status on CPL Requests screen
#    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
#    And I perform "Reject" key action on Cancelled Payment List Entry screen
#    And I select "Reject" from Reason dropdown on EIM Action Comment screen
#    And I add "<Administrator's comment>" and click Save on EIM Action Comment screen
#    Then I assert that I see an error or warning message
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | Status       | Administrator's comment  |
#      | Added to CPL | Administrator's comment1 |
#      | Rejected     | Administrator's comment2 |
#
#  #Before executing scenario run tests with tags: @CreateCplRequest_EBE000320-2288, @AddRequestToCpl_EBE000320-2288, @RejectCplRequest_EBE000320-2288
#  @79-5
#  @Positive
#  @Permissions
#  @EBE000320-2288
#  @EBE000320-2873Regression
#  Scenario Outline: 79-5 Verify that logged user with 'CPL Administrator' role can perform 'Reject' action on requests in <Status before> status
#    When I log into NetReveal as "CPL Administrator Role"
#    And I am on Main Menu
#    And I open menu item: "Watchlist Manager->CPL Requests"
#    And I search for requests with "<Status before>" status on CPL Requests screen
#    And I filter results by "Comment" column with "<Requestor's comment>" value
#    And I note ID of the request in the "1" row on CPL Requests screen
#    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
#    And I perform "Reject" key action on Cancelled Payment List Entry screen
#    And I select "Reject" from Reason dropdown on EIM Action Comment screen
#    And I add "<Administrator's comment>" and click Save on EIM Action Comment screen
#    Then I assert that I do not see any error or warning message
#    When I search for requests with "<Status after>" status on CPL Requests screen
#    When I filter requests by already stored ID on CPL Requests screen
#    And I assert that request in the "1" row has "<Status after>" in "Status" column on CPL Requests screen
#    When I am on Main Menu
#    Then I log out
#    When I log into NetReveal as "admin"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Notifications->Inbox"
#    Then I assert that I can see notification with following data on Notifications screen:
#      | First Line Of Notification Text | From             |
#      | <Administrator's comment>       | <User role name> |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | User role name                | Status before | Administrator's comment | Status after | Requestor's comment       |
#      | QA_cpl_administrator lastname | New           | Administrator's comment | Rejected     | CplRequestorsComment_79-5 |
#
#  #Before executing scenario run tests with tags: @CreateCplRequest_EBE000320-2288, @AddRequestToCpl_EBE000320-2288, @RejectCplRequest_EBE000320-2288
#  @79-6
#  @Positive
#  @Permissions
#  @EBE000320-2288
#  @EBE000320-2873Regression
#  @EBE000320-3016Regression
#  Scenario Outline: 79-6 Verify that logged user with 'CPL Administrator' role can perform 'Add' action on requests in 'New' status
#    When I log into NetReveal as "CPL Administrator Role"
#    And I am on Main Menu
#    And I open menu item: "Watchlist Manager->CPL Requests"
#    And I search for requests with "New" status on CPL Requests screen
#    And I filter results by "Comment" column with "<Requestor's comment>" value
#    And I note ID of the request in the "1" row on CPL Requests screen
#    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
#    And I clear value of "VALID_TO_DATE" field on Cancelled Payment List Entry screen
#    Then I assert that "VALID_TO_DATE" field is empty on Cancelled Payment List Entry screen
#    When I perform "Add" key action on Cancelled Payment List Entry screen
#    Then I assert that I see an error or warning message
#    And I assert that 'VALID_TO_DATE' value equals today's date plus "<days>" days on Cancelled Payment List Entry screen
#    When I perform "Add" key action on Cancelled Payment List Entry screen
#    Then I assert that I do not see any error or warning message
#    When I search for requests with "Added to CPL" status on CPL Requests screen
#    And I filter requests by already stored ID on CPL Requests screen
#    Then I assert that I see at least one request in Selected Requests table on CPL Requests screen
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | Requestor's comment       | days |
#      | CplRequestorsComment_79-6 | 90   |
#
#    @EBE000320-3955
#    Examples:
#      | Requestor's comment       | days |
#      | CplRequestorsComment_79-6 | 45   |