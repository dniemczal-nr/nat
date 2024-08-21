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
    Then I see text: "Count of Partners" in: ""
    And I see text: "Count of Prospect Partners (Not Rejected)" in: ""
    And I see text: "Count of Retail Partners (Not Rejected)" in: ""
    And I see text: "Count of Rejected Partners" in: ""
    And I see text: "Number of Partners by Booking Partner Type" in: ""
    And I see text: "Number of Partners by CDD Risk" in: ""
    And I see text: "Partners by Country of Residence Risk" in: ""


    Examples:
      | user    |
      | admin   |