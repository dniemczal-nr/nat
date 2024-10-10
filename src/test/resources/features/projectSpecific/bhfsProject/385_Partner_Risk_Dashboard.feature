#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@385_PartnerRiskDashboard
@BHFS-5210
@screenshot

Feature: Project Specific - 385 - Partner Risk Dashboard

  Background:
    Given I open NetReveal Environment

  Scenario Outline: View Partner Risk Dashboard
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Partner Risk Dashboard"
    Then I assert that the title of the page contains: "Partner Risk Dashboard"
    And I see text: "CDD Risk" in: ""
    And I see text: "Booking Partner Type" in: ""
    When I click element by text: "Clear"
    And I click element by text: "Search"
    And I wait for end of the processing
    Then I see text: "Count of Partners" in: ""
    And I see text: "Count of Prospect Partners (Not Rejected)" in: ""
    And I see text: "Count of Retail Partners (Not Rejected)" in: ""
    And I see text: "Count of Rejected Partners" in: ""
    And I see text: "Number of Partners by Booking Partner Type" in: ""
#    And I see text: "Number of Partners by CDD Risk" in: ""
    And I see text: "Partners by Country of Residence Risk" in: ""

    Examples:
      | user  |
      | admin |

  Scenario Outline: View Partner Risk Dashboard Filter Functionality
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Partner Risk Dashboard"
    And I select value: "High" from multi-choice dropdown list with name: "RISK_LEVEL"
    And I select value: "Moderate" from multi-choice dropdown list with name: "RISK_LEVEL"
    And I select value: "Low" from multi-choice dropdown list with name: "RISK_LEVEL"
    And I select value: "Chain" from multi-choice dropdown list with name: "BKG_PARTNER_TYPE"
    And I select value: "Core" from multi-choice dropdown list with name: "BKG_PARTNER_TYPE"
    And I select value: "Home" from multi-choice dropdown list with name: "BKG_PARTNER_TYPE"
    And I select value: "MPP" from multi-choice dropdown list with name: "BKG_PARTNER_TYPE"
    And I select value: "No Partner Type" from multi-choice dropdown list with name: "BKG_PARTNER_TYPE"
    And I click element by text: "Search"
    And I wait for end of the processing
    And I click element with title: "Export to PNG"
    And I click element by text: "Clear"
    And I click element by text: "Search"
    And I click element with title: "Export to PNG"

    Examples:
      | user  |
      | admin |

  Scenario Outline: Permissions Partner Risk Dashboard
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Partner Risk Dashboard"
    Then I assert that the title of the page contains: "Partner Risk Dashboard"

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