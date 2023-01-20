#mvn clean verify -Dcucumber.filter.tags="@PRO_238_Adverse_Media_Outcome_HT_NT_RLVNT_Activity_Updated_Audit_Log" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_238_Adverse_Media_Outcome_HT_NT_RLVNT_Activity_Updated_Audit_Log
@BHFSGEP-6486
@screenshot

Feature: Project Specific - 238 - Adverse media outcome "HT_NT_RLVNT" (Non-Relevant) activity updated in audit log

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Adverse media outcome "HT_NT_RLVNT" (Non-Relevant) activity updated in audit log
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "CDD Risk"
    When I click on link with text: "CDD Risk"
    Then I see text: "Adverse Media Risk" in: "cell_CDD_ContributionCheckName_1"
    When I click element by id: "back"
    Then I see link with text: "Alerts"
    When I click on link with text: "Alerts"
    And I clear field Alert Identifier
    And I clear and enter with alertid: "CDDRT%"
    Then I see link with text: "<cdd alert>"
    When I click on link with text: "<cdd alert>"
    And I click on link with text: "Adverse Media Hits"
    Then I see link with title: "Update Adverse Media Investigation Outcome"
    And I see value: "ID" in field: "DataTables_sort_wrapper"
    And I see value: "Name" in field: "DataTables_sort_wrapper"
    And I see value: "CDD Risk" in field: "DataTables_sort_wrapper"
    And I see value: "Adverse Media Outcome" in field: "DataTables_sort_wrapper"
    And I see value: "Main Customer?" in field: "DataTables_sort_wrapper"
    And I see value: "<connected customer>" in cell: "3" in row: "1" in section id: "CDDBHFS_CustomerAlerts_AdverseMediaHits_interactiveListTable_wrapper"
    And I see value: "No" in cell: "8" in row: "1" in section id: "CDDBHFS_CustomerAlerts_AdverseMediaHits_interactiveListTable_wrapper"
    And I see value: "<Main customer>" in cell: "3" in row: "2" in section id: "CDDBHFS_CustomerAlerts_AdverseMediaHits_interactiveListTable_wrapper"
    And I see value: "Yes" in cell: "8" in row: "2" in section id: "CDDBHFS_CustomerAlerts_AdverseMediaHits_interactiveListTable_wrapper"
    When I click on select check box in row: "1" in table id: "CDDBHFS_CustomerAlerts_AdverseMediaHits_interactiveListTable"
    And I click on select check box in row: "2" in table id: "CDDBHFS_CustomerAlerts_AdverseMediaHits_interactiveListTable"
    And I click element by id: "CDDBHFS_CustomerAlerts_AdverseMediaHitsCDDBHFS__UpdateAdverseMediaInvestigationOutcome1"
    And I select value: "Not Relevant" from dropdown list with name: "ADV_MEDIA"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click on link with text: "Adverse Media Hits"
    Then I see value: "Not Relevant" in cell: "7" in row: "1" in section id: "CDDBHFS_CustomerAlerts_AdverseMediaHits_interactiveListTable_wrapper"
    When I click icon button with hint: "Alert Audit Log"

    Examples:
      | user  | id                         | cdd alert           | connected customer        | Main customer              |
      | admin | Main-BHFS-RT-6486-QA-C-001 | CDDRT20220202464016 | CP-BHFS-RT-CP-6486-QA-001 | Main-BHFS-RT-6486-QA-C-001 |



