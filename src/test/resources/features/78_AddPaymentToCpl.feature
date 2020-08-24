#mvn clean verify -Dtags="@78" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@78
@NetReveal
@AddPaymentToCplScreen

Feature: 78 Add Payment to CPL

  Background:
    Given I open NetReveal Environment

  @ignore
  @78-1
  @P2
  @Positive
  @Permissions
  @EBE000320-2288
  Scenario Outline: 78-1 Adding to CPL Request screen (Watchlist Manager -> Add Payment to CPL):
    When I log into NetReveal as "<User role 1>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Add Payment to CPL"
    And I insert "<Request message>" to process into message box on Add Payment to CPL screen
    Then Input Data box contains correctly processed "<Request message>" on Add Payment to CPL screen
    When I click on "Submit" button on Add Payment to CPL screen
    Then I assert that I see an error or warning message
    When I insert "comment" into comment box on Add Payment to CPL screen
    And I click on "Submit" button on Add Payment to CPL screen
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "New" status on CPL Requests screen
    And I filter requests by "Comment" column with "<Request comment>" value on CPL Requests screen
    Then I assert that I see at least one request in Selected Requests table on CPL Requests screen
    And I am on Main Menu
    And I log out

    When I log into NetReveal as "<User role 2>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "<Status before>" status on CPL Requests screen
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    And I perform "<Action>" key action on Cancelled Payment List Entry screen
    Then I assert that original message is correctly mapped into CPL list items on Cancelled Payment List Entry screen
    And I assert that comment "<Request comment>" from a requestor is present on Cancelled Payment List Entry screen
    And I assert that I see an error or warning message
    And I assert that request in the "1" row has "<Status after>" in "Status" column on CPL Requests screen
    And I am on Main Menu
    And I log out
    #not developed yet

    Examples:
      | User role 1       | Request comment                 | Request message | User role 2       | Action | Status before | Status after |
      | CPL Requestor     | AutoTestCplRequestorComment     | message01       | CPL Administrator | Add    | New           | Added to CPL |
      | CPL Administrator | AutoTestCplAdministratorComment | message02       | CPL Administrator | Add    | New           | Added to CPL |

#  "Add" screen - verify that the original message is present and that its values are correctly mapped into CPL list items.
#  "Add" screen - verify that a comment from a requestor is present.