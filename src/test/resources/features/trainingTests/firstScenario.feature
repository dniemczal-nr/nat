#mvn clean verify -Dcucumber.filter.tags="@Sanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@Training
@TESTAUTOAI-602

Feature: Workflow AML Alert - Change the status from New to Close as Non Suspicious

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for NetReveal Login and Logout
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    #And I click button with label: "Search"
   # And I wait for end of the processing
   # And I wait here for: "5" seconds
    #And I am getting Alert ID from first Alert on All Alerts Page
    #And I open alert in status "New" on All Alerts Page

    And I am searching for alerts in status "New", and type "AML" on All Alerts Page
   # And I am searching for all alerts in status "New" on All Alerts Page
    And I select the first available alert on My Alerts Page
    And I select key action "Close as Non Suspicious" on Alert Details Page
    And I continue closing as non suspicious action with action on save "Stay on this alert" on Alert Details Page
    And I assert that Alert status is "Close as Non Suspicious" on Alert Details Page


      #And I wait here for: "120" seconds

    Examples:
      | user  |
      | admin |