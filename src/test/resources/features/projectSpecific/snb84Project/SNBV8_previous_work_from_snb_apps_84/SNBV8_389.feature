#mvn clean verify -Dcucumber.filter.tags=@SNBV8_389 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_389

Feature: SNBV8-389 - WLM S&P Screen Changes - Alerting subjects

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Changing field text name Section 4.10.1 Alerting subjects section
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Alerting Subjects"
    And I reset results to default view
    And I filter results by "Subject CIF" column with "<subjectCIF>" value
    And I add the "BO Relationships" column to the result section on Alerting Subjects if not visible
    And I wait here for: "2" seconds
    And I click on popup icon in column: "BO Relationships" for row: "1" in section "Alerting Subjects"
    Then I see header with name: "Subject CIF" in field: "cell_EIM_BO_Subject_ID_v48"
    When I click button with label: "Close" in popup section
    Then I see value: "Client ID" in field: "DataTables_sort_wrapper"
    And I see value: "Subject CIF" in field: "DataTables_sort_wrapper"
    When I reset results to default view
    And I add the "Client ID Type" column to the result section on Alerting Subjects if not visible
    Then I see value: "Client ID Type" in field: "DataTables_sort_wrapper"
    When I filter results by "Client ID Type" column with "0001" value
    And I click on popup icon in column: "Client ID" for row: "1" in section "Alerting Subjects"
    Then I see following fields in popup section
      | FIELD LABEL             |
      | Client ID               |
      | Client ID Type          |
      | Unified National Number |

    Examples:
      | user  | subjectCIF            |
      | admin | AML_CONN-MS-001       |
