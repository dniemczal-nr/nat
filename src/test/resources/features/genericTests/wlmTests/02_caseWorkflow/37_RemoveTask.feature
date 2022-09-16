#mvn clean verify -Dcucumber.filter.tags="@37_RemoveTask" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@37_RemoveTask
@TESTAUTOAI-714

Feature: WLM - Permissions - 037 - Case - Remove Task from existing Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Specified user can Remove Task from existing Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | WLM                   |
      | Date From     | 01/05/2009            |
    And I select the first not locked Case on All Cases Page
    And I navigate to "Tasks" tab on Case Details Page
    And I add a Task if there is no Task added on Case Details Page
    And I delete first task using trash icon on Case Details Page
    Then I assert that task is deleted on Case Details Page

    Examples:
      | user  |
      | admin |