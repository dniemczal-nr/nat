#mvn clean verify -Dcucumber.filter.tags="@08_CloseAccept" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cdd
@CddCustomers
@08_CloseAccept
@RecommendToAccept
@TESTAUTOAI_577
@OOTB_CDD

Feature: CDD - 008 - Customer - Close Accept

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD - 008 - User can Close Accept the CDD Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the Watch List Manager screen on All Alerts Page
    Then I filter the result by "Recommend to Accept" status on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2020 |
      | Active/Inactive      | Active     |
      | Type/Sub-Type        | CDD - ODD  |
    And I select the first not locked alert on All Alerts Page
    When I select key action "Close Accept" on CDD Alert Details Page
    Then I add and save comment on the Reason and Comment page staying on the current Alert
    Then I assert that Workflow completion success message is visible on Alert Details Page
    When I select Audit button on the CDD Alert Details screen
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action       | Status Before       | Status After      | Reason            |
      | Close Accept | Recommend to Accept | Closed - Accepted | Client identified |

    Examples:
      | user  |
      | admin |

  @08_CloseReject-02
    @08-02

  Scenario Outline: CDD - 008-02 - User can Close Accept the CDD Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the Watch List Manager screen on All Alerts Page
    Then I filter the result by "Recommend to Reject" status on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2020 |
      | Active/Inactive      | Active     |
      | Type/Sub-Type        | CDD - ODD  |
    And I select the first not locked alert on All Alerts Page
    When I select key action "Close Accept" on CDD Alert Details Page
    Then I add and save comment on the Reason and Comment page staying on the current Alert
    Then I assert that Workflow completion success message is visible on Alert Details Page
    When I select Audit button on the CDD Alert Details screen
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action       | Status Before       | Status After      | Reason            |
      | Close Accept | Recommend to Accept | Closed - Accepted | Client identified |

    Examples:
      | user  |
      | admin |