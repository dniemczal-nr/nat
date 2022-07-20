#mvn clean verify -Dcucumber.filter.tags="@Sanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@Sanity
@TESTAUTOAI-602

Feature: Workflow AML Alert - Change the status from New to Close as nn Suspicious

  Background:
    Given I open NetReveal Environment

  @LoginPermissionPerUser
  Scenario: A test for NetReveal Login and Logout
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alerts in status "New", and type "AML" on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am on Alert Details Page
    And I select key action 'Close as Non Suspicious' on Alert Details Page
    And I assert that "Closed" label is present on All Alerts Page


