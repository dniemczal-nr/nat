#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-3797" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3797
@aml_regression
@full_regression

Feature: [VMNRUPGRX-3797] Command and Control AML Detection Dimensions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if Command and Control AML Detection Dimensions are available
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    Then I assert that I can see any element with the following texts
      | Report Builder |
    When I select value: "AML - Detection Reports" from dropdown list with name: "CHANNEL_ID"
    And I select value: "AML Detection" from dropdown list with name: "DATASOURCE_ID"
    And I select value: "Actioned Rate" from dropdown list with name: "DIMENSION_ID"
    And I select value: "Count of Detections" from dropdown list with name: "METRIC_ID"
    And I click button with label: "Plot report"
    And I click on element with XPath: "//*[@id='sys_cc_report_summary_view_sectiontab']"
    Then I assert that I can see any element with the following texts
      | Actioned Rate   |
      | Open Status     |
      | Actioned Status |
      | Total           |
    And I assert that I can see any text in the element with xpath: "//*[@id='sectionContent-section1993']/div/table/tbody/tr[3]/td[2]"
    When I select value: "Alert Timestamp" from dropdown list with name: "DIMENSION_ID"
    And I click button with label: "Plot report"
    And I click on element with XPath: "//*[@id='sys_cc_report_summary_view_sectiontab']"
    Then I assert that I can see any element with the following texts
      | Alert Timestamp |
      | Total           |
    And I assert that I can see any text in the element with xpath: "//*[@id='sectionContent-section1993']/div/table/tbody/tr[3]/td[13]/b"
    When I select value: "Branch" from dropdown list with name: "DIMENSION_ID"
    And I click button with label: "Plot report"
    And I click on element with XPath: "//*[@id='sys_cc_report_summary_view_sectiontab']"
    Then I assert that I can see any element with the following texts
      | Branch |
      | Total  |
    And I assert that I can see any text in the element with xpath: "//*[@id='sectionContent-section1993']/div/table/tbody/tr[3]/td[4]/b"
    When I select value: "Check Score" from dropdown list with name: "DIMENSION_ID"
    And I click button with label: "Plot report"
    And I click on element with XPath: "//*[@id='sys_cc_report_summary_view_sectiontab']"
    Then I assert that I can see any element with the following texts
      | Check Score |
      | Total       |
    And I assert that I can see any text in the element with xpath: "//*[@id='sectionContent-section1993']/div/table/tbody/tr[4]/td[2]/b"
    When I select value: "Customer Segment" from dropdown list with name: "DIMENSION_ID"
    And I click button with label: "Plot report"
    And I click on element with XPath: "//*[@id='sys_cc_report_summary_view_sectiontab']"
    Then I assert that I can see any element with the following texts
      | Customer Segment |
      | Total            |
    And I assert that I can see any text in the element with xpath: "//*[@id='sectionContent-section1993']/div/table/tbody/tr[4]/td[16]/b"
    When I select value: "Employee" from dropdown list with name: "DIMENSION_ID"
    And I click button with label: "Plot report"
    And I click on element with XPath: "//*[@id='sys_cc_report_summary_view_sectiontab']"
    Then I assert that I can see any element with the following texts
      | Employee |
      | Total    |
    And I assert that I can see any text in the element with xpath: "//*[@id='sectionContent-section1993']/div/table/tbody/tr[4]/td[3]/b"
    When I select value: "Org Unit" from dropdown list with name: "DIMENSION_ID"
    And I click button with label: "Plot report"
    And I click on element with XPath: "//*[@id='sys_cc_report_summary_view_sectiontab']"
    Then I assert that I can see any element with the following texts
      | Org Unit |
      | Total    |
    And I assert that I can see any text in the element with xpath: "//*[@id='sectionContent-section1993']/div/table/tbody/tr[4]/td[6]/b"
    When I select value: "Scenario" from dropdown list with name: "DIMENSION_ID"
    And I click button with label: "Plot report"
    And I click on element with XPath: "//*[@id='sys_cc_report_summary_view_sectiontab']"
    Then I assert that I can see any element with the following texts
      | Scenario |
      | Total    |
    When I select value: "Scenario Group" from dropdown list with name: "DIMENSION_ID"
    And I click button with label: "Plot report"
    And I click on element with XPath: "//*[@id='sys_cc_report_summary_view_sectiontab']"
    Then I assert that I can see any element with the following texts
      | Scenario Group |
      | Total          |
    And I assert that I can see any text in the element with xpath: "//*[@id='sectionContent-section1993']/div/table/tbody/tr[4]/td[3]/b"
    When I select value: "Status" from dropdown list with name: "DIMENSION_ID"
    And I click button with label: "Plot report"
    And I click on element with XPath: "//*[@id='sys_cc_report_summary_view_sectiontab']"
    Then I assert that I can see any element with the following texts
      | Status |
      | Total  |
    When I select value: "True/False Positive" from dropdown list with name: "DIMENSION_ID"
    And I click button with label: "Plot report"
    And I click on element with XPath: "//*[@id='sys_cc_report_summary_view_sectiontab']"
    Then I assert that I can see any element with the following texts
      | True/False Positive |
      | Total               |

    Examples:
      | user                |
      | test_lpe_risksysmgr |
      | test_lpe_inv        |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_mgr        |
      | test_lpe_snrinv     |

