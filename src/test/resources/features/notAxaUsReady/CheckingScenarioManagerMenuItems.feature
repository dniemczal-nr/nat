#mvn clean verify -Dtags="@EBE000283-117" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetReveal
#@NetRevealCai
#@NetRevealNonSanity
#@P2
#@EBE000283-117

Feature: Checking if Top Level Scenario Manager menu items + Refresh options are hidden

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "sm_admin"
    And I am on Main Menu

  Scenario: Checking if Top Level Scenario Manager menu items + Refresh options are hidden
    Then I assert that menu item: "Scenario Manager - AML Suspicious Activity" is "visible"
    And I assert that menu item: "Shared List Management" is "not visible"
    And I assert that menu item: "Scenario Manager" is "not visible"
    And I assert that menu item: "Refresh - AML Suspicious Activity" is "not visible"
    And I am on Main Menu
    And I am logging out
