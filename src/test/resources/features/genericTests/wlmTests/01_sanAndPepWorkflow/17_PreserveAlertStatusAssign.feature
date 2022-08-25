#mvn clean verify -Dcucumber.filter.tags="@17_WLM_PreserveStatusAssign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmSanAndPep
@17_WLM_PreserveStatusAssign

Feature: WLM - S&P - 017 - Alert - Preserve Sanctions and PEP alert status - Assign user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Specified user can assign already assigned alert to specific user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | Sanctions & PEP |
      | Date From       | 01/01/2000      |
      | Active/Inactive | Active          |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign" on Alert Details Page
    And I select user from user result list on the User Search page
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that user is assigned correctly on the Alert Details Page

    Examples:
      | user  |
      | admin |