@all
@common
@P2
@Common_DualControlForUSDPaymentsInSWIFT_ISO_20022DataSources
Feature: [DNBPLATMIG-6198][WORKFLOWS] Create dual control for USD payments in SWIFT_ISO_20022 data sources

  Background:
    Given I open environment

  @DNBPLATMIG-6198
  Scenario Outline: Send messages
    When I log into application by login: "<login>" and password: "<password>"
    And I send "1" number of messages with name: "<messageName>"
    And I logout from application

    Examples:
      | login | password | messageName                            |
      | admin | password | DNBPLATMIG-6198_Swift_US.xml           |
      | admin | password | DNBPLATMIG-6198_SWIFT_ISO_20022_FI.xml |

  @DNBPLATMIG-6198
  Scenario: Dual Control Workflow verification in GUI
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "ID_SKT_MSG_001" to text field: "AT_MESSAGE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I select value: "Release" from dropdown list with id: "DNB_WLM_SingleTFActionWorkflowRT__ACTION_CODE"
    And I enter value: "Test comment" to text field: "COMMENT"
    And I click button with text: "Save"
    Then I see message with text: "DNBWRN0001 - Dual Control is required. Reassign the alert for Dual Control."
    When I select value: "Reassign for Dual Control" from dropdown list with id: "DNB_WLM_SingleTFActionWorkflowRT__ACTION_CODE"
    And I click button with text: "Save"
    And I click on link in row: "1" in field "cell_DNB_WLM_AlertDCApproverNameResults" in section name: "Matching Users"
    Then I see success containing message: "CFG-20009 - Workflow action completed."