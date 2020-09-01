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
    Given I have file "<Request message>" available in SVN
    When I log into NetReveal as "<User role>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Add Payment to CPL"
    And I insert request message from "<Request message>" file into message box on Add Payment to CPL screen
    When I click on "Submit" button on Add Payment to CPL screen
    Then I assert that I see an error or warning message
    When I insert "<Requestor's comment>" into comment box on Add Payment to CPL screen
    And I click on "Submit" button on Add Payment to CPL screen
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "<Status before>" status on CPL Requests screen
    And I filter results by "Comment" column with "<Requestor's comment>" value
    And I sort by column: "Last Updated" in "DESC" order
    Then I assert that I see at least one request in Selected Requests table on CPL Requests screen
    When I note ID of the request in the "1" row on CPL Requests screen
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    Then I assert that original message is correctly mapped into on Cancelled Payment List Entry screen
      | DATA_SOURCE_NAME:         | SWIFT_MX                         |
      | MESSAGE_ID:               | Not-accessible-for-investigators |
      | BENEFICIARY_BIC:          | RAFBEGPYXXX                      |
      | BENEFICIARY_BANK_COUNTRY: | EG                               |
      | VALID_TO_DATE:            | 01/03/2021                       |
    And I asser that "AT_ID" value equals already stored ID on Cancelled Payment List Entry screen
    And I assert that comment "<Requestor's comment>" from a requestor is present on Cancelled Payment List Entry screen
    And I assert that created alert with "Not-accessible-for-investigators" message ID is not visible in the database
    And I am on Main Menu
    And I log out

    Examples:
      | User role                                | Requestor's comment             | Request message             | Status before |
      | L3 Sanction Investigator + CPL Requestor | AutoTestCplRequestorComment     | cplReqestsTestMessage01.xml | New           |
      | CPL Administrator                        | AutoTestCplAdministratorComment | cplReqestsTestMessage01.xml | New           |

#  Verify that an 'external' alert generated through the "Add Payment to CPL" menu option is not available in the
#  ALERT_HEADER table, and therefore not accessible for investigators. - FF not designed yet