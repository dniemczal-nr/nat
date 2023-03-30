#mvn clean verify -Dcucumber.filter.tags="@PRO_282_Relevant_Hits_score_Over_Written_Subsequent_Search_Resulting_In_No_Hits" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_282_Relevant_Hits_score_Over_Written_Subsequent_Search_Resulting_In_No_Hits
@BHFSGEP-7222
@BHFSGEP-7224
@screenshot

Feature: Project Specific - 282 - Outcome: Not Relevant -> Customer has No hits again -> risk factor stays as Not Relevant

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Outcome: Not Relevant -> Customer has No hits again -> risk factor stays as Not Relevant
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Alerts"
    When I click on link with text: "Alerts"
    And I clear field Alert Identifier
    And I clear and enter with alertid: "CDD%"
    And I select the first available alert on All Alerts Page
    And I click on link with text: "Adverse Media Hits"
    Then I see link with title: "Update Adverse Media Investigation Outcome"
    And I see value: "ID" in field: "DataTables_sort_wrapper"
    And I see value: "Name" in field: "DataTables_sort_wrapper"
    And I see value: "CDD Risk" in field: "DataTables_sort_wrapper"
    And I see value: "Adverse Media Outcome" in field: "DataTables_sort_wrapper"
    And I see value: "Main Customer?" in field: "DataTables_sort_wrapper"
    When I click on select check box in row: "1" in table id: "CDDBHFS_CustomerAlerts_AdverseMediaHits_interactiveListTable"
    And I click element by id: "CDDBHFS_CustomerAlerts_AdverseMediaHitsCDDBHFS__UpdateAdverseMediaInvestigationOutcome1"
    And I select value: "<ADV_MEDIA>" from dropdown list with name: "ADV_MEDIA"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    When I click icon button with hint: "Alert Audit Log"

    Examples:
      | user  | id                     | ADV_MEDIA    |
      | admin | BAE_QA_CUST_6969_00052 | Not Relevant |
      | admin | BAE_QA_CUST_6969_00051 | Relevant     |