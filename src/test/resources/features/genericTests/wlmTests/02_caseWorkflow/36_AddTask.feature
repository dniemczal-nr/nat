#mvn clean verify -Dcucumber.filter.tags="@36_AddTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@36_AddTask
@TESTAUTOAI-713

Feature: WLM - Permissions - 036 - Case - Add Task to existing Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Specified user can Add Task to existing Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | WLM                   |
      | Date From     | 01/05/2009            |
    And I select the first not locked Case on All Cases Page
    And I navigate to "Tasks" tab on Case Details Page
    And I create a new Task on Case Details Page
    Then I assert that new Task is created on Case Details Page

    Examples:
      | user  |
      | admin |