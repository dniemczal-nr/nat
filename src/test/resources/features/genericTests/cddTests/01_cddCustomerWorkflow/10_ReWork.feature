#mvn clean verify -Dcucumber.filter.tags=" @10_Rework" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cdd
@CddCustomers
@10_Rework
@RecommendToAccept
@TESTAUTOAI_577
@OOTB_CDD

Feature: CDD - 010 - Customer - Re-work

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD - 010 - Customer - User can rework the CDD Alert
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
    When I select key action "Rework" on CDD Alert Details Page
    And I add and save comment on the Reason and Comment page
    When I select Audit button on the CDD Alert Details screen
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action | Status Before       | Status After      | Reason                            |
      | Rework | Recommend to Accept | Closed - Rejected | Additional investigation required |

    Examples:
      | user  |
      | admin |

    @10-Rework-02
    @010-02
  Scenario Outline: CDD - 010-02 - Customer - User can rework the CDD Alert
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
    When I select key action "Rework" on CDD Alert Details Page
    And I add and save comment on the Reason and Comment page
    When I select Audit button on the CDD Alert Details screen
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action | Status Before       | Status After      | Reason                            |
      | Rework | Recommend to Accept | Closed - Rejected | Additional investigation required |

    Examples:
      | user  |
      | admin |