#mvn clean verify -Dtags="@114" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@114" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64

@EBE000320-3493
@ignore
@NetReveal
@P3
@114
@EBE000320-3512

Feature: Check that L3 Sanction Investigators can perform Confirm Review key action for alert with CPL matches

  Background:
    Given I open NetReveal Environment

  @114-helper-1
    @AddRequestToCpl
  Scenario Outline: Create CPL request and add request to CPL
    Given I have file "<Request message>" available in SVN
    When I log into NetReveal as "qa_cpl_requestor_2"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Add Payment to CPL"
    Then I assert that screen ID of the page contains: "NORDWLM_AddPaymentToCPL"
    When I insert request message from SVN "<Request message>" file into message box on Add Payment to CPL screen
    And I insert "<Comment>" into comment box on Add Payment to CPL screen
    And I click on "Submit" button on Add Payment to CPL screen
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    Then I assert that screen ID of the page contains: "NORDWLM_CPL_Requests"
    When I search for requests with "New" status on CPL Requests screen
    And I filter results by "Comment" column with "<Comment>" value
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    And I perform "Add" key action on Cancelled Payment List Entry screen
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I open list "Cancelled Payments list" on Standard List Manager screen
    And I rebuild all indexes on Standard Lists Manager screen
    And I am on Main Menu
    And I log out

    Examples:
      | Request message                                        | Comment                              |
      | EBE000320-3493#L3ReviewRequested#AddPaymentToCpl#1.xml | EBE000320-3493#AddPaymentToCpl#1.xml |
      | EBE000320-3493#L3ReviewRequested#AddPaymentToCpl#2.xml | EBE000320-3493#AddPaymentToCpl#2.xml |

  @114-helper-2
  Scenario: Convert alerts to alerts in different statuses
    When I change alert statuses with at_txn_identifier value like "%EBE000320-3493%"

  @114-1
    @positive
    @CPL
  Scenario Outline: Check if user with role L3 Sanction Investigator is able to perform Confirm Review key action on alert in status L3 Review Requested having CPL matches
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Message ID             | <Message ID>           |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | L3 Review Requested    |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I maximize All Matches section on WLM SEPA Alert Details screen
    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "L3 Released" on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                           | Message ID                            |
      | qa_l3_sanction_investigator_no | EBE000320-3493#L3ReviewRequested#1_NO |
      | qa_l3_sanction_investigator_se | EBE000320-3493#L3ReviewRequested#2_SE |
      | qa_l3_sanction_investigator_no | EBE000320-3493#L3ReviewRequested#3_NO |

    @Regression
    Examples:
      | User                           | Message ID                            |
      | qa_l3_sanction_investigator_se | EBE000320-3493#L3ReviewRequested#4_SE |