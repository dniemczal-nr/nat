#mvn clean verify -Dcucumber.filter.tags=@SNBV8_1143a -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_1143
@SNBV8_1143a

Feature: SNBV8-1143 - Verifying Data Source Dropdown List

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verifying Data Source Dropdown List for User "<Users>"
    When I log into NetReveal as "<Users>"
    And I am on Main Menu
    And I open menu item: "<Menu>"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    Then I see following values in dropdown field
      | VALUE   | DROPDOWN FIELD NAME |
      | Subject | AT_DATASOURCE_ID    |
    And I select value: "Subject" from dropdown list with name: "AT_DATASOURCE_ID"
    When I click button with label: "Search"
    And I enter value: "Subject" to filter field: "Data source"
    Then I see value: "Subject" in field: " AT_DATASOURCE_ID"
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                                             |
      | Date From         | 01/05/2025                                        |
      #| Data Source       | Subject                                           |

    Examples:
      | Users             | Menu                                 |
     # | opsinvestigator   | Group Work->All Alerts               |
     # | opssupervisor     | Group Work->All Alerts               |
     # | sanctinvestigator | Group Work->All Alerts               |
     # | sanctsupervisor   | Group Work->All Alerts               |

  Scenario Outline: Verifying Data Source Dropdown List for User "<Users>"
    When I log into NetReveal as "<Users>"
    And I am on Main Menu
    And I open menu item: "<Menu>"
    #And I click button with label: "Select View"
    #And I click on link with text: "Watch List Manager"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    #And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value                                             |
      | Date From         | 01/05/2025                                        |
      #| Data Source       | Subject                                           |
    Then I see following values in dropdown field
      | VALUE   | DROPDOWN FIELD NAME |
      | Subject | AT_DATASOURCE_ID    |
    And I select value: "Subject" from dropdown list with name: "AT_DATASOURCE_ID"
    When I click element by id: "Search_spanicon"
    And I enter value: "Subject" to filter field: "Data source"
    Then I see value: "Subject" in field: " AT_DATASOURCE_ID"

    Examples:
      | Users             | Menu                                 |
      | opsinvestigator   | My Work->My Alerts->My Active Alerts |
      | opssupervisor     | My Work->My Alerts->My Active Alerts |
      | sanctinvestigator | My Work->My Alerts->My Active Alerts |
