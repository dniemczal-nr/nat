#mvn clean verify -Dtags="@CheckQAReviewAlertStatusChangeAfterToBeEscalatedToCaseKeyActionFoUserWithPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3

Feature: Change Case Status Per User

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_10
    @CheckQAReviewAlertStatusChangeAfterToBeEscalatedToCaseKeyActionFoUserWithPermission
  Scenario Outline: Checking if Alert linked entities status change after Link to New Case Mass Action for user with permissions
    #in progress
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
      | Alert Source  | SM                        |
    And I am searching for all alerts in status "QA Review" on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I select key action type: "To be Escalated to Case"
    And I enter the comment on Action Comment Section and choosing checkbox "Stay on this alert" on Alert Details Page
    Then I assert that Alert status is "To be Escalated to Case"

    Examples:
      | user                    |
      | admin                   |
      | quality_assurance       |
      | quality_assurance_local |

