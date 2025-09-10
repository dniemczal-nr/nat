#mvn clean verify -Dcucumber.filter.tags="@SNBV8-1883_SNB_V8_NewColumnsInSanctions&PEPMISAlertsDashboard" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBv8_1607_AdditionalDeliverables
@SNBV8-1883_SNB_V8_NewColumnsInSanctions&PEPMISAlertsDashboard

Feature: SNBV8-1716 - Display exclusion details for a user when closing and adding to exclusion list

  Background:
    Given I open NetReveal Environment

  Scenario Outline: New dashboard columns visibility check on GUI
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Sanction & PEP MIS Alerts"
    And I wait here for: "2" seconds
    And I scroll screen down
    Then I see column: "Last Action Timestamp" on dashboard screen: "MIS Report: SAN & PEP"
    And I see column: "Assigned By" on dashboard screen: "MIS Report: SAN & PEP"

    Examples:
      | user  |
      | admin |