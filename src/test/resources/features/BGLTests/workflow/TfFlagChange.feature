#mvn clean verify -Dtags="@TfFlagChange" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@TfFlagChange
@EBE000407-217
@BGL
@WORKFLOWS
@FLAGS
@todo
  #todo: lw0: zagwarantować cas'y - to est wgle nieskonczone chyba?

Feature: Priority flag change for cases (Suspicious Fact Analysis)
  Description:

  Background:
    Given I open NetReveal Environment

  Scenario Outline: TF flag change for cases (Suspicious Fact Analysis) - L2 Investigator
    When I log into NetReveal as "Test L2 Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "<status>"
    And I am on All Cases Page and I filter the list with user Assignee "Demo BGL group L2"
    And I am on All Cases Page and I select the first not locked case from the list
    Then I am on Case Details Page and I assert that TF flag change is not available
    When I am on Case Details Page and I click Assign to me action button
    And I am on Case Details page and I change TF flag to "yes"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that TF flag is set to "yes"
    When I am on Case Details page and I change TF flag to "no"
    Then I am on Case Details page and I see success label
    And I am on Case Details page and I assert that TF flag is set to "no"
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update TF Flag       |
      | Comment     | changed to value: Y  |
      | PerformedBy | Test L2 Investigator |
      | fromStatus  | SAR Ready            |
      | toStatus    | SAR Ready            |
      | Reason      | Update TF Flag       |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update TF Flag       |
      | Comment     | changed to value: N  |
      | PerformedBy | Test L2 Investigator |
      | fromStatus  | SAR Ready            |
      | toStatus    | SAR Ready            |
      | Reason      | Update TF Flag       |
    And I am on Main Menu
    And I am logging out

    Examples:
      | status                   |
      | Suspicious Fact Analysis |
      | SAR Ready                |