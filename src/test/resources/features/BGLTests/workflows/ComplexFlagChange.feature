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
    And I am on All Cases Page and I filter the list with Status "<caseStatus>"
    And I am on All Cases Page and I filter the list with user Assignee "<assignedTo>"
    And I am on All Cases Page and I select the first not locked case from the list
    And I am on Case Details Page and I click Assign to me action button
    #todo: lw0: flag change not available yet

    #And I am on Case Details page and I change priority flag to "<any>"

    #And I am on Case Details page and I change Complex flag to "yes"
    #And I am on Case Details page and I see success label
    #And I am on Case Details page and I assert that Complex flag is set to "yes"
    #And I am on Case Details page and I change Complex flag to "no"
    #And I am on Case Details page and I see success label
    #And I am on Case Details page and I assert that Complex flag is set to "no"
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Complex Flag                |
      | Comment     | 'Complex Flag' changed to value: Y |
      | PerformedBy | Demo L2 Investigator 2             |
      | fromStatus  | <caseStatus>                       |
      | toStatus    | <caseStatus>                       |
      | Reason      | Update Complex Flag                |
    And I assert that action is visible in case audit log and has correct data:
      | Action      | Update Complex Flag                |
      | Comment     | 'Complex Flag' changed to value: N |
      | PerformedBy | Demo L2 Investigator 2             |
      | fromStatus  | <caseStatus>                       |
      | toStatus    | <caseStatus>                       |
      | Reason      | Update Complex Flag                |

    And I am on Main Menu
    And I am logging out

    Examples:
      | user            | caseStatus          | assignedTo |
      | l2_investigator | Under Investigation | admin      |
      #| l2_investigator        | Suspicious Fact Analysis | Demo L2 Investigator |
      #| l2_investigator        | Awaiting Information     | Demo L2 Investigator |
      #| l2_investigator        | SAR Ready                | Demo L2 Investigator |
      #| l2_senior_investigator | 4 Eye                    | Demo L2 Investigator |
      #| l3_investigator        | SAR Review               | Demo L2 Investigator |



