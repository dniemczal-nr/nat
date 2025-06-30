#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2289_SNB_V8_HistoicalDataCustomerDetails" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBV8-2289_SNB_V8_HistoicalDataCustomerDetails

Feature: Historical Data on Customer Details screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: GUI visibility checks for Sections and Columns on Customer Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
# Check sections visibility
    And I see element with id: "SNB_EIM_Cust_HistoricalData_Header"
    And I see section with name: "Alerts"
    And I see section with name: "Cases"
    And I see section with name: "Notes"
    And I see section with name: "Attached Files"
# Check columns in Alerts section
    And I see column: "Alert ID" in section: "Alerts"
    And I see column: "Type/Sub-Type" in section: "Alerts"
    And I see column: "Alert Description" in section: "Alerts"
    And I see column: "Case Name" in section: "Alerts"
    And I see column: "Alert Status" in section: "Alerts"
    And I see column: "Last Action Date" in section: "Alerts"
    And I see column: "Last Action By" in section: "Alerts"
    And I see column: "Customer ID" in section: "Alerts"
# Check columns in Cases section
    And I see column: "Case Name" in section: "Cases"
    And I see column: "Case ID" in section: "Cases"
    And I see column: "Created On" in section: "Cases"
    And I see column: "Status" in section: "Cases"
    And I see column: "Number of Alerts" in section: "Cases"
    And I see column: "Last Action Date" in section: "Cases"
    And I see column: "Last Action By" in section: "Cases"
    And I see column: "Customer ID" in section: "Cases"
# Check columns in Notes section
    And I see column: "Author" in section: "Notes"
    And I see column: "Date" in section: "Notes"
    And I see column: "Note" in section: "Notes"
# Check columns in Attached Files section
    And I see column: "Customer ID" in section: "Attached Files"
    And I see column: "Date" in section: "Attached Files"
    And I see column: "Document Name" in section: "Attached Files"
    And I see column: "File Type" in section: "Attached Files"
    And I see column: "Attached By" in section: "Attached Files"
    And I see column: "Comment" in section: "Attached Files"

    Examples:
      | user  | cust_id       |
      | admin | TEST_JSAML_33 |