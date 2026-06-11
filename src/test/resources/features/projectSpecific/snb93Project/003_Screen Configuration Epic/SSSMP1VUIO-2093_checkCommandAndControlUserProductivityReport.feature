#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-2093 -Dheadless=false


@snb_apps_93
@SSSMP1VUIO-2093
@snb_apps_93_2.04.0
@snb_apps_93_003
@rt2

Feature: SSSMP1VUIO-2093-Verify User Productivity Command and Control Report

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Create and work alerts which can be used in User Productivity Command and Control Report
    When I send messages via SOAP API from files and return with "HIT"
      | <svnFile> |
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | W%           |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE       | DROPDOWN FIELD NAME |
      | <GroupName> | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "<GroupName2>" group on the Search EIM User Page
    And I assert that Alert status is "<Status>"
    Then I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | users                    | svnFile                          | DataSource         | Domain             | GroupName                             | Action             | GroupName2                          | Status               |
      | aml_investigator         | 2093_SOAP_BANKTRADE.xml          | BankTrade          | AML                | AML Investigator Group                | Request Reject     | AML Supervisor Group                | Reject Requested     |
      | payment_ops_investigator | 2093_SOAP_GENERICTRANSACTION.xml | GenericTransaction | Payment Operations | Payment Operations Investigator Group | Request Escalation | Payment Operations Supervisor Group | Escalation Requested |
      | compliance_investigator  | 2093_SOAP_GENERICTRANSACTION.xml | GenericTransaction | Compliance         | Compliance Investigator Group         | Request Release    | Compliance Supervisor Group         | Release Requested    |
      | aml_investigator         | 2093_SOAP_MONEYGRAM.xml          | MoneyGram          | AML                | AML Investigator Group                | Request Reject     | AML Supervisor Group                | Reject Requested     |
      | payment_ops_investigator | 2093_SOAP_QUICKPAY.xml           | QuickPay           | Payment Operations | Payment Operations Investigator Group | Request Escalation | Payment Operations Supervisor Group | Escalation Requested |
      | aml_investigator         | 2093_SOAP_SARIEMX.xml            | SarieMX            | AML                | AML Investigator Group                | Request Reject     | AML Supervisor Group                | Reject Requested     |
      | aml_investigator         | 2093_SOAP_NEOINDONESIA.xml       | NeoIndonesia       | AML                | AML Investigator Group                | Request Reject     | AML Supervisor Group                | Reject Requested     |
      | ssu_investigator         | 2093_SOAP_NEOINDONESIA.xml       | NeoIndonesia       | SSU                | SSU Investigator Group                | Request Release    | SSU Supervisor Group                | Release Requested    |
      | compliance_investigator  | 2093_SOAP_NEOINDONESIA.xml       | NeoIndonesia       | Compliance         | Compliance Investigator Group         | Request Reject     | Compliance Supervisor Group         | Reject Requested     |
      | aml_investigator         | 2093_SOAP_SARIEMT.xml            | SARIE              | AML                | AML Investigator Group                | Request Release    | AML Supervisor Group                | Release Requested    |

  Scenario Outline: Create and work PreScreening alerts which can be used in User Productivity Command and Control Report
    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
      | <svnFile> |
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | 01/05/2009   |
      | Alert ID        | W%           |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | <DataSource> |
    And I filter results by "Type/Sub-Type" column with "<Domain>" value
    And I filter results by "Status" column with "New" value
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I wait for end of the processing
    And I select key action type: "Assign"
    And I see following values in dropdown field
      | VALUE       | DROPDOWN FIELD NAME |
      | <GroupName> | GROUP_ID            |
    And I search and select for "%<Domain>%" user in "<GroupName>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I assert that Alert status is "Under Investigation"
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I select key action type: "<Action>"
    And I add and save comment on the Reason and Comment page staying on the current Alert
    And I search and select for "%System%" user in "<GroupName2>" group on the Search EIM User Page
    And I assert that Alert status is "<Status>"
    Then I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | users            | svnFile                    | DataSource   | Domain | GroupName              | Action          | GroupName2           | Status            |
      | aml_investigator | 2093_SOAP_PRESCREENING.xml | PreScreening | AML    | AML Investigator Group | Request Release | AML Supervisor Group | Release Requested |


  Scenario Outline: Verify if payment_ops_supervisor can view User Productivity Command and Control Report
    When I log into NetReveal as "<users>"
    When I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I click on link with text: "Saved Reports"
    And I click button with label: "Search"
    And I click on link with text: "SNBWLM001 - User Productivity Report"
    And I click on link with text: "Current Report"
    And I see following values in dropdown field
      | VALUE               | DROPDOWN FIELD NAME   |
      | WLM                 | CHANNEL_ID            |
      | User Productivity   | DATASOURCE_ID         |
      | All SNB Groups      | CATEGORY_ID           |
      | Data Source         | DIMENSION_ID          |
      | Count of Users      | METRIC_ID             |
      | User Full Name      | SERIES_ID             |
      | Chart: Bar          | GRAPH_TYPE            |
    And I click on link with text: "Summary View"
    And I click button with label: "sys_cc_report_summary_view_sectionsys_cc_report_summary_export_button1"
    And I wait for end of the processing
    And I assert that I can see any element with the following ids
      | sys_cc_report_summary_view_section |
    And I click on link with text: "Detailed View"
    And I click button with label: "sys_cc_report_detailed_view_sectionsys_cc_report_detail_export_button1"
    And I wait for end of the processing
    And I assert that I can see any element with the following ids
      | sys_cc_report_detailed_view_section_sort0 |
      | sys_cc_report_detailed_view_section_sort1 |
      | sys_cc_report_detailed_view_section_sort2 |
      | sys_cc_report_detailed_view_section_sort3 |
      | sys_cc_report_detailed_view_section_sort4 |
      | sys_cc_report_detailed_view_section_sort5 |
    Then I am logging out

        Examples:
            | users |
            | payment_ops_supervisor |