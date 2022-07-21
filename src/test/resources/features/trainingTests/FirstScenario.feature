#mvn clean verify -Dcucumber.filter.tags="@Sanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@Training
@TESTAUTOAI-602

Feature: Workflow AML Alert - Change the status from New to Close as Non Suspicious

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Workflow AML Alert - Change the status from New to Close as Non Suspicious
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "New", and type "AML" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Close as Non Suspicious" on Alert Details Page
    And I continue closing as non suspicious action with action on save "Stay on this Alert" on Alert Details Page
    Then I assert that Alert status is "Close as Non Suspicious" on Alert Details Page
    
    Examples:
      | user  |
      | admin |