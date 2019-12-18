#mvn clean verify -Dtags="@EBE000407-81" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@EBE000407-81
@BGL
@FORTIS_CLONE
@todo
  #todo: wkow - to merge with 80

Feature: Mass action 'assign to user' on cases test
  After mass assigning couple of cases to user only one notification is visible in Notification inbox
  with all assigned cases.

  Background:
    Given I open NetReveal Environment

  Scenario: I check if only one notification is visible in notification Inbox
    When I log into NetReveal as "L2_Support"
    And I am on Main Menu
    And I open menu item: "My Work->Home"
    And At Home Page I switch to "Workload L2/L3" tab
    And I am on Workload L2L3 section and search for cases on status "Under Investigation"
    And I am on Workload L2L3 section and mark 5 first cases on and select Assign to user button
    And I reassign cases to user named "Demo L2 Investigator" in group "L2 Investigator"
    And I provide reason and comment and click save button:
      | Reason  | Reallocation          |
      | Comment | AutoTest EBE000407-81 |
    And I am on Main Menu
    And I am logging out
    And I log into NetReveal as "L2_Investigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I am on notifications inbox page and I open first notification
    Then I am on notification inbox page and I assert that notification text is correct:
      | A new case was assigned to you. For details please check tab 'Linked to Case(s)'. |
    And I am  on notification inbox page and I assert that assigned cases are correct
    And I am on Main Menu
    And I am logging out
