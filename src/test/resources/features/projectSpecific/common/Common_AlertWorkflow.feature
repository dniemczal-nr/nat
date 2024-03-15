@all
@common
@P1
@Alerts_Workflows
Feature: [AML][P1] Common - Alerts workflows

  Background:
    Given I open environment

  ########## Test Case 1 ##########
  @DNBPLATMIG-1702
  Scenario: [DNBPLATMIG-1702] Controller can see Assign and Assign to Me buttons
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I change user: "dnb_norwegian_aml_controller" settings if there is force change password screen
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    Then I see icon button with hint: "Assign"
    Then I see icon button with hint: "Assign To Me"
    And I logout from application

########## Test Case 2 ##########
  @DNBPLATMIG-1702
  Scenario Outline: [DNBPLATMIG-1702] Controller can see Assign and Assign to Me buttons - Creating Alert
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I create new Alert with alertDescription: "For Mass Close", type: "<type>", organizationUnit: "Norway Eiendom", score: "99"
    And I logout from application

    Examples:
      | type         |
      | AML - Manual |

  @DNBPLATMIG-1702
  Scenario Outline: [DNBPLATMIG-1702] Controller can use Mass Close button - AML
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<type>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Triage" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I wait for end of the processing
    Then I see icon button with hint: "Mass Close"
    When I click on select check box in row: "1" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_AML_MassCloseAlertDNB_AllAlerts_MassCLoseAlert0_spanicon"
    And I wait here for: "5" seconds
    And I click element by id: "DNB_AML_AllAlerts_MassClosePopUpDNB_AML_MassClose_SaveMassAction10_spanicon"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

    Examples:
      | type         |
      | AML - Manual |

########## Test Case 3 and 4 ##########
  @DNBPLATMIG-1702
  Scenario Outline: [DNBPLATMIG-1702] Controller can use Mass Close button - CDD and ODD
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<value>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I see icon button with hint: "Mass Close"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I hove over icon element with id: "EIM_AlertsSearchResultsDNB_AllAlerts_MassCLoseAlert11_dd_icon"
    And I click element by id: "EIM_AlertsSearchResultsDNB_ODD_MassCloseAlertDNB_AllAlerts_MassCLoseAlert3_spanicon"
    And I wait here for: "5" seconds
    And I click element by id: "DNB_ODD_AllAlerts_MassClosePopUpDNB_ODD_MassClose_SaveMassAction10_spanicon"
    And I see message with text: "<message>"
    And I logout from application

    Examples:
      | value                     | message                                                   |
      | CDD - Customer Acceptance | RN5604 - You are able to Close alerts only in ODD domain. |
      | CDD - ODD                 | CFG-20009 - Workflow action completed.                    |

  @DNBPLATMIG-1702
  Scenario: [DNBPLATMIG-1702] Unlocking entities
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I logout from application

########## Test Case 5 ##########
  @DNBPLATMIG-1702
  Scenario: [DNBPLATMIG-1702] Controller can use Mass Close button - WLM
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    Then I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I see icon button with hint: "Mass Close"
    And I click on select check box in row: "1" in section name: "Matching Alerts"
    And I click arrow icon button with hint: "Mass Close" and choose text link: "WLM - Close"
    And I select value: "Duplicate Alert" from dropdown list with name: "REASON_CODE" in popup section
    And I enter value: "Test" to text field: "COMMENT" in popup section
    And I click element by id: "DNB_WLM_AllAlerts_MassClosePopUpDNB_WLM_MassClose_SaveMassAction10_spanicon"
    And I see success containing message: "CFG-20009 - Workflow action completed."
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select tab: "Audit" in Assemble and View Alert Information menu
    And I select value: "Mass Close" from dropdown list with name: "DNB_ACTION_ALERT"
    And I click button with label: "Search"
    And I see value: "Mass Close" in field: "cell_EIM_AuditAction" in row: "1" in section name: "Audit Log"
    And I logout from application

  @DNBPLATMIG-1762
  Scenario: [DNBPLATMIG-1762] Alert automatically assigned to the last user (Norwegian Controller)
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom", score: "99"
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
    And I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Reopen"
    And I click button with label: "Save"
    Then I see value: "aml controller" in field: "pairRight fieldspan_AML__AssignedTo"
    And I logout from application

  @DNBPLATMIG-1702
  Scenario: [DNBPLATMIG-1702] Unlocking entities
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I logout from application

  @DNBPLATMIG-1762
  @DNBPLATMIG-3147
  Scenario:[AC S3][DNBPLATMIG-1762][DNBPLATMIG-3147] Alert automatically assigned to the last user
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
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click WLM Key Action button with label: "Assign To Me"
    And I run test for following jira stories: "DNBPLATMIG-3147"
    And I click WLM Key Action button with label: "Close"
    And I clear text field: "COMMENT"
    And I click button with label: "Save"
    Then I see warning containing message: "Comment is mandatory."
    When I enter value: "Test123" to text field: "COMMENT"
    And I click button with label: "Save"
    And I clear step specific jiras
    And I logout from application
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Reopen"
    And I click button with label: "Save"
    And I click on tab with label: "Alert Management"
    Then I see value: "admin lastname" in field: "pairRight fieldspan_WLM_assignedToName"
    And I logout from application

  @DNBPLATMIG-3073
    @DNBPLATMIG-3147
  Scenario Outline: [AC S2][AC S3][DNBPLATMIG-3073][DNBPLATMIG-3147] Change of WLM and WLM- Employee reason codes
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    And I go to any active Alert with status: "New", type: "<domain>" and with main customer name: "* "
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Alert ready for treatment | REASON_CODE         |
      | Other                     | REASON_CODE         |
      | Re-assign in absence      | REASON_CODE         |
    When I click button with label: "Save"
    And I click WLM Key Action button with label: "Close"
    Then I see following values in dropdown field
      | VALUE                        | DROPDOWN FIELD NAME |
      | Closed Without Investigation | REASON_CODE         |
      | Duplicate Alert              | REASON_CODE         |
      | Erroneous Alert              | REASON_CODE         |
    When I click button with label: "Save"
    Then I see warning containing message: "Comment is mandatory."
    When I enter value: "Test123" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see success containing message: "Workflow action completed."
    When I clear step specific jiras
    And I click WLM Key Action button with label: "Reopen"
    Then I see following values in dropdown field
      | VALUE                  | DROPDOWN FIELD NAME |
      | Justification Received | REASON_CODE         |
      | Other                  | REASON_CODE         |
      | Received Information   | REASON_CODE         |
    When I enter value: "Close Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click WLM Key Action button with label: "Request For Information"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | Investigation in Progress | REASON_CODE         |
    When I click button with label: "Save"
    And I run test for following jira stories: "DNBPLATMIG-3147"
    And I click WLM Key Action button with label: "Information Received"
    Then I see following values in dropdown field
      | VALUE                                | DROPDOWN FIELD NAME |
      | Further Information Received from BU | REASON_CODE         |
    When I click button with label: "Save"
    Then I see warning containing message: "Comment is mandatory."
    When I enter value: "Test123" to text field: "COMMENT"
    And I click button with label: "Save"
    Then I see success containing message: "Workflow action completed."
    And I logout from application

    Examples:
      | domain                |
      | WLM - Sanctions & PEP |
      | WLM - Employee        |