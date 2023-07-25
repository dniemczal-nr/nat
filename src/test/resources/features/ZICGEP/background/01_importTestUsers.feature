#mvn clean verify -Dcucumber.filter.tags="@ImportTestUsers" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ZurichBackground
@ImportTestUsers

Feature: QA Data - Import Test Users to QA environment

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Import Test Users to QA environment
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Config Management->Import Configuration"
    And I get Test Users xml file from SVN and put it on local machine to use it in next steps
    And I choose Users configuration file "test_data-users.xml" on Import Configuration Page
    And I click on Users checkbox as item to be imported on Import Configuration Page
    And I click on User-Group Relations checkbox as item to be imported on Import Configuration Page
    And I click on import button on Import Configuration Page
    Then I assert that Workflow completion success message is visible on Configuration Page

    Examples:
      | user  |
      | admin |