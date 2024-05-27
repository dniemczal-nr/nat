#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_C_IC_17 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_C_IC_Workflows
@T3_05_SP_C_IC_17
  #  DEL-07 Chapter: 2.6.3.18
  # Can be done by NM L3 AML Officer
Feature: 05 SP Case IC Workflows - 17 - Release L3 a S&P Case functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if the user with permissions can release a case on L3
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                  |
      | Type/Sub-Type | Sanctions & PEP        |
      | Status        | Under Investigation L3 |
      | Date From     | 01/05/2009             |
    Then I click on first Case Name to see Case Details on all Cases Page
    And I select key action type: "Release L3"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    And I assert that Workflow completion success message is visible on Case Details Page
    And I assert that Case status is "Released L3" on Case Details Page

    Examples:
      | user         | reason                              |
      | nmL3AmlOfficer1 | Recipient Not identified            |
      | nmL3AmlOfficer1 | Client Not Identified               |
      | nmL3AmlOfficer1 | Origin of Funds Not Identified      |
      | nmL3AmlOfficer1 | Destination of Funds Not Identified |
      | nmL3AmlOfficer1 | No Economic Justification           |
      | nmL3AmlOfficer1 | Schema Not Identified               |
      | nmL3AmlOfficer1 | Recipient Identified                |
      | nmL3AmlOfficer1 | Client Identified                   |
      | nmL3AmlOfficer1 | Origin of Funds Identified          |
      | nmL3AmlOfficer1 | Destination of Funds Identified     |
      | nmL3AmlOfficer1 | Economic Justification              |
      | nmL3AmlOfficer1 | Schema Identified                   |
      | nmL3AmlOfficer1 | Other                               |
