#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2162_SNB_V8_CustomerCIFInAlertResults" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBv8_1607_AdditionalDeliverables
@SNBV8-2162_SNB_V8_CustomerCIFInAlertResults

Feature: SNBV8-1777 - Adding Subject CIF to the matching alert screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Display verification on All Alerts screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field     | value      |
      | Date From | 01/05/2025 |
    And I wait here for: "1" seconds
    And I add the "Customer CIF" column to the result section on all alerts if not visible
    Then I see column: "Customer CIF" in section: "Matching Alerts"

    Examples:
      | user              |
      | opsinvestigator   |
      | samainvestigator  |
      | ssuinvestigator   |
      | ssuinvestigator   |
      | sanctinvestigator |
      | opssupervisor     |
      | samasupervisor    |
      | ssusupervisor     |
      | ssusupervisor     |
      | sanctsupervisor   |