#mvn clean verify -Dtags="@L1SupportAssignAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L1SupportAssignAction
@EBE000407-172
@BGL
@workflow
@todo
  #todo: lw0: zagwarantować alert? sprawdzić

Feature: L1 support assign action
  Description: L1 support assign action

  Background:
    Given I open NetReveal Environment

  Scenario: L1 support assign action
    When I log into NetReveal as "Demo L1 Support Commercial"
    And At Home Page I switch to "New Alerts L1" tab
    And I select the first alert from New Alerts L1
    And I am on Alert Details Page and I click Assign key action button
    And I provide reason and comment and click save button:
      | Reason  | Other    |
      | Comment | AutoTest |
    And I am on Search User Page and I select "Demo BGL group L1 Analyst Commercial"
    Then I am on Alert Details Page and I see success label
    And I assert that the alert properties are correct:
      | Status      | Assigned                             |
      | Assigned To | Demo BGL group L1 Analyst Commercial |
    And I assert that action is visible in audit log and has correct data:
      | Action      | Assign                               |
      | PerformedBy | Demo BGL group L1 Support Commercial |
      | ToStatus    | Assigned                             |
      | AssignedTo  | Demo BGL group L1 Analyst Commercial |
    And I am on Main Menu
    And I am logging out