#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_C_IC_20 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_C_IC_Workflows
@T3_05_SP_C_IC_20
  #  DEL-07 Chapter: 2.6.3.21
  # Can be done by NM QA Team
Feature: 05 SP Case IC Workflows - 20 - QA Review for an L3 S&P Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if the user with permissions can qa review an L3 case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value           |
      | Type/Sub-Type | Sanctions & PEP |
      | Status        | Released L3     |
      | Date From     | 01/05/2009      |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I select key action type: "QA Review"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I assert that Workflow completion success message is visible on Case Details Page
    And I assert that Case status is "Case QA L3" on Case Details Page

    Examples:
      | user                    | reason |
      | 0306900871_nm_qa_team_1 | All    |
