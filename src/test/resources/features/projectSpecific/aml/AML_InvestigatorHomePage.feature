@all
@aml
@P2
@AML_InvestigatorHomePage

Feature: [AML][P2][DNBPLATMIG-1694] Investigator Home Page

  Background:
    Given I open environment

  @DNBPLATMIG-1694_Prerequirements
  Scenario Outline: [DNBPLATMIG-1694] Creating case with status Pending Approval Altinn
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "BEAST", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerId: "<custID>"
    And I click AML Key Action button with label: "Create Altinn Report"
    And I select first value from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I click AML Key Action button with label: "Submit to Altinn"
    Then I see section with name: "Action Comment Section"
    When I click button with label: "Submit"
    Then I see case status: "Pending Approval Altinn"
    And I logout from application

    Examples:
      | custID      |
      | 92010500000 |

  @DNBPLATMIG-1694
  Scenario Outline: [DNBPLATMIG-1694] I check HomePage for Investigators - status: <status>
    When I log into application by login: "aml_invest" and password: "Password1"
    Then I see section with name: "Case List"
    When I enter value: "<status>" to filter field: "Status"
    Then I see value: "<status>" in column: " STATUS_NAME" in row: "1" in section name: "Case List"
    And I logout from application

    Examples:
      | status                  |
      | Pending approval Altinn |
      | Altinn Review           |
      | Submission Failed       |

  @DNBPLATMIG-1694
  Scenario Outline: [DNBPLATMIG-1694] I check HomePage for Investigators - no Altinn Accepted status
    When I log into application by login: "aml_invest" and password: "Password1"
    Then I see section with name: "Case List"
    When I enter value: "<status>" to filter field: "Status"
    Then I do not see any value in column name: "Status" in section: "Case List"
    And I logout from application

    Examples:
      | status          |
      | Altinn Accepted |
