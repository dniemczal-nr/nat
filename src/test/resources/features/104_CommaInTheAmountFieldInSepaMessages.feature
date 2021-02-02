#mvn clean verify -Dtags="@104" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@104" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64

@EBE000320-3307
@ignore
@NetReveal
@P2
@104
@CPL
@EBE000320-3450

Feature: Comma in the amount field in SEPA messages should be automatically replaced by dots

  @104-1
    @positive
  Scenario Outline:  Add payment to CPL and verify that comma is replaced by dot plus Cancelled Payment List Entry Info contains value for amount field
    Given I have file "<Request message>" available in SVN
    And I open NetReveal Environment
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Add Payment to CPL"
    And I insert request message from SVN "<Request message>" file into message box on Add Payment to CPL screen
    And I click on "Submit" button on Add Payment to CPL screen
    Then I assert that I see an error or warning message
    When I insert "<Requestor's comment>" into comment box on Add Payment to CPL screen
    And I click on "Submit" button on Add Payment to CPL screen
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "New" status on CPL Requests screen
    And I filter results by "Comment" column with "<Requestor's comment>" value
    And I sort by column: "Last Updated" in "DESC" order
    Then I assert that I see at least one request in Selected Requests table on CPL Requests screen
    When I note ID of the request in the "1" row on CPL Requests screen
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    Then I assert that amount value in Original SWIFT Message section is equal to "<Amount>" on Cancelled Payment List Entry screen
    And I assert that original message is correctly mapped on Cancelled Payment List Entry screen
      | DATA_SOURCE_NAME: | SWIFT_MX       |
      | MESSAGE_ID:       | <Message ID>   |
      | AMOUNT:           | <Amount>       |
      | CURRENCY:         | EUR            |
      | ORDERING_NAME:    | Antonio Antoni |
    And I assert that 'AT_ID' value equals already stored ID on Cancelled Payment List Entry screen
    And I assert that 'VALID_TO_DATE' value equals today's date plus "90" days on Cancelled Payment List Entry screen
    And I assert that comment "<Requestor's comment>" from a requestor is present on Cancelled Payment List Entry screen
    And I assert that created alert with "<Message ID>" message ID is not visible in the database
    And I am on Main Menu
    And I log out

    Examples:
      | User                           | Requestor's comment               | Request message                            | Message ID                                 | Amount        |
      | qa_l3_sanction_investigator_no | CplRequestorCommentCommaReplace01 | EBE000320-3307#CommaReplaceByDotTest01.xml | EBE000320-3307#cplCommaReplaceByDotTestNo1 | 1,00          |
      | qa_l3_sanction_investigator_no | CplRequestorCommentCommaReplace02 | EBE000320-3307#CommaReplaceByDotTest02.xml | EBE000320-3307#cplCommaReplaceByDotTestNo2 | 2000.10       |
      | qa_l3_sanction_investigator_no | CplRequestorCommentCommaReplace03 | EBE000320-3307#CommaReplaceByDotTest03.xml | EBE000320-3307#cplCommaReplaceByDotTestNo3 | 100000.51     |
      | qa_l3_sanction_investigator_no | CplRequestorCommentCommaReplace04 | EBE000320-3307#CommaReplaceByDotTest04.xml | EBE000320-3307#cplCommaReplaceByDotTestNo4 | 9999999999.99 |
