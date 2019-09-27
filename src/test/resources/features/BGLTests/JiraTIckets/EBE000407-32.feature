#mvn clean verify -Dtags="@EBE000407-32" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@BGL
@EBE000407-32
@JIRA

Feature: EBE000407-32
  Description: When a user clicks on “assign to”, the user to whom the case/alert has been assigned is indicated
  in the Audit trail

  Background:
    Given I open NetReveal Environment

  Scenario: Create manual alert and check audit log flags and priority info
    When I log into NetReveal as "l1_support_rpb"
    And At Home Page I switch to "Workload L1" tab
    And I select the first alert from Workload L1
    And I am on Alert Details Page and I click Assign key action button
    And I provide reason and comment and click save button:
      | Reason  | Reallocation |
      | Comment | AutoTest     |
    And I am on Search User Page and I select "Demo L1 Analyst RPB"
    Then I am on Alert Details Page and I see success label
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign              |
      | PerformedBy | Demo L1 Support RPB |
      | ToStatus    | Assigned            |
      | AssignedTo  | Demo L1 Analyst RPB |
    And I am on Main Menu
    And I am logging out
