@all
@cdd_odd
@P2
@CDDRiskScore
Feature: [CDD][P2][DNBPLATMIG-2765][DNBPLATMIG-2018][DNBPLATMIG-3170][DNBPLATMIG-2219][DNBPLATMIG-3101] CDD ODD - CDD Risk Score

  Background:
    Given I open environment

  @DNBPLATMIG-2765
  @DNBPLATMIG-2018
  @DNBPLATMIG-3170
  @DNBPLATMIG-2219
  @DNBPLATMIG-3101
  Scenario: [AC S1][AC S2][AC S3] Score is rounded off inside Alerts tab on Customer page
    When I log into application by login: "admin" and password: "password"
    And I enter value: "New" to filter field: "Status"
    And I enter value: "a" to filter field: "Customer Name"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I store value in field: "DOMAIN_CODE"
    And I store value in field: "FINAL_RISK_SCORE"
    And I store value in field: "SUBJECT_NAME" in section name: "Subject Details"
    And I go to Home Page
#Home Page -> CDD Alerts Tab -> Global Score
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    Then I see value: "[FINAL_RISK_SCORE]" in field: " GLOBAL_SCORE" in row: "1" in section name: "CDD Alerts"
#Home Page -> CDD Alerts Tab -> CDD Risk Pop up
    When I click popup with hint: "CDD Risk", in row: "1" in field " CDD_RISK_POPUP" in section name: "CDD Alerts"
    Then I see value: "[FINAL_RISK_SCORE]" in field: "pairRight fieldspan_DNB_AML_HMPG_CDDRisk_RiskScore" in popup section
    When I click icon button with hint: "Close" in popup section
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
#  CDD Alert Page -> CDD Score History & Score Contributions
    And I click on tab with label: "CDD Score History"
    Then I see value: "[FINAL_RISK_SCORE]" in field: "cell_CDD_CDDRiskScore" in row: "1" in section name: "CDD Score History"
    When I select Subjects tab in Assemble and View Alert Information menu and go to: "Customers"
    And I click on link in row: "1" in field " CUSTOMER_NAME" in section name: "Customers"
    And I store value in field: "CUSTOMER_SOURCE_REF_ID" in section name: "Biographical Summary"
#    Customer Page -> Summary Tab -> CDD Risk pop up
    And I click icon button with hint: "CDD Risk"
    Then I see value: "[FINAL_RISK_SCORE]" in field: "pairRight fieldspan_EIM_CustomerCDDRiskRiskScore"
    When I click icon button with hint: "Close" in popup section
#    Customer Page > Alerts Tab -> All Alerts Sub Tab or Open CDD/KYC Alerts Sub Tab > Alerts Score column
    And I click element with label: "Alerts"
    Then I see value: "[FINAL_RISK_SCORE]" in field: " ALERT_SCORE" in row: "1" in section name: "All Alerts"
    When I click element with label: "Open CDD/KYC Alerts"
    Then I see value: "[FINAL_RISK_SCORE]" in field: " ALERT_SCORE" in row: "1" in section name: "Open CDD/KYC Alerts"
#    Customer Page -> CDD Risk Tab -> Risk Information & Score Contributions
    When I click element with label: "CDD Risk"
    Then I see value: "[FINAL_RISK_SCORE]" in field: "SCORE" in section id: "CDD_CustRiskHead"
    And I see value: "[FINAL_RISK_SCORE]" in field: "FINAL_RISK_SCORE" in section name: "Score Contributions"
#    Customer Page -> CDD Risk Tab -> Customer CDD Risk History
    And I see value: "[FINAL_RISK_SCORE]" in field: "cell_CDD_RiskScore" in row: "1" in section name: "Customer CDD Risk History"
#    Customer Page -> CDD Risk Tab -> Risk Score Analysis View
    When I click on link with text: "Risk Score Analysis"
    Then I see value: "[FINAL_RISK_SCORE]" in field: "cell_CDD_RiskScore_1" in row: "1" in section id: "CDD_CDDScoreHistoryLeft_listTable"
    And I see value: "[FINAL_RISK_SCORE]" in field: "pairRight fieldspan_CDD_Score " in section id: "DNB_CRR_RiskPillarsScoreListLeft"
    And I see value: "[FINAL_RISK_SCORE]" in field: "pairRight fieldspan_CDD_Score " in section id: "DNB_CRR_RiskPillarsScoreListRight"
#  Search Customer Score -> Result Page -> Customer Score column
    When I select menu option: "Back Office->Search Customer Score" to call screen
    And I enter value: "[CUSTOMER_SOURCE_REF_ID]" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_SOURCE_REF_ID" in row: "1" in section name: "Result"
    Then I see value: "[FINAL_RISK_SCORE]" in field: " CUSTOMER_SCORE" in row: "1" in section name: "Result"
#  Search Customer Score (after clicking on customer id) -> CDD Score History & Score Contributions
    When I click on link in row: "1" in field "CUSTOMER_SOURCE_REF_ID" in section name: "Result"
    Then I see value: "[FINAL_RISK_SCORE]" in field: "cell_DNB_CDD_CDDRiskScore_OnSearchCustScore" in row: "1" in section name: "CDD Score History"
    And I see value: "[FINAL_RISK_SCORE]" in field: "FINAL_RISK_SCORE" in section name: "Score Contributions"
    When I run test for following jira stories: "DNBPLATMIG-3170,DNBPLATMIG-2219"
    And I go to Customer with id: "[CUSTOMER_SOURCE_REF_ID]"
    Then I see value: "[CUSTOMER_SOURCE_REF_ID]" in field: "pairRight fieldspan_EIM_BioSummary_CustRefId"
    #Subjects-> Check CUSTOMER_SOURCE_REF_ID
    When I run test for following jira stories: "DNBPLATMIG-3101"
    And I click element with label: "Subjects"
    And I enter value: "[CUSTOMER_SOURCE_REF_ID]" to filter field: "ID"
    Then I see value: "[CUSTOMER_SOURCE_REF_ID]" in field: "CUSTOMER_SOURCE_REF_ID" in row: "1" in section name: "Customers"
    When I clear step specific jiras
    And I logout from application