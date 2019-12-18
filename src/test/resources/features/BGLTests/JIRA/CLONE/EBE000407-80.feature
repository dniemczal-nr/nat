#mvn clean verify -Dtags="@EBE000407-80" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-80
@BGL
@FORTIS_CLONE
@todo
  #todo: wkow: weryfikacjia i unifikacja (5 cases)

Feature: Mass action 'assign to user' on cases test

  Background:
    Given I open NetReveal Environment

  Scenario: Check if cases are correctly mass reasigned to another owner
    When I log into NetReveal as "L2_Support"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "Workload L2/L3" tab
    And I am on Workload L2L3 section and mark 5 first cases on and select Assign to user button
    And I reassign cases to user named "test user" in group "L2 Investigator"
    And I provide reason and comment and click save button:
      | Reason  | Reallocation          |
      | Comment | AutoTest EBE000407-80 |
    Then I am on Workload L2L3 section and assert that 5 first cases are assigned to "test user"
    And I am on Main Menu
    And I am logging out

