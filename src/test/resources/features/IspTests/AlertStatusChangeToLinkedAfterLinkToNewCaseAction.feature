#mvn clean verify -Dtags="@CheckStatusChangeAfterLinkToNewCaseActionFoUserWithPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspCases
@P3

Feature: Change Case Status Per User

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_14
    @CheckStatusChangeAfterLinkToNewCaseActionFoUserWithPermission
  Scenario Outline: Checking if case can update status after automatic cron action for users with permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I am searching for all alerts in status "<status>"on My Alerts Page
    And I select the first available alert
    And I select key action type: "To be Escalated to Case"
    And I enter the comment on Action Comment Section for Action "To be Escalated to Case" and choosing checkbox "<checkbox1>" on Alert Details Page
    And I am linking a Card to Alert on Alert Details Page
    And I am getting Card ID from related Card
    And I select key action type: "Link to New Case"
    And I enter the comment on Action Comment Section for Action "Link to New Case" and choosing checkbox "<checkbox2>" on Alert Details Page
    And I create case with following data and save:
      | field         | value                      |
      | Name          | BEAST-TEST                 |
      | Description   | Created for Alerts reasons |
      | Type/Sub-Type | AML - Suspicious Activity  |
    Then I assert that entities that are linked to the selected alert are also linked to the case
    And I am going back to current Alert
    Then I asset that Alert status is "Linked"
    When I am on Main Menu
    Then I am logging out

    Examples:
      | user  | status   | checkbox1          | checkbox2          |
      | admin | Assigned | Stay on this alert | Go to case details |
#      | aml_analyst | To be Escalated to Case |
#      | aml_officer | To be Escalated to Case |
