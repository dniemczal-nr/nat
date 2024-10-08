#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@386_PartnerRiskByMonthDashboard
@BHFS-5313
@screenshot

Feature: Project Specific - 386 - Partner Risk By Month Dashboard

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Partner Risk By Month Dashboard
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Partner Risk by Month Dashboard"
    Then I assert that the title of the page contains: "Partner Risk by Month Dashboard"
    And I see text: "Date Between" in: ""
    And I see text: "CDD Risk" in: ""
    And I see text: "Customer Category Code" in: ""
    When I click element by text: "Clear"
    And I click element by text: "Search"
    And I wait for end of the processing
    Then I see text: "Partner Risk by Month" in: ""
    And I see text: "Partner Risk by Month Search List" in: ""

    Examples:
      | user  |
      | admin |

  Scenario Outline: View Partner Risk by Month Dashboard Filter Functionality
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Partner Risk by Month Dashboard"
    And I select value: "August 2024" from multi-choice dropdown list with name: "SNAPSHOT_SEARCH_MONTH"
    And I select value: "High" from multi-choice dropdown list with name: "CDD_RISK_LEVEL"
    And I select value: "Moderate" from multi-choice dropdown list with name: "CDD_RISK_LEVEL"
    And I select value: "Low" from multi-choice dropdown list with name: "CDD_RISK_LEVEL"
    And I select value: "Prospect" from multi-choice dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I select value: "Retail" from multi-choice dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I click element by text: "Search"
    And I wait for end of the processing
    And I click element with title: "Export to PNG"
    And I click element by text: "Clear"
    And I click element by text: "Search"
    And I click element with title: "Export to PNG"

    Examples:
      | user  |
      | admin |

  Scenario Outline: Permissions Partner Risk by Month Dashboard
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Partner Risk by Month Dashboard"
    Then I assert that the title of the page contains: "Partner Risk by Month Dashboard"

    Examples:
      | user         |
      | admin        |
      | aml-test-l3  |
      | aml-test-l4  |
      | aml-test-l5  |
      | cdd-test2-l3 |
      | cdd-test3-l5 |
      | cdd-test1    |
      | test-wlml3   |
      | test-wlml4   |
      | test-wlml5   |