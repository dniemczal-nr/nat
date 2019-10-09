#mvn clean verify -Dtags="@TfFlagChange" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@TfFlagChange
@BGL
@BGLN
@EBE000407-217

Feature: Priority flag change for cases (Suspicious Fact Analysis)
  Description:

  Background:
    Given I open NetReveal Environment

  Scenario Outline: TF flag change for cases (Suspicious Fact Analysis) - L2 Investigator
    When I log into NetReveal as "l2_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    And I am on All Cases Page and I filter the list with Status "<status>"
    #todo: lw0: later correction of users
    And I am on All Cases Page and I filter the list with user Assignee "Demo L2"
    And I am on All Cases Page and I select the first not locked case from the list
    Then I am on Case Details Page and I assert that TF flag change is not available
    And I am on Case Details Page and I click Assign to me action button

    And I am on Case Details page and I change TF flag to "yes"
    And I am on Case Details page and I see success label
    And I am on Case Details page and I assert that TF flag is set to "yes"
    And I am on Case Details page and I change TF flag to "no"
    And I am on Case Details page and I see success label
    And I am on Case Details page and I assert that TF flag is set to "no"
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update TF Flag         |
      | Comment     | changed to value: Y    |
      | PerformedBy | Demo L2 Investigator 2 |
      | fromStatus  | SAR Ready              |
      | toStatus    | SAR Ready              |
      | Reason      | Update TF Flag         |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update TF Flag         |
      | Comment     | changed to value: N    |
      | PerformedBy | Demo L2 Investigator 2 |
      | fromStatus  | SAR Ready              |
      | toStatus    | SAR Ready              |
      | Reason      | Update TF Flag         |
    And I am on Main Menu
    And I am logging out

    Examples:
      | status                   |
      | Suspicious Fact Analysis |
      | SAR Ready                |