#mvn clean verify -Dtags="@PriorityFlagChange" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PriorityFlagChange
@EBE000407-215
@BGL
@todo
  #todo: lw0: zagwarantować że jest na czym to wykonać albo wyjebać / albo wziąć część

Feature: Priority flag change for cases (Suspicious Fact Analysis)
  Description:

  Background:
    Given I open NetReveal Environment

  Scenario: Priority flag change for cases (Suspicious Fact Analysis) - L2 Investigator
    When I log into NetReveal as "Test L2 Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "Suspicious Fact Analysis"
    And I am on All Cases Page and I filter the list with user Assignee "L2"
    And I am on All Cases Page and I select the first not locked case from the list
    Then I am on Case Details Page and I assert that priority flag change is not available
    When I am on Case Details Page and I click Assign to me action button
    And I am on Case Details page and I change priority flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Priority flag is set to "yes"
    When I am on Case Details page and I change priority flag to "no"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Priority flag is set to "no"
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Priority Flag     |
      | Comment     | changed to value: Y      |
      | PerformedBy | Test L2 Investigator     |
      | FromStatus  | Suspicious Fact Analysis |
      | ToStatus    | Suspicious Fact Analysis |
      | Reason      | Update Priority Flag     |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Priority Flag     |
      | Comment     | changed to value: N      |
      | PerformedBy | Test L2 Investigator     |
      | FromStatus  | Suspicious Fact Analysis |
      | ToStatus    | Suspicious Fact Analysis |
      | Reason      | Update Priority Flag     |
    And I am on Main Menu
    And I am logging out

  Scenario: Priority flag change for cases (Suspicious Fact Analysis) - L2 Support
    When I log into NetReveal as "Test L2 Support"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "Suspicious Fact Analysis"
    Then I am on All Cases Page and I select the first not locked case from the list
    When I am on Case Details page and I change priority flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Priority flag is set to "yes"
    When I am on Case Details page and I change priority flag to "no"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Priority flag is set to "no"
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Priority Flag     |
      | Comment     | changed to value: Y      |
      | PerformedBy | Test L2 Support          |
      | FromStatus  | Suspicious Fact Analysis |
      | ToStatus    | Suspicious Fact Analysis |
      | Reason      | Update Priority Flag     |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Priority Flag     |
      | Comment     | changed to value: N      |
      | PerformedBy | Test L2 Support          |
      | FromStatus  | Suspicious Fact Analysis |
      | ToStatus    | Suspicious Fact Analysis |
      | Reason      | Update Priority Flag     |
    And I am on Main Menu
    And I am logging out