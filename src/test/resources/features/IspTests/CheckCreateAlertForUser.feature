#mvn clean verify -Dtags="@NetRevealIsp" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean verify -Dtags="@NetRevealIspAlerts" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean verify -Dtags="@CreateAlertForUserWithPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean verify -Dtags="@CreateAlertForUserWithoutPermission" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspAlerts

Feature: Create an Alert - Workflow QA.

  Background:
    Given I open NetReveal Environment

  @CreateAlertForUserWithPermission
  Scenario Outline: Check if specified user is allowed to create an alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I choose "<group>", fill "<description>" and "<score>"
    And I see successfully created Manual Alert with alert ID, status and description
    And I am on Main Menu
    Then I am logging out

    Examples:
      | user                           | group          | description          | score |
      | admin                          | 0108685_YAGNA1 | An alert description | 1     |
      | aml_analyst                    | 0108685_YAGNA1 | An alert description | 1     |
      | aml_officer                    | 0108685_YAGNA1 | An alert description | 1     |
      | relationship_manager           | 0108685_YAGNA1 | An alert description | 1     |
      | assistant_relationship_manager | 0108685_YAGNA1 | An alert description | 1     |
      | general_manager                | 0108685_YAGNA1 | An alert description | 1     |

  @CreateAlertForUserWithoutPermission
  Scenario Outline: Check if specified user is not allowed to create an alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I am not able to create a manual alert
    Then I am logging out

    Examples:
      | user              |
      | aml_governance    |
      | reviewer          |
      | aml_governance2   |
      | group_delegate    |
      | quality_assurance |