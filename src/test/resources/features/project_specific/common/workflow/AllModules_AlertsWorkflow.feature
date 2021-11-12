@all
@common
@P1
@Alerts_Workflows
Feature: [AML][P1] All modules - Alerts workflows

  Background:
    Given I open environment

  ########## Test Case 1 ##########
  @DNBPLATMIG-1702
  Scenario: Controller can see Assign and Assign to Me buttons
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    Then I see icon button with hint: "Assign"
    Then I see icon button with hint: "Assign To Me"
    And I logout from application

########## Test Case 2 ##########
  @DNBPLATMIG-1702
  Scenario: Controller can use Mass Close button - AML

    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Triage" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I see icon button with hint: "Mass Close"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_AML_MassCloseAlertDNB_AllAlerts_MassCLoseAlert0_spanicon"
    And I wait here for: "5" seconds
    And I click element by id: "DNB_AML_AllAlerts_MassClosePopUpDNB_AML_MassClose_SaveMassAction10_spanicon"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

########## Test Case 3 ##########
  @DNBPLATMIG-1702
  Scenario: Controller can use Mass Close button - CDD

    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I see icon button with hint: "Mass Close"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_ODD_MassCloseAlertDNB_AllAlerts_MassCLoseAlert3_spanicon"
    And I wait here for: "5" seconds
    And I click element by id: "DNB_ODD_AllAlerts_MassClosePopUpDNB_ODD_MassClose_SaveMassAction10_spanicon"
    And I see warning containing message: "WRN5604 - You are able to Close alerts only in ODD domain."
    And I logout from application


########## Test Case 4 ##########
  @DNBPLATMIG-1702
  Scenario: Controller can use Mass Close button - ODD

    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I see icon button with hint: "Mass Close"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_ODD_MassCloseAlertDNB_AllAlerts_MassCLoseAlert3_spanicon"
    And I wait here for: "5" seconds
    And I click element by id: "DNB_ODD_AllAlerts_MassClosePopUpDNB_ODD_MassClose_SaveMassAction10_spanicon"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

########## Test Case 5 ##########
  @DNBPLATMIG-1702
  Scenario: Controller can use Mass Close button - WLM
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    When I enter value: "New" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Investigation" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I see icon button with hint: "Mass Close"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_WLM_MassCloseAlertDNB_AllAlerts_MassCLoseAlert5_spanicon"
    And I wait here for: "5" seconds
    And I click element by id: "DNB_WLM_AllAlerts_MassClosePopUpDNB_WLM_MassClose_SaveMassAction10_spanicon"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

  @DNBPLATMIG-1762
  Scenario: Alert automatically assigned to the last user (Norwegian Controller)
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "test", type: "AML - Susupicious Activity", organizationUnit: "Norway Eiendom", score: "99"
    And I store value in field: "ALERT_IDENTIFIER"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Close"
    And I select value: "Suspicious activity. Sent to AMLU for further investigation." from dropdown list with name: "REASON_CODE"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I logout from application
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I see value: "aml controller" in field: "ASSIGNED_TO"
    And I logout from application

  @DNBPLATMIG-1762
  Scenario: Alert automatically assigned to the last user
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Close"
    And I click button with label: "Save"
    And I logout from application
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I click on tab with label: "Alert Management"
    And I see value: "admin lastname" in field: "ASSIGNED_TO_NAME"
    And I logout from application
