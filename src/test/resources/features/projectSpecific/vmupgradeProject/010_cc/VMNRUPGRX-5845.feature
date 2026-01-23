#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa29 -Dcucumber.filter.tags=@VMNRUPGRX-5845 -Dheadless=false

@VMNRUPGRX-5845
@cc_regression
@full_regression
  @zn_testing

Feature: [VMNRUPGRX-5845] Incorrect categories spelling for AML Alerts

  Background:
    Given I open NetReveal Environment
  Scenario Outline: Incorrect categories spelling for AML Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I click element by id: "sys_cc_current_report_section__CHANNEL_ID"
    And I select value: "AML" from dropdown list with name: "CHANNEL_ID"
    And I click element by id: "sys_cc_current_report_section__DATASOURCE_ID"
    And I select value: "Alerts" from dropdown list with name: "DATASOURCE_ID"
    And I click element by id: "sys_cc_current_report_section__CATEGORY_ID"
    And I wait for end of the processing
    And I assert that all values in dropdown field "CATEGORY_ID" are among the following values
      ||
      | AML Alerts |
      | AML Alerts Closed within 30 Days |
      | AML Closed Alerts |
      | AML Closed Alerts - last 6 months |
      | Active AML Alerts |
      | Manual AML Alerts |
      | NCA Disclosed Alerts |
    And I select value: "AML Closed Alerts" from dropdown list with name: "CATEGORY_ID"
    And I select value: "Alert Age" from dropdown list with name: "DIMENSION_ID"
    And I select value: "Count of Alerts" from dropdown list with name: "METRIC_ID"
    And I select first value from dropdown list with id: "sys_cc_current_report_section__GRAPH_TYPE"
    And I click button with label: "Plot"
    And I click element by id: "sys_cc_report_summary_view_sectiontab"
    And I assert that I can see any element with the following texts
      | Total |
      | Alert Age |
      | Save |
      | Export Summary View |
      | Chart View |
      | Detailed View |
    And I select value: "AML Alerts Closed within 30 Days" from dropdown list with name: "CATEGORY_ID"
    And I select value: "Alert Age" from dropdown list with name: "DIMENSION_ID"
    And I select value: "Count of Alerts" from dropdown list with name: "METRIC_ID"
    And I select first value from dropdown list with id: "sys_cc_current_report_section__GRAPH_TYPE"
    And I click button with label: "Plot"
    And I click element by id: "sys_cc_report_summary_view_sectiontab"
    And I assert that I can see any element with the following texts
      | Total |
      | Alert Age |
      | Save |
      | Export Summary View |
      | Chart View |
      | Detailed View |
    And I select value: "Manual AML Alerts" from dropdown list with name: "CATEGORY_ID"
    And I select value: "Alert Age" from dropdown list with name: "DIMENSION_ID"
    And I select value: "Count of Alerts" from dropdown list with name: "METRIC_ID"
    And I select first value from dropdown list with id: "sys_cc_current_report_section__GRAPH_TYPE"
    And I click button with label: "Plot"
    And I click element by id: "sys_cc_report_summary_view_sectiontab"
    And I click element by id: "sys_cc_report_summary_view_sectiontab"
    And I assert that I can see any element with the following texts
      | Total |
      | Alert Age |
      | Save |
      | Export Summary View |
      | Chart View |
      | Detailed View |
    And I logout
    Examples:
      | user            |
      | test_lpe_inv    |
      | test_lpe_mgr    |
      | test_lpe_risksymgr|
      | test_lpe_snrinv |
      | test_lpe_supr   |