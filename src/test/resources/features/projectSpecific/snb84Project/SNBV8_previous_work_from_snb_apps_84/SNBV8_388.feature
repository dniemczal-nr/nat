#mvn clean verify -Dcucumber.filter.tags=@SNBV8_388 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_388

Feature: SNBV8-388 - WLM S&P Screen Changes - Linking Unlinking Customers to and from Alerts

  Scenario: Changing field Text name - section 4.9.2 Linking/Unlinking Customers to/from Alerts
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click element by id: "WLM_AlertsSearch_LinkedTo_Static"
    And I enter value: "% %" to text field with Id: "SNB_WLM_AlertsSearch__WLM_AlertsSearch_SubjectName"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first available alert on All Alerts Page
    And I click button with label: "Subjects"
    And I click on link with text: "Customers"
    And I click icon button with hint: "Link Customer To Alert"
    Then I do not see field: "Customer ID"
    And I do not see field: "Sort Code"
    And I see value: "Customer CIF" in field: "CustomerSourceRefID"
    And I see value: "Branch Code" in field: "SortCode"