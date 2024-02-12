#mvn clean verify -Dcucumber.filter.tags="@PRO_158_Check_System_Parameter_UI"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_158_Check_System_Parameter_UI
@BHFSGEP-5061
@screenshot

Feature: Project Specific - 158 - Check system parameter in the UI

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check system parameter in the UI
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->System->System Parameters"
    And I enter value: "<search text>" to text field with ValueName: "PARAMETER_KEY"
    And I click element by id: "Submit"
    Then I see link with text: "Value"
    And I see text: "1800" in: "Value"

    Examples:
      | user  | search text                         |
      | admin | kafka.request.response.wait.timeout |