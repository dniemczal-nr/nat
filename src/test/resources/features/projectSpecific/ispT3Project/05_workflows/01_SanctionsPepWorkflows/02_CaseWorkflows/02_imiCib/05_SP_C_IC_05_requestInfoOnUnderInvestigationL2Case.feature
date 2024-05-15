#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_C_IC_05 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_C_IC_Workflows
@T3_05_SP_C_IC_05
  #  DEL-07 Chapter: 2.6.3.5
  # Can be done by NM L2 FIUAC HO, NM L3 AML Officer
Feature: 05 SP Case IC Workflows - 05 - Request information for a S&P Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if the user with permissions can request info for a case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
      | Status        | <status>        |
      | Date From     | 01/05/2009      |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I select key action type: "Request Info"
    And I fill the comment, reason and hit save on "Further Information Required" and Comment screen
    And I assert that Workflow completion success message is visible on Case Details Page
    And I assert that Case status is "Pending RFI" on Case Details Page

    Examples:
      | user         | status                 |
      | nmL2FiuacHo1 | Under Investigation L2 |
      | nmL2FiuacHo1 | Pending RFI            |
      | nmL2FiuacHo1 | Block Proposed L2      |
      | nmL2FiuacHo1 | Block Investigation L3 |
      | nmL2FiuacHo1 | Case QA                |
      | nmL2FiuacHo1 | To Be Escalated To L3  |
      | nmL2FiuacHo1 | Under Investigation L3 |






