#mvn clean verify -Dtags="@CheckAlertStatusChangeAfterLinkToCurrentCaseMassActionFoUserWithPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts
@P3

Feature: Change Case Status Per User

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_22
    @CheckAlertStatusChangeAfterLinkToCurrentCaseMassActionFoUserWithPermission
  Scenario Outline: Checking if Alert linked entities status change after Link to New Case Mass Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first available case on All Cases Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all AML Suspicious Activity alerts in status "To be Escalated to Case" on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I am getting Alert ID from main content
    And I am linking a Card to Alert on Alert Details Page
    And I am getting Card ID from related Card
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all AML Suspicious Activity alerts in status "To be Escalated to Case" on All Alerts Page
    And I select alert and choose icon link Alert to current Case (Mass Action)
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that entities that are linked to the selected alert are also linked to the case
    And I am going back to current Alert
    Then I assert that Alert status is "Linked"

    Examples:
      | user        |
      | admin       |
      | aml_analyst |
      | aml_officer |


  @AML_ALERT_WORKFLOW_ACTION_22
    @CheckAlertStatusChangeAfterLinkToCurrentCaseMassActionFoUserWithoutPermission
  Scenario Outline: Checking if Alert linked entities status change after Link to New Case Mass Action for user without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all AML Suspicious Activity alerts in status "To be Escalated to Case" on All Alerts Page
    Then I assert that I am not able to select icon type: "Link to Current Case" for Mass Action Alerts on All Alerts Page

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
