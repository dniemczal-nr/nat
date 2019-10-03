#mvn clean verify -Dtags="@ComplexFlagChange" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ComplexFlagChange
@BGL
@BGLN
@EBE000407-210

Feature: Complex flag change for cases
  Description:

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Complex Flag change for cases
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am on All Cases Page and I list all cases
    #todo: lw0: coś z tym nie działa
    And I am on All Cases Page and I filter the list with Status "<caseStatus>"
    And I am on All Cases Page and I filter the list with user Assignee "<assignedTo>"
    And I am on All Cases Page and I select the first not locked case from the list
    #todo: lw0: "assign to me" not available yet
    #todo: lw0: flag change not available yet
    #And I am on Case Details Page and I assign the case to myself
    #And I change

    And I am on Main Menu
    And I am logging out

    Examples:
      | user                   | caseStatus               | assignedTo           |
      | l2_investigator        | Under Investigation      | Demo L2 Investigator |
      | l2_investigator        | Suspicious Fact Analysis | Demo L2 Investigator |
      | l2_investigator        | Awaiting Information     | Demo L2 Investigator |
      | l2_investigator        | SAR Ready                | Demo L2 Investigator |
      | l2_senior_investigator | 4 Eye                    | Demo L2 Investigator |
      | l3_investigator        | SAR Review               | Demo L2 Investigator |



