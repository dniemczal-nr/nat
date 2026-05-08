#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3798" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3798
@aml_regression
@aml_regression_set_03
@full_regression

Feature: [VMNRUPGRX-3798] -Command and Control AML Detection Series

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify existence of duplicates at All Alert section
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I select value: "AML - Detection Reports" from dropdown list with name: "CHANNEL_ID"
    And I select value: "AML Detection" from dropdown list with name: "DATASOURCE_ID"
    Then I see only following values in dropdown field
      | VALUE               | DROPDOWN FIELD NAME |
      | Actioned Rate       | SERIES_ID           |
      | Alert Timestamp     | SERIES_ID           |
      | Branch              | SERIES_ID           |
      | Check Score         | SERIES_ID           |
      | Customer Segment    | SERIES_ID           |
      | Employee            | SERIES_ID           |
      | Org Unit            | SERIES_ID           |
      | Scenario            | SERIES_ID           |
      | Scenario Group      | SERIES_ID           |
      | Status              | SERIES_ID           |
      | True/False Positive | SERIES_ID           |
    And I logout

    Examples:
      | user                |
      | test_lpe_inv        |
      | test_lpe_mgr        |
      | test_lpe_risksysmgr |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_snrinv     |
