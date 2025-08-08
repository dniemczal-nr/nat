#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3799" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3799
@aml_regression
@full_regression

Feature: [VMNRUPGRX-3799] - Command and Control AML Alert Report Elements

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify existence of elements at Command and Control Report Builder
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I select value: "AML" from dropdown list with name: "CHANNEL_ID"
    And I select value: "Alerts" from dropdown list with name: "DATASOURCE_ID"
    And I select value: "AML Alerts" from dropdown list with name: "CATEGORY_ID"
    And I select value: "Customer Segmentation" from dropdown list with name: "DIMENSION_ID"
    And I select value: "Count of Alerts" from dropdown list with name: "METRIC_ID"
    And I select value: "Original Score" from dropdown list with name: "SERIES_ID"
    And I click button with label: "Plot"
    And I click element by id: "sys_cc_report_detailed_view_sectiontab"
    Then I see only following values in dropdown field
      | VALUE       | DROPDOWN FIELD NAME |
      | Alerts      | DATASOURCE_ID       |
      | Cases       | DATASOURCE_ID       |
      | Disclosures | DATASOURCE_ID       |
    And I see only following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | AML Alerts                        | CATEGORY_ID         |
      | AML Alerts Closed Within 30 Days  | CATEGORY_ID         |
      | AML Closed Alerts - last 6 months | CATEGORY_ID         |
      | AML closed Alerts                 | CATEGORY_ID         |
      | Active AML Alerts                 | CATEGORY_ID         |
      | Manual AML alerts                 | CATEGORY_ID         |
      | NCA Disclosed Alerts              | CATEGORY_ID         |
    And I see only following values in dropdown field
      | VALUE                 | DROPDOWN FIELD NAME |
      | Alert Age             | DIMENSION_ID        |
      | Alert Date            | DIMENSION_ID        |
      | Alert Priority        | DIMENSION_ID        |
      | Alert Source          | DIMENSION_ID        |
      | Alert Status          | DIMENSION_ID        |
      | Assigned By           | DIMENSION_ID        |
      | Assigned To           | DIMENSION_ID        |
      | Branch Name           | DIMENSION_ID        |
      | Created By            | DIMENSION_ID        |
      | Customer Segmentation | DIMENSION_ID        |
      | DS Rule Name          | DIMENSION_ID        |
      | Orgunit               | DIMENSION_ID        |
      | Original Score        | DIMENSION_ID        |
      | Product Type          | DIMENSION_ID        |
      | Status Timestamp      | DIMENSION_ID        |
      | Time                  | DIMENSION_ID        |
    And I see only following values in dropdown field
      | VALUE           | DROPDOWN FIELD NAME |
      | Count of Alerts | METRIC_ID           |
    And I see only following values in dropdown field
      | VALUE          | DROPDOWN FIELD NAME |
      | Alert Age      | SERIES_ID           |
      | Alert Priority | SERIES_ID           |
      | Alert Source   | SERIES_ID           |
      | Alert Status   | SERIES_ID           |
      | Assigned By    | SERIES_ID           |
      | Assigned To    | SERIES_ID           |
      | Created By     | SERIES_ID           |
      | DS Rule Name   | SERIES_ID           |
      | Orgunit        | SERIES_ID           |
      | Original Score | SERIES_ID           |
    And I get table with name "sys_cc_report_detailed_view_section_listTable" and check if provided columns exists
      | Alert Identifier |
      | Alert Date       |
      | Alert Type       |
      | Sub Type         |
      | Orgunit          |
      | Alert Status     |
      | Last Updated     |
      | Assigned To      |
      | Assigned By      |
      | Created By       |
      | Alert Source     |
      | Original Score   |
      | Alert Priority   |
      | Alert Age        |
      | Due Timestamp    |

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
