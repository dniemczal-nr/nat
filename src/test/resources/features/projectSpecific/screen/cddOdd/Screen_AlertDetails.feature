@all
@screen
@P2
@CDD_ODD_AlertDetails
Feature: [CDD_ODD][P2] Screen CDD ODD - Alert Details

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

  # Requirements changed by DNBPLATMIG-4828

  @DNBPLATMIG-1281
    @DNBPLATMIG-3125
    @DNBPLATMIG-3202
    @DNBPLATMIG-3005
    # Needed to the next scenario
  Scenario Outline: [AC S1][DNBPLATMIG-1281][DNBPLATMIG-3125][DNBPLATMIG-3202][DNBPLATMIG-3005] CDD Alert - SAR count (Reported) - Generating Case with status: Reported
    When I log into application by login: "dnb_ne_invest_control" and password: "Password1"
    And I go to Customer with id: "<custID>"
    Then I see value: "Denmark SME" in field: "pairRight fieldspan_EIM_BioSummary_orgUnit"
    When I click arrow icon button with hint: "Create a new AML case on Customer" and choose text link: "AML - Manual "
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    And I click AML Key Action button with label: "Report to Regulator"
    And I click button with label: "Save"
    Then I see case status: "Reported"
    And I logout from application

    Examples:
      | custID |
      | 999999 |

  @DNBPLATMIG-1281
    @DNBPLATMIG-3125
    @DNBPLATMIG-3202
    @DNBPLATMIG-3005
  Scenario Outline: [AC S1][DNBPLATMIG-1281][DNBPLATMIG-3125][DNBPLATMIG-3202][DNBPLATMIG-3005] CDD Alert - SAR count (Reported) Validating case status and customer rescoring
    When I log into application by login: "dnb_ne_invest_control" and password: "Password1"
    And I go to Customer with id: "<custID>"
    And I enter value: "Reported" to filter field: "Status"
    Then I see value: "Reported" in field: " STATUS_RESOURCE_KEY" in row: "1" in section name: "Cases"
    When I click on tab with label: "CDD Risk"
    And I run rescore on current customer
    Then I wait and refresh after rescore, check value with name: "AT Comment"
    When I click on link in row: "1" in field "cell_CDD_ContibutionsLink" in section name: "Customer CDD Risk History"
    # Override
    And I click element by id: "DNB_CRR_PillarOvrDetailsWithCasesColumntab"
    Then I see value: "SC021 AML SAR Branches" in field: "cell_CDD_ContributionCheckName_1" in the table
    And I see value: "Total number of SARs reported for this customer = 1." in field: "cell_CDD_ContributionInfo_1" in the table
    And I logout from application

    Examples:
      | custID |
      | 999999 |

    # DNBPLATMIG-2213 - rescoring are performed in many tests and there are validation of popup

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