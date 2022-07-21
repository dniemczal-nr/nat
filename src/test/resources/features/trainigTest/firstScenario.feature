#mvn clean verify -Dcucumber.filter.tags="@Sanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@Sanity
@TESTAUTOAI-602

Feature: Workflow AML Alert - Change the status from New to Close as non Suspicious

  Background:
    Given I open NetReveal Environment

  Scenario: AML Alert status change when Close as non Suspicious
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "New", and type "AML" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Close as Non Suspicious" on Alert Details Page
    And I continue closing as non suspicious action with action on save "Stay on this alert" on Alert Details Page
    Then I assert that Alert status is "Closed Non Suspicious" on Alert Details Page


#    And I am on Alert Details Page
#    And I wait for end of the processing
#    And I hove over Key Actions button