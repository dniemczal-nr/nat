#mvn clean verify -Dcucumber.filter.tags="@SNBV8-1883_SNB_V8_NewColumnsInSanctions&PEPMISAlertsDashboard" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBv8_1607_AdditionalDeliverables
@SNBV8-1883_SNB_V8_NewColumnsInSanctions&PEPMISAlertsDashboard
@SNBV8-2739

Feature: SNBV8-1883/SNBV8-2739 - Column display on Sanctions & PEP MIS Alerts dashboard

  Background:
    Given I open NetReveal Environment

  Scenario Outline: New dashboard columns visibility check on GUI
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->Sanction & PEP MIS Alerts"
    And I wait here for: "10" seconds
    And I scroll screen down
    Then I see column: "Last Action Timestamp" on dashboard screen: "MIS Report: SAN & PEP"
    And I see column: "Assigned By" on dashboard screen: "MIS Report: SAN & PEP"
    And I see column: "Customer CIF" on dashboard screen: "MIS Report: SAN & PEP"
    And I see column: "Alert Date" on dashboard screen: "MIS Report: SAN & PEP"
    And I see column: "Creation Timestamp" on dashboard screen: "MIS Report: SAN & PEP"
    And I see column: "Client ID" on dashboard screen: "MIS Report: SAN & PEP"
    And I see column: "Division" on dashboard screen: "MIS Report: SAN & PEP"

    Examples:
      | user  |
      | admin |