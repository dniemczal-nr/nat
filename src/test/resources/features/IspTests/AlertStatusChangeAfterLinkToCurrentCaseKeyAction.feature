#mvn clean verify -Dtags="@CheckAlertStatusChangeAfterLinkToCurrentCaseKeyActionFoUserWithPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3

Feature: Change Case Status Per User

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_20
    @CheckAlertStatusChangeAfterLinkToCurrentCaseKeyActionFoUserWithPermission
  Scenario Outline: Checking if Alert linked entities status change after Link to Current Case Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first available case on All Cases Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all AML Suspicious Activity alerts in status "To be Escalated to Case" on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I am linking a Card to Alert on Alert Details Page
    And I am getting Card ID from related Card
    And I select key action type: "Link to Current Case"
    And I enter the comment on Action Comment Section and choosing checkbox "Go to case details" on Alert Details Page
    Then I assert that entities that are linked to the selected alert are also linked to the case
    And I am going back to current Alert
    Then I assert that Alert status is "Linked"

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |


  @AML_ALERT_WORKFLOW_ACTION_20
    @CheckAlertStatusChangeAfterLinkToCurrentCaseKeyActionFoUserWithoutPermission
  Scenario Outline: Checking if Alert linked entities status change after Link to Current Case Action for user without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all AML Suspicious Activity alerts in status "To be Escalated to Case" on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I am on Alert Details Page
    Then I assert that I am not able to select key action type: "Link to Current Case" for Alert

    Examples:
      | user                           |
      | aml_governance                 |
      | aml_governance2                |
      | group_delegate                 |
      | reviewer                       |
      | quality_assurance              |
      | quality_assurance_local        |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |
