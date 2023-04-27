#mvn clean verify -Dcucumber.filter.tags="@ImportTestUsers" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@ImportTestUsers

Feature: QA Data - Import Test Users to QA environment

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Import Test Users to QA environment
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Config Management->Import Configuration"
    And I choose Users configuration file "test_data-users.txt" on Import Configuration Page
    And I click on checkbox with name: "Users"
    And I click on checkbox with name: "User-Group Relations"

    Examples:
      | user                 |
      | test_fcrs_superadmin |