#mvn clean test -Dtags="@common" -Denv="http://iedc1nkmdevv0645:9081/netreveal/login.do"

@all
@screen
@wlm_batch
@P2
@WLMBatch_SearchAlertScreen
Feature: [WLM_BATCH][P2] WLM Batch - Search Screen - Home Page

  Background:
    Given I open environment

  @DNBPLATMIG-1202
  @DNBPLATMIG-1772
  Scenario: [DNBPLATMIG-1202][DNBPLATMIG-1772] Check CDD Risk Popup on WLM Home Page in WLM Batch Alert main screen.
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "WLM Batch Alerts"
    And I run test for following jira stories: "DNBPLATMIG-1237"
    And I click icon button with hint: "CDD Risk", in row: "1" in field " CDD_RISK_POPUP" in section name: "WLM Batch Alerts"
    And I store value in field: "RISK_SCORE"
    And I store value in field: "ASSIGNED_RISK_LEVEL"
    And I store value in field: "CALCULATED_RISK_LEVEL"
    And I store value in field: "RISK_SOURCE"
    And I store value in field: "LAST_SCORE_DATE"
    And I store value in field: "PERFORMED_BY"
    And I click button with label: "Close" in popup section
    And I clear step specific jiras
    And I run test for following jira stories: "DNBPLATMIG-2022"
    Then I see column with name: "Priority"
    When I enter value: "High" to filter field: "Priority"
    Then I see value: "High" in field: " PRIORITY" in row: "1" in section name: "WLM Batch Alerts"
    When I clear step specific jiras
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click element with label: "Subject Details"
    And I click icon button with hint: "CDD Risk"
    Then I see value: "[RISK_SCORE]" in field: "pairRight fieldspan_CDD_CustomerCDDRiskRiskScore" in popup section
    And I see value: "[CALCULATED_RISK_LEVEL]" in field: "pairRight fieldspan_CDD_CustomerCDDRiskCaclulatedRiskLevel" in popup section
    And I see value: "[RISK_SOURCE]" in field: "pairRight fieldspan_CDD_CustomerCDDRiskRiskOwner" in popup section
    And I see value: "[PERFORMED_BY]" in field: "pairRight fieldspan_CDD_CustomerCDDRiskPerformedBy" in popup section
#    And I see part of value: "[LAST_SCORE_DATE]" in field: "LAST_SCORE_DATE"
    When I click icon button with hint: "Close" in popup section
    And I logout from application

  @DNBPLATMIG-2346
  Scenario: [DNBPLATMIG-2346] Watch List Manager View
    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    Then I see section with name: "Search for WLM Alerts"
    And I see section with name: "Matching WLM Alerts"
    When I open section with text: "Supplementary Attributes" if it is not opened
    Then I see following values in dropdown field
      | VALUE                        | DROPDOWN FIELD NAME |
      | WLM                          | DOMAIN_ID           |
      | WLM - Employee               | DOMAIN_ID           |
      | WLM - Filtering Transactions | DOMAIN_ID           |
      | WLM - Sanctions & PEP        | DOMAIN_ID           |
    When I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    Then I see any value in field: "ALERT_IDENTIFIER" in row: "1" in section: "outerSectionWLM_AlertsSearchResults"
    And I logout from application

  @DNBPLATMIG-2346
  Scenario: [DNBPLATMIG-2346] Check Type/subtype in All alerts
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I logout from application

  @DNBPLATMIG-2775
  Scenario Outline: [AC S3][DNBPLATMIG-2775] All alerts screen: For WLM RT alerts source should be displayed as Real Time (not Batch)
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "<view>"
    And I click button with label: "Clear"
    And I select value: "MAX (ALERT_IDENTIFIER)" from "ALERT_HEADER" where "SOURCE_SYSTEM = 'WLM RT'"
    And I enter value: "[MAX (ALERT_IDENTIFIER)]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I see column with name: "Source"
    And I wait for end of the processing
    Then I see value: "Real Time" in field: "SOURCE_SYSTEM" in row: "1" in section name: "<section>"
    And I logout from application

    Examples:
      | view               | section             |
      | Generic            | Matching Alerts     |
      | Watch List Manager | Matching WLM Alerts |
