@all
@common
@P2
@Common_AttachMoreThan20FilesToCase

Feature: [P2][DNBPLATMIG-5826] When in status Under Investigation or Altinn Review you must move between pages if attached more than 4 files

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-5826
  Scenario Outline: Attatching files to the case
    When I go to Case with alternate identifier: "<altID>"
    And I select tab: "Attached files" in Assemble and View Case Information menu
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    And I attach document with internal selection on Case Details Page
    Then I see "20" rows in table with ID: "DNB_AML_CaseCorrespondenceAttachedFile_1_interactiveListTable"
    # Next page
    When I click element by id: "DNB_AML_CaseCorrespondenceAttachedFile_1_interactiveListTable_next"
    Then I see at least: "1" rows in section name: "Attached Files"

    Examples:
      | altID           |
      | DNBPLATMIG-5826 |

  @DNBPLATMIG-5826
  Scenario Outline: Attatching files after creating AltInn Report
    When I unlock all entities
    And I go to Case with alternate identifier: "<altID>"
    And I create Altinn Report with caseReasons: "Annet"
    And I select tab: "Attached files" in Assemble and View Case Information menu
    And I attach document with internal selection on Case Details Page
    Then I see "20" rows in table with ID: "DNB_AML_CaseCorrespondenceAttachedFile_1_interactiveListTable"
    # Next page
    When I click element by id: "DNB_AML_CaseCorrespondenceAttachedFile_1_interactiveListTable_next"
    Then I see at least: "1" rows in section name: "Attached Files"

    Examples:
      | altID           |
      | DNBPLATMIG-5826 |