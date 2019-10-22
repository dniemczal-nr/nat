#mvn clean verify -Dtags="@CheckStatusChangeAfterLinkToNewCaseActionFoUserWithoutPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3

Feature: Change Case Status Per User

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_14
    @CheckStatusChangeAfterLinkToNewCaseActionFoUserWithPermission
  Scenario Outline: Checking if Alert linked entities status change after Link to New Case Action for user with permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I am searching for all AML Suspicious Activity alerts in status "Assigned" on My Alerts Page
    And I select the first available alert on My Alerts Page
    And I select key action type: "To be Escalated to Case"
    And I enter the comment on Action Comment Section for Action "To be Escalated to Case" and choosing checkbox "Stay on this alert" on Alert Details Page
    And I am linking a Card to Alert on Alert Details Page
    And I am getting Card ID from related Card
    And I select key action type: "Link to New Case"
    And I enter the comment on Action Comment Section for Action "Link to New Case" and choosing checkbox "Go to case details" on Alert Details Page
    And I create case with following data and save:
      | field         | value                      |
      | Name          | BEAST-TEST                 |
      | Description   | Created for Alerts reasons |
      | Type/Sub-Type | AML - Suspicious Activity  |
    Then I assert that entities that are linked to the selected alert are also linked to the case
    And I am going back to current Alert
    Then I asset that Alert status is "Linked"

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |


  @AML_ALERT_WORKFLOW_ACTION_14
    @CheckStatusChangeAfterLinkToNewCaseActionFoUserWithoutPermission
  Scenario Outline: Checking if Alert linked entities status change after Link to New Case Action for user without permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all AML Suspicious Activity alerts in status "To be Escalated to Case" on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I am on Alert Details Page
    Then I assert that I am not able to select key action type: "Link to New Case" for Alert

    Examples:
      | user                           |
      | aml_governance                 |
      | aml_governance2                |
      | group_delegate                 |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |
      | reviewer                       |
      | quality_assurance              |
      | quality_assurance_local        |
