@all
@cdd_odd
@P2
@CDD_ODD_AlertDetails
Feature: [CDD_ODD][P2] CDD_ODD - Alert Details

  Background:
    Given I open environment

  @DNBPLATMIG-1285
  Scenario: I check sections: BO Relationships and UID
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I click on tab with label: "CDD Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
    When I run test for following jira stories: "DNBPLATMIG-1820,DNBPLATMIG-1909"
    And I do not see button with label: "Change Risk"
    And I clear step specific jiras
    And I see section with name: "BO Relationships"
    And I see tab with label: "UID"
    And I click on tab with label: "UID"
    And I see following columns in section
      | COLUMN NAME             | SECTION NAME |
      | UID                     | UID          |
      | Count of matches in UID | UID          |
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
  Scenario: CDD Alert - SAR count
    When I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I go to Customer with id: "17901060000"
    And I click arrow icon button with hint: "Create a new AML case on Customer" and choose text link: "AML - Suspicious Activity"
    And I see alert status: "Under Investigation"
    And I click Key Action button with label: "Report to Regulator"
    And I click button with label: "Save"
    And I see alert status: "Reported"
    And I store value in field: "CASE_NAME"
    And I go to Customer with id: "17901060000"
    And I enter value: "[CASE_NAME]" to filter field: "Name"
    Then I see value: "Reported" in row: "1" in field with header: "Status" in section name: "Cases"
    And I click on tab with label: "CDD Risk"
    When I run test for following jira stories: "DNBPLATMIG-2752"
    And I check override risk level column
    And I clear step specific jiras
    And I click button with label: "Rescore"
    And I enter value: "Test" to text field: "COMMENTS" in popup section
    And I click button with label: "Submit" in popup section
    And I wait and refresh after rescore
    Then I see value: "Test" in row: "1" in field with header: "Comment" in section name: "Customer CDD Risk History"
    And I click on link in row: "1" in field "cell_CDD_ContibutionsLink" in section name: "Customer CDD Risk History"
    And I click on tab with part of label: "Override"
    And I see part of value: "SC021 AML SAR Branches" in field: "cell_CDD_ContributionCheckName_1" in row: "1" in section: "Override (X)"
    And I see part of value: "SARs reported for this foriegn customer: Total = 1." in field: "cell_CDD_ContributionInfo_1" in row: "1" in section: "Override (X)"
    And I click on tab with label: "Alerts"
    And I see at least: "1" rows in section: "All Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I see value: "1" in field: "SAR_TOTAL"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2213
  Scenario: Chck pop up when clicked on Rescore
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
    Then I am on login page
