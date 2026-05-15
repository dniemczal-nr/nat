#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-922" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-922
@aml_regression
@aml_regression_set_01
@jc_testing
@full_regression

Feature: [VMNRUPGRX-922] - WFA AML SA - Alert :  Verify "Assign" is available for selected Active Status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify action "Assign" at Alert with "New" status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Created Between/From | 01/01/2015                |
      | Type/Sub-Type        | AML - Suspicious Activity |
      | Active/Inactive      | Active                    |
      | Status               | New                       |
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    And I will remember First Available Alert Id on All Alerts Page
    And I select first not locked Alert checkbox on All Alerts Page
    And I assign alert to user "VM LPE Senior Investigator Test" from user group "eu-aml-lpe-fc-ops-senior-investigator" using Mass Action Assign on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I wait here for: "2" seconds
    #And I select the first not locked alert on All Alerts Page
    And I wait here for: "3" seconds
    And I click on element with XPath: "//a[contains(@id,'Audit') or contains(normalize-space(.),'Audit')]"
    And I wait here for: "5" seconds
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    #And I click on element with XPath: "//span[normalize-space()='Audit']"
    #And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    #And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value                |
      | Action | Assign (Mass Action) |

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify action "Assign" at Alert with "Triage" status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Created Between/From | 01/01/2015                |
      | Type/Sub-Type        | AML - Suspicious Activity |
      | Active/Inactive      | Active                    |
      | Status               | Triage                    |
    And I wait for end of the processing
    And I will remember First Available Alert Id on All Alerts Page
    #And I select first not locked Alert checkbox on All Alerts Page
    And I see section with name: "Matching Alerts"
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    And I click on element with XPath: "(//table[@id='VMEIM_AlertsSearchResults_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"
    And I assign alert to user "VM LPE Senior Investigator Test" from user group "eu-aml-lpe-fc-ops-senior-investigator" using Mass Action Assign on All Alerts Page
    And I search remembered Alert on All Alerts Page
    #And I select first not locked Alert checkbox on All Alerts Page
    And I wait here for: "2" seconds
    #And I select the first not locked alert on All Alerts Page
    And I click on element with XPath: "(//table[@id='VMEIM_AlertsSearchResults_interactiveListTable']//tbody/tr[not(.//td[contains(@class,'ROW_LOCK')]//img)]//td[contains(@class,'ALERT_IDENTIFIER')]/a)[1]"
    And I wait here for: "3" seconds
    And I click on element with XPath: "//a[contains(@id,'Audit') or contains(normalize-space(.),'Audit')]"
    And I wait here for: "5" seconds
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    #And I click on element with XPath: "//span[normalize-space()='Audit']"
    #And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    #And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value                |
      | Action | Assign (Mass Action) |

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify actio "Assign" at Alert with "Linked" status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Created Between/From | 01/01/2015                |
      | Type/Sub-Type        | AML - Suspicious Activity |
      | Active/Inactive      | Active                    |
      | Status               | Linked                    |
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    And I will remember First Available Alert Id on All Alerts Page
    And I select first not locked Alert checkbox on All Alerts Page
    And I click button with label: "Assign"
    Then I should see message: "WRN5028 - You can only mass assign AML / CDD / ODD alerts in a status of 'New', 'Triage', 'Under Investigation', 'Awaiting Internal Approval', 'Awaiting Information', 'Recommend to Standard', 'Awaiting External Approval', 'Accepted in Progress', 'Rejected in Progress'."

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify action "Assign" at Alert with "Linked-DAML Declined" status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Created Between/From | 01/01/2015                |
      | Type/Sub-Type        | AML - Suspicious Activity |
      | Active/Inactive      | Active                    |
      | Status               | Linked-DAML Declined      |
    And I will remember First Available Alert Id on All Alerts Page
    And I select first not locked Alert checkbox on All Alerts Page
    And I click button with label: "Assign"
    Then I should see message: "WRN5028 - You can only mass assign AML / CDD / ODD alerts in a status of 'New', 'Triage', 'Under Investigation', 'Awaiting Internal Approval', 'Awaiting Information', 'Recommend to Standard', 'Awaiting External Approval', 'Accepted in Progress', 'Rejected in Progress'."

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |

  Scenario Outline: Verify action "Assign" at Alert with "Linked-Moratorium" status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Created Between/From | 01/01/2015                |
      | Type/Sub-Type        | AML - Suspicious Activity |
      | Active/Inactive      | Active                    |
      | Status               | Linked-Moratorium         |
    And I will remember First Available Alert Id on All Alerts Page
    And I select first not locked Alert checkbox on All Alerts Page
    And I click button with label: "Assign"
    Then I should see message: "WRN5028 - You can only mass assign AML / CDD / ODD alerts in a status of 'New', 'Triage', 'Under Investigation', 'Awaiting Internal Approval', 'Awaiting Information', 'Recommend to Standard', 'Awaiting External Approval', 'Accepted in Progress', 'Rejected in Progress'."

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
