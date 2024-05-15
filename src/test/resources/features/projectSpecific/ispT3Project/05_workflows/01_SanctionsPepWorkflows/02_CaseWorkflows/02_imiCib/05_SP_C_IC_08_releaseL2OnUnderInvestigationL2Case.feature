#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_C_IC_08 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_C_IC_Workflows
@T3_05_SP_C_IC_08
  #  DEL-07 Chapter: 2.6.3.8
  # Can be done by NM L2 FIUAC HO
Feature: 05 SP Case IC Workflows - 08 - Release L2 for a S&P Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if the user with permissions can release a case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                  |
      | Type/Sub-Type | Sanctions & PEP        |
      | Status        | Under Investigation L2 |
      | Date From     | 01/05/2009             |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I select key action type: "Release L2"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I assert that Workflow completion success message is visible on Case Details Page
    And I assert that Case status is "Released L2" on Case Details Page

    Examples:
      | user         | reason                              |
      | nmL2FiuacHo1 | Recipient Not identified            |
      | nmL2FiuacHo1 | Client Not Identified               |
      | nmL2FiuacHo1 | Origin of Funds Not Identified      |
      | nmL2FiuacHo1 | Destination of Funds Not Identified |
      | nmL2FiuacHo1 | No Economic Justification           |
      | nmL2FiuacHo1 | Schema Not Identified               |
      | nmL2FiuacHo1 | Recipient Identified                |
      | nmL2FiuacHo1 | Client Identified                   |
      | nmL2FiuacHo1 | Origin of Funds Identified          |
      | nmL2FiuacHo1 | Destination of Funds Identified     |
      | nmL2FiuacHo1 | Economic Justification              |
      | nmL2FiuacHo1 | Schema Identified                   |
      | nmL2FiuacHo1 | Other                               |
