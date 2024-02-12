#mvn clean verify -Dcucumber.filter.tags="@PRO_157_BackOffice-_Account"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_157_BackOffice-_Account
@BHFSGEP-4924
@screenshot

Feature: Project Specific - 157 - New Transaction table fields > Property ID - 1.Back Office->Account

  Background:
    Given I open NetReveal Environment

  Scenario Outline: New Transaction table fields > Property ID - 1.Back Office->Account
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I click element by id: "menu-item_back_office_path"
    Then I do not see link with text: "Accounts"

    Examples:
      | user  |
      | admin |
