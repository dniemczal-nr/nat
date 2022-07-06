#mvn clean verify -Dcucumber.filter.tags="@SOG_010_WFCustomerRisque" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_012_WFCddAlertDownload
@screenshot

Feature: Sogecap Specific - 012 - CDD alert On Score Contributions tab - Clicking on a download icon generates an error

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD alert On Score Contributions tab - Clicking on a download icon generates an error
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I fill type: "CDD - ODD" description: "An alert description" and score: "1"
    Then I see successfully created or assigned Manual Alert with alert ID, status: "Under investigation" and description on Manual Alert Details screen
    When I click element by id: "exportImg"
    Then I do not see error containing message: "window.oDimensionToExport"

    Examples:
      | user              |
      | test_analyste_lab |