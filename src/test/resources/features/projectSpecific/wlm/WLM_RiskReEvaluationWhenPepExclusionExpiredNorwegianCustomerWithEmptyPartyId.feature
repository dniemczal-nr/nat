@all
@wlm
@P2
@WLM_RiskReEvaluationWhenPepExclusionExpiredNorwegianCustWithEmptyPartyId

Feature: [WLM][P2] Risk Re-Evaluation when PEP exclusion expired - for Norwegian Bank customers with empty Party Id

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-5541
  Scenario Outline: Sending message
    When I send "1" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | fileName                              |
      | DNBPLATMIG-5541_SanctionPEPSLFPEP.xml |

  @DNBPLATMIG-5541
  Scenario Outline: PEP Exclusion on customer <custID> - <label>
    When I go to Alert with id: "WCR%" relating customerId: "<custID>" with view: "Generic"
    And I click on tab with label: "Alert Management"
    And I am getting Alert ID from main content on Alert Details Page
    And I assign to me the current Alert if it is not already assigned to me
    And I run PEP Exclusion with data: label: "<label>", PEP Exclusion List: "<pepExclusionList>", Category: "<category>" and Comment
    And I logout from application

    Examples:
      | custID      | label            | pepExclusionList                 | category          |
      | 123456777LF | PEP Matches      | Confirmed PEP list               | International PEP |
      | 123456777LF | SELF PEP Matches | Confirmed Self Declared PEP list | International PEP |

  @DNBPLATMIG-5541
  Scenario: PEP Risk Evaluation
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    # PEP and SELFPEP, so 2 rows
    And I run PEP Risk Relationship Evaluation with data: rows: "1" - "2", PEP Risk: "HIGH RISK" and Comment
    And I logout from application

  @DNBPLATMIG-5440
  Scenario Outline: Validation on Standard Lists
    When I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
    And I enter value: "<listName>" to filter field: "List Name"
    And I click on link in row: "1" in field "LIST_DEFINITION_NAME" in section name: "Lists"
    And I select value: "CUSTOMER_SOURCE_REF_ID" from dropdown list with name: "COLUMN_NAME"
    And I enter value: "<custID>" to text field: "COLUMN_VALUE"
    And I click button with label: "OK"
    Then I see value: "<custID>" in field: "cell" in the table
    And I see value: "N" in field: "cell" in the table
    And I logout from application

    Examples:
      | custID      | listName                         |
      | 123456777LF | Confirmed PEP list               |
      | 123456777LF | Confirmed Self Declared PEP list |