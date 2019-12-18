#mvn clean verify -Dtags="@ComplexFlagChange" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ComplexFlagChange
@EBE000407-210
@BGL
@ignore
  #ignore - cannot gurantee case existance in the system
@todo
  #todo: lw0: ocenić czy to ma sens i poprawić tak żeby miało zagwarantowy case

Feature: Complex flag change for cases
  Description:

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Complex Flag change for cases
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "<caseStatus>"
    And I am on All Cases Page and I filter the list with user Assignee "<assignedTo>"
    Then I am on All Cases Page and I select the first not locked case from the list
    And I am on Case Details Page and I assert that Complex flag change is not available
    When I am on Case Details Page and I click Assign to me action button
    And I am on Case Details page and I change Complex flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Complex flag is set to "yes"
    When I am on Case Details page and I change Complex flag to "no"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that Complex flag is set to "no"
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Complex Flag  |
      | Comment     | changed to value: Y  |
      | PerformedBy | Test L2 Investigator |
      | FromStatus  | <caseStatus>         |
      | ToStatus    | <caseStatus>         |
      | Reason      | Update Complex Flag  |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Complex Flag  |
      | Comment     | changed to value: N  |
      | PerformedBy | Test L2 Investigator |
      | FromStatus  | <caseStatus>         |
      | ToStatus    | <caseStatus>         |
      | Reason      | Update Complex Flag  |
    And I am on Main Menu
    And I am logging out

    Examples:
      | user                        | caseStatus               | assignedTo        |
      | Test L2 Investigator        | Under Investigation      | Demo BGL group L2 |
      | Test L2 Investigator        | Suspicious Fact Analysis | Demo BGL group L2 |
      | Test L2 Investigator        | Awaiting Information     | Demo BGL group L2 |
      | Test L2 Investigator        | SAR Ready                | Demo BGL group L2 |
      | Test L2 Senior Investigator | 4 Eye                    | Demo BGL group L2 |
      | Test L3 Investigator        | SAR Review               | Demo BGL group L3 |



