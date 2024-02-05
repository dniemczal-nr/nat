#mvn clean verify -Dtags="@182" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.209 -Dapplication.port=9090 -DisCurrentIterationDelta=true -DcurrentIterationNumber=54

@Css
@Securities
@CssSecurities
@CssWorkflow
@182
@EBE000320-8017
@CssSanity
@Batch

Feature: 181 - CSS - Securities Sanity action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: User can operate CSS Securities <user role> can perform permitted actions and statuses are displayed correctly

    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I switch to CSS Watchlist Manager view on All Alerts page
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2022      |
      | Alert Source           | Batch           |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
      | Data source            | ISIN/Securities      |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide "<Outcome>" outcome and outcome comment on Alert Details Screen
    And I perform the "<Key action>" key action on the CSS Alert Details Screen
    And I take "<Action Comment Section>" action on Action Comment Section and staying on the current alert
    Then I assert that the alert status is "<Status After>" on the CSS Alert Details screen
    When I open the "Audit Log" tab on the Alert Details screen
    Then I assert that Audit log contains following action, before and after statuses on Alert Details Page:
      | Action       | From Status     | To Status      |
      | <Key action> | <Status Before> | <Status After> |
    And I am on Main Menu
    And I log out

    @Css
    @Securities
    @CssSecurities
    @CssWorkflow
    @182
    @EBE000320-8017
    @CssSanity
    @Batch
    Examples:
      | User Role                  | Status Before           | Key action          | Outcome                        | Status After            | Action Comment Section |
#     Close - Permissible Outcome
      | L3 Securities Investigator | L3 Pending              | Close               | Permissible                    | L3 Closed               | Comment save and stay  |
      | L3 Securities Investigator | L3 Awaiting Information | Close               | Permissible                    | L3 Closed               | Comment save and stay  |
      | L3 Securities Investigator | L3 Information Received | Close               | Permissible                    | L3 Closed               | Comment save and stay  |
      | L3 Securities Investigator | L3 Advice Received      | Close               | Permissible                    | L3 Closed               | Comment save and stay  |
      | L3 Securities Investigator | L3 Review Requested     | Close               | Permissible                    | L3 Closed               | Comment save and stay  |
#     Close Unblock Outcome
      | L3 Securities Investigator | L3 Pending              | Close               | Unblock                        | L3 Closed               | Comment save and stay  |
      | L3 Securities Investigator | L3 Awaiting Information | Close               | Unblock                        | L3 Closed               | Comment save and stay  |
      | L3 Securities Investigator | L3 Information Received | Close               | Unblock                        | L3 Closed               | Comment save and stay  |
      | L3 Securities Investigator | L3 Advice Received      | Close               | Unblock                        | L3 Closed               | Comment save and stay  |
      | L3 Securities Investigator | L3 Review Requested     | Close               | Unblock                        | L3 Closed               | Comment save and stay  |
#     Request Review
      | L3 Securities Investigator | L3 Pending              | Request Review      | Request Review                 | L3 Review Requested     | Comment save and stay  |
      | L3 Securities Investigator | L3 Awaiting Information | Request Review      | Request Review                 | L3 Review Requested     | Comment save and stay  |
      | L3 Securities Investigator | L3 Information Received | Request Review      | Request Review                 | L3 Review Requested     | Comment save and stay  |
      | L3 Securities Investigator | L3 Advice Received      | Request Review      | Request Review                 | L3 Review Requested     | Comment save and stay  |
#     Request Information
      | L3 Securities Investigator | L3 Pending              | Request Information | Request Information            | L3 Awaiting Information | Comment save and stay  |
      | L3 Securities Investigator | L3 Information Received | Request Information | Request Information            | L3 Awaiting Information | Comment save and stay  |
      | L3 Securities Investigator | L3 Advice Received      | Request Information | Request Information            | L3 Awaiting Information | Comment save and stay  |
      | L3 Securities Investigator | L3 Review Requested     | Request Information | Request Information            | L3 Awaiting Information | Comment save and stay  |
#     Information Received
      | L3 Securities Investigator | L3 Awaiting Information | Request Information | Request Information            | L3 Information Received | Comment save and stay  |
#     Request Advice
      | L3 Securities Investigator | L3 Pending              | Request Advice      | Request Advice                 | L3 Awaiting Advice      | Comment save and stay  |
      | L3 Securities Investigator | L3 Awaiting Information | Request Advice      | Request Advice                 | L3 Awaiting Advice      | Comment save and stay  |
      | L3 Securities Investigator | L3 Information Received | Request Advice      | Request Advice                 | L3 Awaiting Advice      | Comment save and stay  |
      | L3 Securities Investigator | L3 Advice Received      | Request Advice      | Request Advice                 | L3 Awaiting Advice      | Comment save and stay  |
      | L3 Securities Investigator | L3 Review Requested     | Request Advice      | Request Advice                 | L3 Awaiting Advice      | Comment save and stay  |
#     Advice Received
      | L3 Securities Investigator | L3 Awaiting Advice      | Advice Received     | Advice Received                | L3 Advice Received      | Comment save and stay  |
#     Blocked Performed - ISIN Blocked
      | L3 Securities Investigator | L3 Pending              | Block               | ISIN Blocked                   | L3 ISIN Blocked         | Comment save and stay  |
      | L3 Securities Investigator | L3 Awaiting Information | Block               | ISIN Blocked                   | L3 ISIN Blocked         | Comment save and stay  |
      | L3 Securities Investigator | L3 Information Received | Block               | ISIN Blocked                   | L3 ISIN Blocked         | Comment save and stay  |
      | L3 Securities Investigator | L3 Advice Received      | Block               | ISIN Blocked                   | L3 ISIN Blocked         | Comment save and stay  |
      | L3 Securities Investigator | L3 Review Requested     | Block               | ISIN Blocked                   | L3 ISIN Blocked         | Comment save and stay  |
#     Blocked Performed - ISIN Blocked - General License
      | L3 Securities Investigator | L3 Pending              | Block               | ISIN Blocked - General License | L3 ISIN Blocked         | Comment save and stay  |
      | L3 Securities Investigator | L3 Awaiting Information | Block               | ISIN Blocked - General License | L3 ISIN Blocked         | Comment save and stay  |
      | L3 Securities Investigator | L3 Information Received | Block               | ISIN Blocked - General License | L3 ISIN Blocked         | Comment save and stay  |
      | L3 Securities Investigator | L3 Advice Received      | Block               | ISIN Blocked - General License | L3 ISIN Blocked         | Comment save and stay  |
      | L3 Securities Investigator | L3 Review Requested     | Block               | ISIN Blocked - General License | L3 ISIN Blocked         | Comment save and stay  |
#     Blocked Performed - ISIN Blocked - Exception
      | L3 Securities Investigator | L3 Pending              | Block               | ISIN Blocked - Exception       | L3 ISIN Blocked         | Comment save and stay  |
      | L3 Securities Investigator | L3 Awaiting Information | Block               | ISIN Blocked - Exception       | L3 ISIN Blocked         | Comment save and stay  |
      | L3 Securities Investigator | L3 Information Received | Block               | ISIN Blocked - Exception       | L3 ISIN Blocked         | Comment save and stay  |
      | L3 Securities Investigator | L3 Advice Received      | Block               | ISIN Blocked - Exception       | L3 ISIN Blocked         | Comment save and stay  |
      | L3 Securities Investigator | L3 Review Requested     | Block               | ISIN Blocked - Exception       | L3 ISIN Blocked         | Comment save and stay  |
#     Assign
      | L3 Securities Investigator | L3 Pending              | Assign              | Assign                         | L3 Pending              | Comment save and stay  |
#     Confirm review
      | L3 Securities Investigator | L3 Review Requested     | Confirm review      | Confirm review                 | L3 Review Requested     | Comment save and stay  |
#     L3 Securities Supervisor - Assign
      | L3 Securities Supervisor   | L3 Pending              | Assign              | Assign                         | L3 Pending              | Comment save and stay  |
#     L3 Securities Trainee
#     Request Review
      | L3 Securities Trainee      | L3 Pending              | Request Review      | Request Review                 | L3 Review Requested     | Comment save and stay  |
      | L3 Securities Trainee      | L3 Awaiting Information | Request Review      | Request Review                 | L3 Review Requested     | Comment save and stay  |
      | L3 Securities Trainee      | L3 Information Received | Request Review      | Request Review                 | L3 Review Requested     | Comment save and stay  |
      | L3 Securities Trainee      | L3 Advice Received      | Request Review      | Request Review                 | L3 Review Requested     | Comment save and stay  |
#     Request Information
      | L3 Securities Trainee      | L3 Pending              | Request Information | Request Information            | L3 Awaiting Information | Comment save and stay  |
      | L3 Securities Trainee      | L3 Information Received | Request Information | Request Information            | L3 Awaiting Information | Comment save and stay  |
      | L3 Securities Trainee      | L3 Advice Received      | Request Information | Request Information            | L3 Awaiting Information | Comment save and stay  |
#     Information Received
      | L3 Securities Trainee      | L3 Awaiting Information | Request Information | Request Information            | L3 Information Received | Comment save and stay  |
#     Request Advice
      | L3 Securities Trainee      | L3 Pending              | Request Advice      | Request Advice                 | L3 Awaiting Advice      | Comment save and stay  |
      | L3 Securities Trainee      | L3 Awaiting Information | Request Advice      | Request Advice                 | L3 Awaiting Advice      | Comment save and stay  |
      | L3 Securities Trainee      | L3 Information Received | Request Advice      | Request Advice                 | L3 Awaiting Advice      | Comment save and stay  |
      | L3 Securities Trainee      | L3 Advice Received      | Request Advice      | Request Advice                 | L3 Awaiting Advice      | Comment save and stay  |
      | L3 Securities Trainee      | L3 Review Requested     | Request Advice      | Request Advice                 | L3 Awaiting Advice      | Comment save and stay  |
#     Advice Received
      | L3 Securities Trainee      | L3 Awaiting Advice      | Advice Received     | Advice Received                | L3 Advice Received      | Comment save and stay  |
#     Assign
      | L3 Securities Trainee      | L3 Pending              | Assign              | Assign                         | L3 Pending              | Comment save and stay  |


#
##  L3 Securities Investigator
## DK - FI - NO - SE - XS
#  Close
#  Request Review
#  Request Information
#  Info Received
#  Request Advice
#  Advice Received
#  Block Performed
#  Assign
#
##  L3 Securities Supervisor
##  DK - FI - NO - SE - XS
#  Assign
#
##  L3 securities Trainee
##  DK - FI - NO - SE - XS
#  Request Review
#  Request Information
#  Info Received
#  Request Advice
#  Advice Received
#  Assign


##  Confirm review - L3 Review Requested - L3 Review Requested
#  Request Review:
#  L3 Pending - L3 Review Requested
#  L3 Awaiting Information - L3 Review Requested
#  L3 Information Received - L3 Review Requested
#  L3 Advice Received - L3 Review Requested

#  Request Information:
#  Outcome: Request Information
#  L3 Pending - L3 Awaiting Information
#  L3 Information Received - L3 Awaiting Information
#  L3 Advice Received - L3 Awaiting Information
#  L3 Review Requested - L3 Awaiting Information

#  Info Received:
#  L3 Awaiting Information - L3 Information Received

#  Request Advice:
#  Outcome: Request Advice
#
#  L3 Pending - L3 Awaiting Advice
#  L3 Awaiting Information - L3 Awaiting Advice
#  L3 Information Received - L3 Awaiting Advice
#  L3 Advice Received - L3 Awaiting Advice
#  L3 Review Requested - L3 Awaiting Advice

#  Advice Received:
#  L3 Awaiting Advice - L3 Advice Received
#
#  Close:
#  Outcome: Permissible, Unblock
#
#  L3 Pending - L3 Closed
#  L3 Awaiting Information - L3 Closed
#  L3 Information Received - L3 Closed
#  L3 Advice Received - L3 Closed
#  L3 Review Requested - L3 Closed
#
#  Block Performed:
#  Outcome: ISIN Blocked, ISIN Blocked - General License, ISIN Blocked - Exception
#
#  L3 Pending - L3 ISIN Blocked
#  L3 Awaiting Information - L3 ISIN Blocked
#  L3 Information Received - L3 ISIN Blocked
#  L3 Advice Received - L3 ISIN Blocked
#  L3 Review Requested - L3 ISIN Blocked