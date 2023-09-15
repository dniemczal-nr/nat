@all
@screen
@P1
@WLMScreenHistoricalAlerts
Feature: [WLM][P2] WLM Screen

  Background:
    Given I open environment

  @DNBPLATMIG-3084
  Scenario Outline: [AC S1][DNBPLATMIG-3084] WLM Screen - Controller with WLMBatch permission is not able to view WLM Historical alerts
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->WLM Historical Alerts" to call screen
    And I click button with label: "Clear"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<orgUnit>" from dropdown list with name: "ORGUNIT_ID"
    And I click button with label: "Search"
    And I see value: "<orgUnit>" in field: "ORGUNIT_CODE" in row: "1" in section: "Matching WLM Alerts"
    And I logout from application

    Examples:
      | orgUnit    |
      | WLM Norway |

  @DNBPLATMIG-3097
  @DNBPLATMIG-3199
  @DNBPLATMIG-3280
  @DNBPLATMIG-3327
  Scenario: [AC S3][AC S4][DNBPLATMIG-3097][DNBPLATMIG-3199][DNBPLATMIG-3280][DNBPLATMIG-3327] Check WLM historical Alert screen
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->WLM Historical Alerts" to call screen
    And I click button with label: "Clear"
    And I enter value: "A190411593713" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I see at least: "1" rows in section name: "Matching WLM Alerts"
    When I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I run test for following jira stories: "DNBPLATMIG-3199,DNBPLATMIG-3327"
    And I click button with label: "Audit Log"
    Then I see at least: "1" rows in section: "Audit Log"
    When I clear step specific jiras
    When I select value: "Assign to me" from dropdown list with name: "ACTION_WLM_HISTORICAL"
    And I click button with label: "Search"
    Then I see value: "Assign to me" in field: "cell_DNB_EIM_65_AuditAction_2" in row: "1" in section name: "Audit Log"
    When I select menu option: "Group Work->WLM Historical Alerts" to call screen
    And I click button with label: "Clear"
    And I enter value: "A190411593716" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I click button with label: "Search"
    Then I see at least: "1" rows in section name: "Matching WLM Alerts"
    When I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I run test for following jira stories: "DNBPLATMIG-3199,DNBPLATMIG-3327"
    And I click button with label: "Audit Log"
    Then I see at least: "1" rows in section: "Audit Log"
    When I clear step specific jiras
    And I select value: "Disprove" from dropdown list with name: "ACTION_WLM_HISTORICAL"
    And I click button with label: "Search"
    Then I see value: "Disprove" in field: "cell_DNB_EIM_65_AuditAction_2" in row: "1" in section name: "Audit Log"
    When I click button with label: "Clear"
    And I select value: "Exclude" from dropdown list with name: "ACTION_WLM_HISTORICAL"
    And I click button with label: "Search"
    Then I see value: "Exclude" in field: "cell_DNB_EIM_65_AuditAction_2" in row: "1" in section name: "Audit Log"
    When I run test for following jira stories: "DNBPLATMIG-3280"
    Then I click icon button with hint: "Export to CSV"
    And I logout from application


  @DNBPLATMIG-3581
  Scenario: [AC S7][DNBPLATMIG-3581] Historical WLM alert search not working
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->WLM Historical Alerts" to call screen
    Then I do not see column with name: "Best Matches"
    # 1. Empty searching
    When I click button with label: "Clear"
    And I click button with label: "Search"
    Then I see warning containing message: "At least one of the: Alert ID, Created Between, Updated Between fields must be populated"
    # 2. 'Alert Identifier' field populated
    When I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I see any value in field: "ALERT_IDENTIFIER" in row: "1" in section: "DNB_WLM_Historical_AlertsSearchResults_Filter_1"
    #Updated Between From and To dates is exceeded
    When I clear text field: "ALERT_IDENTIFIER"
    And I enter value: "22/06/2021" to text field: "LATEST_ACTION_TIMESTAMP_FROM"
    And I enter value: "23/06/2022" to text field: "LATEST_ACTION_TIMESTAMP_TO"
    And I click button with label: "Search"
    Then I see warning containing message: "The allowed difference of 1 year between Updated Between From and To dates is exceeded"
    When I clear text field: "LATEST_ACTION_TIMESTAMP_TO"
    And I enter value: "22/06/2021" to text field: "LATEST_ACTION_TIMESTAMP_FROM"
    And I click button with label: "Search"
    Then I see warning containing message: "The allowed difference of 1 year between Updated Between From and To dates is exceeded"
    When I clear text field: "LATEST_ACTION_TIMESTAMP_FROM"
    And I enter value: "23/06/2022" to text field: "LATEST_ACTION_TIMESTAMP_TO"
    And I click button with label: "Search"
    Then I see warning containing message: "The allowed difference of 1 year between Updated Between From and To dates is exceeded"
    When I select current date for field: "Last Updated Between From Calendar Control"
    And I select current date for field: "Last Updated Between To Calendar Control"
    And I click button with label: "Search"
    Then I do not see warning containing message: "The allowed difference of 1 year between Updated Between From and To dates is exceeded"
    When I enter value: "1/06/2018" to text field: "LATEST_ACTION_TIMESTAMP_FROM"
    And I enter value: "1/06/2019" to text field: "LATEST_ACTION_TIMESTAMP_TO"
    And I click button with label: "Search"
    Then I do not see warning containing message: "The allowed difference of 1 year between Updated Between From and To dates is exceeded"
    #Created Between From and To dates is exceeded
    When I click button with label: "Clear"
    And I enter value: "22/06/2018" to text field: "CREATION_TIMESTAMP_FROM"
    And I select current date for field: "Created Between To Calendar Control"
    And I click button with label: "Search"
    Then I see warning containing message: "The allowed difference of 1 year between Created Between From and To dates is exceeded"
    When I enter value: "22/06/2018" to text field: "CREATION_TIMESTAMP_FROM"
    And I clear text field: "CREATION_TIMESTAMP_TO"
    And I click button with label: "Search"
    Then I see warning containing message: "The allowed difference of 1 year between Created Between From and To dates is exceeded"
    When I enter value: "22/06/2018" to text field: "CREATION_TIMESTAMP_TO"
    And I clear text field: "CREATION_TIMESTAMP_FROM"
    And I click button with label: "Search"
    Then I see warning containing message: "The allowed difference of 1 year between Created Between From and To dates is exceeded"
    # Created Between date is not exceeded
    When I select current date for field: "Created Between From Calendar Control"
    And I clear text field: "CREATION_TIMESTAMP_TO"
    And I click button with label: "Search"
    Then I do not see warning containing message: "The allowed difference of 1 year between Created Between From and To dates is exceeded"
    When I select value: "TO_CHAR(CURRENT_DATE-1, 'DD/MM/YYYY')" from "DUAL" where "1=1"
    And I enter value: "[TO_CHAR(CURRENT_DATE-1, 'DD/MM/YYYY')]" to text field: "CREATION_TIMESTAMP_FROM"
    And I select current date for field: "Created Between To Calendar Control"
    And I click button with label: "Search"
    Then I do not see warning containing message: "The allowed difference of 1 year between Created Between From and To dates is exceeded"
    When I enter value: "01/06/2018" to text field: "CREATION_TIMESTAMP_FROM"
    And I enter value: "01/06/2019" to text field: "CREATION_TIMESTAMP_TO"
    And I click button with label: "Search"
    Then I do not see warning containing message: "The allowed difference of 1 year between Created Between From and To dates is exceeded"
    # Both last updated and created fields are populated
    When I enter value: "[TO_CHAR(CURRENT_DATE-1, 'DD/MM/YYYY')]" to text field: "LATEST_ACTION_TIMESTAMP_FROM"
    And I select current date for field: "Last Updated Between To Calendar Control"
    Then I do not see warning containing message: "The allowed difference of 1 year between"
    And I logout from application

