@all
@screen
@P2
@CDD_ODD_AlertDetails
Feature: [CDD_ODD][P2] CDD_ODD - Alert Details

  Background:
    Given I open environment

  @DNBPLATMIG-1285
  @DNBPLATMIG-2734
  Scenario: [AC S3][DNBPLATMIG-1285][DNBPLATMIG-2734] I check sections: BO Relationships and UID
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I click on tab with label: "CDD Alerts"
    And I enter value: "PATRICK CHINAMASA" to filter field: "Customer Name"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    When I run test for following jira stories: "DNBPLATMIG-1820,DNBPLATMIG-1909"
    And I do not see button with label: "Change Risk"
    And I clear step specific jiras
    And I see section with name: "BO Relationships"
    When I run test for following jira stories: "DNBPLATMIG-2734"
    Then I do not see tab with label: "Active CDD/KYC Alerts"
    And I clear step specific jiras
    Then I logout from application


#  @DNBPLATMIG-34
#  Scenario: Check all new details in CDD_ODD Alerts
#    #When I log into application by login: "dnb_aml_analyst" and password: "Password1" - User broken for now
#    When I log into application by login: "admin" and password: "password"
#    And I click on tab with label: "ODD Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "ODD Alerts"
#    When I run test for following jira stories: "DNBPLATMIG-1657"
#    And I see any value in field: "cell_CDD_ScoreTimeStamp" in row: "1" in section: "CDD Score History"
#    Then I clear step specific jiras
#    When I run test for following jira stories: "DNBPLATMIG-1279"
#    And I see following columns in section
#      | COLUMN NAME   | SECTION NAME      |
#      | Contributions | CDD Score History |
#      | Linked Alert  | CDD Score History |
#    And I store value in field: "cell_CDD_CDDRiskScore" in row: "1" in section name: "CDD Score History"
#    And I click on link in row: "1" in field "cell_DNB_CDD_ContibutionsLink" in section name: "CDD Score History"
#    Then I see value: "[cell_CDD_CDDRiskScore]" in field: "FINAL_RISK_SCORE"
#    When I run test for following jira stories: "DNBPLATMIG-1710,DNBPLATMIG-1709,DNBPLATMIG-1659,DNBPLATMIG-1379,DNBPLATMIG-1571,DNBPLATMIG-1618"
#    And I see following values in table
#      | VALUE        | FIELD NAME              | ROW NUMBER |
#      | Override     | cell_DNB_CDD_PillarName | 1          |
#      | Geography    | cell_DNB_CDD_PillarName | 2          |
#      | Customer     | cell_DNB_CDD_PillarName | 3          |
#      | Channel      | cell_DNB_CDD_PillarName | 4          |
#      | Product      | cell_DNB_CDD_PillarName | 5          |
#    And I click first link in field id: "cell_DNB_CDDScoreHistory_LinkedAlert_Navigation"
#    And I store value in field: "cell_DNB_CDDScoreHistory_LinkedAlert_Navigation"
#    And I click on tab with label: "All Alerts"
#    And I see at least: "1" rows in section name: "All Alerts"
#    And I logout from application
#    Then I am on login page

  @DNBPLATMIG-1281
    @DNBPLATMIG-3125
    @DNBPLATMIG-3202
  Scenario: [AC S1][DNBPLATMIG-1281][DNBPLATMIG-3125][DNBPLATMIG-3202] CDD Alert - SAR count (Reported)
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I go to Customer with id: "999999"
    Then I see value: "Denmark SME" in field: "pairRight fieldspan_EIM_BioSummary_orgUnit"
#    And I click element with label: "Alerts"
#    And I see at least: "1" rows in section: "All Alerts"
#    And I enter value: "CDD - Customer Acceptance" to filter field: "Type/Sub-Type"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
#    And I click AML Key Action button with label: "Assign To Me"
#    And I click AML Key Action button with label: "Link To New Case"
#    And I enter value: "Test" to text field: "<string>"
    When I run test for following jira stories: "DNBPLATMIG-3005"
    And I click arrow icon button with hint: "Create a new AML case on Customer" and choose text link: "AML - Manual"
    Then I see case status: "Under Investigation"
    When I clear step specific jiras
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I click AML Key Action button with label: "Report to Regulator"
    And I click button with label: "Save"
    Then I see case status: "Reported"
    When I store value in field: "CASE_NAME"
    And I go to Customer with id: "999999"
    And I enter value: "Reported" to filter field: "Status"
    Then I see value: "Reported" in field: " STATUS_RESOURCE_KEY" in row: "1" in section name: "Cases"
    When I click on tab with label: "CDD Risk"
    And I run test for following jira stories: "DNBPLATMIG-2752,DNBPLATMIG-3125"
    And I check override risk level column
    And I store value in field: "cell_DNB_CDD_InitialPillarScore" in row: "1" in section id: "DNB_CDDScoreContributionListNoOvr_listTable"
    Then I see value: "[cell_DNB_CDD_InitialPillarScore]" in field: "cell_DNB_CDD_WeightedScore" in row: "1" in section id: "DNB_CDDScoreContributionListNoOvr_listTable"
    When I clear step specific jiras
    And I run test for following jira stories: "DNBPLATMIG-3202"
    And I click button with label: "Rescore"
    And I enter value: "Test" to text field: "COMMENTS" in popup section
    And I click button with label: "Submit" in popup section
    And I wait and refresh after rescore
    Then I see value: "Test" in field: "cell_CDD_Comment" in row: "1" in section name: "Customer CDD Risk History"
    When I click on link in row: "1" in field "cell_CDD_ContibutionsLink" in section name: "Customer CDD Risk History"
    And I clear step specific jiras
    And I click on tab with part of label: "Override"
    Then I see part of value: "SC021 AML SAR Branches" in field: "cell_CDD_ContributionCheckName_1" in row: "1" in section: "DNB_CDD_PillarOvrDetails_listTable"
    And I see part of value: "Total number of SARs reported for this customer = 1." in field: "cell_CDD_ContributionInfo_1" in row: "1" in section: "DNB_CDD_PillarOvrDetails_listTable"
#    And I click element with label: "Alerts"
#    And I see at least: "1" rows in section: "All Alerts"
#    And I enter value: "CDD - Customer Acceptance" to filter field: "Type/Sub-Type"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
#    And I see value: "1" in field: "SAR_TOTAL"
    And I logout from application

#  @DNBPLATMIG-1281
#  @DNBPLATMIG-3125
#  Scenario: [AC S1] CDD Alert - SAR count (Altinn)
#    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
#    And I go to Customer with id: "0101075023A"
#    And I see value: "Norway PB" in field: "ORGUNIT"
#    And I click arrow icon button with hint: "Create a new AML case on Customer" and choose text link: "AML - Suspicious Activity"
#    And I see case status: "Under Investigation"
#    And I click button with label: "Change Reported By"
#    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
#    And I enter value: "123" to text field: "DNB_REPORTING_BRANCH"
#    And I click button with label: "Save"
#    And I enter value: "Test" to text field: "CASE_NARRATIVE"
#    And I click button with label: "Save"
#    And I create Altinn Report with caseReasons: "Annet"
#    And I Submit to Altinn
#    And I go to Customer with id: "0101075023A"
#    And I click on tab with label: "CDD Risk"
#    When I run test for following jira stories: "DNBPLATMIG-2752,DNBPLATMIG-3125"
#    And I check override risk level column
#    And I clear step specific jiras
#    And I click button with label: "Rescore"
#    And I enter value: "Test" to text field: "COMMENTS" in popup section
#    And I click button with label: "Submit" in popup section
#    And I wait and refresh after rescore
#    And I see value: "Test" in field: "cell_CDD_Comment" in row: "1" in section name: "Customer CDD Risk History"
#    And I click on link in row: "1" in field "cell_CDD_ContibutionsLink" in section name: "Customer CDD Risk History"
#    And I click on tab with part of label: "Override"
#    And I see part of value: "SC001 AML SAR" in field: "cell_CDD_ContributionCheckName_1" in row: "1" in section: "DNB_CDD_PillarOvrDetails_listTable"
#    And I see part of value: "<string>" in field: "<string>" in row: "<string>" in section: "<string>"
#    And I see value: "Total number of SARs reported in Norway for this customer: 1" in field: "cell_CDD_ContributionInfo_1" in row: "1" in section id: "DNB_CDD_PillarOvrDetails_listTable"
#    And I click element with label: "Alerts"
#    And I see at least: "1" rows in section: "All Alerts"
#    And I enter value: "CDD - Customer Acceptance" to filter field: "Type/Sub-Type"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
#    And I see value: "1" in field: "SAR_TOTAL"
#    And I logout from application
#    Then I am on login page


  @DNBPLATMIG-2213
  Scenario: [DNBPLATMIG-2213] Check pop up when clicked on Rescore
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Back Office->Search Customer Score" to call screen
    And I enter value: "%0%" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field " CUSTOMER_SOURCE_REF_ID" in section name: "Result"
    And I click button with label: "Rescore"
    And I click button with label: "Cancel"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click button with label: "Rescore"
    And I click element by id: "cancel_spanicon"
    Then I select menu option: "Back Office->Subjects->Customers" to call screen
    And I click button with label: "Clear"
    And I enter value: "%A%" to text field: "CUSTOMER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section name: "Matching Customers"
    And I click on tab with label: "CDD Risk"
    And I click button with label: "Rescore"
    And I click element by id: "cancel_spanicon"
    And I logout from application

  @DNBPLATMIG-3077
    @DNBPLATMIG-3114
    @DNBPLATMIG-3147
  Scenario: [AC S1][AC S2][AC S3][DNBPLATMIG-3077][DNBPLATMIG-3114][DNBPLATMIG-3147] Comment in request for information and information received is missing from audit log in CDD alerts
    When I log into application by login: "admin" and password: "password"
    And I enter value: "New" to filter field: "Status"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    And I see that active workflow item has following status: "New"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Request For Information"
    When I run test for following jira stories: "DNBPLATMIG-3114"
    And I see value: "Investigation in Progress" in dropdown list with name: "REASON_CODE"
    And I clear step specific jiras
    And I enter value: "Request For Information Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click on tab with label: "Audit Log"
    And I see value: "Alert status changed to Request for Information, Comment Entered: Request For Information Comment" in field: "cell_EIM_AuditComment" in row: "1" in section name: "Audit Log"
    When I run test for following jira stories: "DNBPLATMIG-3147"
    And I click Key Action button with label: "Information Received"
    And I select value: "Further Information Received from BU" from dropdown list with name: "REASON_CODE"
    And I click button with label: "Save"
    Then I see warning containing message: "Comment is mandatory."
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I click on tab with label: "Audit Log"
    And I see value: "Alert status changed to Information Received, Comment Entered: Information Received Comment" in field: "cell_EIM_AuditComment" in row: "1" in section name: "Audit Log"
    And I logout from application