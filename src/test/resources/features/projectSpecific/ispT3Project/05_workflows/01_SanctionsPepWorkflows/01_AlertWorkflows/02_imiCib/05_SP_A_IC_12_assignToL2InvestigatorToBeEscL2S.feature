#mvn clean verify -Dcucumber.filter.tags=@T3_05_SP_A_IC_12 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@T3_SP_A_IC_Workflows
@T3_05_SP_A_IC_12
  #  DEL-07 Chapter: 2.5.3.46
  # Can be done by NM L2 FIUAC HO
Feature: 05 SP Alert IC Workflows - 46 - Assign to L2 Investigator a to be escalated to L2 (S) S&P alert functionality

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can assign to L2 Investigator an Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Alert ID        | WS%                       |
      | Active/Inactive | Active                    |
      | Status          | To Be Escalated To L2 (S) |
      | Type/Sub-Type   | Sanctions & PEP           |
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I select key action type: "Assign to L2"
    And I search for "<assignToUser>" user and select it in group on the Search EIM User Page
    And I click on stay on this alert checkbox
    And I fill the comment, reason and hit save on "To be investigated" and Comment screen
    Then I assert that Alert status is "Under Investigation L2"
    And I assert that Alert is assigned to "<assignToUser>"
    And I assert that Alert is assigned by the "<lastBy>"
    And I assert that the last updated by field is filled with "<lastBy>"
    And I assert that following comment: "Test comment" is present on Alert Audit Log page
    And I assert that following reason: "To be investigated" is present on Alert Audit Log page
    And I assert that following action: "Assign to L2" is present on Alert Audit Log page

    Examples:
      | user                        | lastBy                      | assignToUser |
      | 0306900871_nm_l2_fiuac_ho_1 | 0306900871_nm_l2_fiuac_ho_1 | nmL2FiuacHo2 |

  Scenario Outline: Checking if user without enough permissions cannot assign to L2 investigator
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Alert ID        | WS%                       |
      | Active/Inactive | Active                    |
      | Status          | To Be Escalated To L2 (S) |
      | Type/Sub-Type   | Sanctions & PEP           |
    And I filter results by "Description" column with "HOUDARY" value
    And I select the first not locked alert on All Alerts Page
    And I assert that "Assign to L2" action is absent or not clickable

    Examples:
      | user                                     |
      | 0306900871_nm_l1_analyst_maker_1         |
      | 0306900871_nm_l1_local_analyst_maker_1   |
      | 0306900871_nm_l1_analyst_checker_1       |
      | 0306900871_nm_l1_local_analyst_checker_1 |
      | 0306900871_nm_l1_supervisor_1            |
      | 0306900871_nm_l3_aml_officer_1           |
      #TODO | nm Governance21                           |
      | 0306900871_aml_compliance_audit_group_1  |
      | 0306900871_nm_qa_team_1                  |
