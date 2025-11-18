#mvn clean verify -Dcucumber.filter.tags=@SNBV8_389 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_389

Feature: SNBV8-389 - WLM S&P Screen Changes - Alerting subjects

  Scenario Outline: Changing field text name Section 4.10.1 Alerting subjects section
    Given I open NetReveal Environment
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Alerting Subjects"
    And I reset results to default view
#    And I wait here for: "3" seconds
#    And I click element by id: "ToolTables_EIM_AlertingSubjects_interactiveListTable_1"
#    And I click element by id: "ToolTables_EIM_AlertingSubjects_interactiveListTable_4"
    And I filter results by "Subject CIF" column with "CUSTQA-SNBV8-521002" value
#    And I enter value: "CUSTQA-SNBV8-521002" to text field with Id: "EIM_AlertingSubjects_interactiveListTable_EIM_AlertingSubjects_ID_filterCell_0"
#    And I click element with label: "Select to hide or show columns"
    And I add the "BO Relationships" column to the result section on Alerting Subjects if not visible
#    And I add the "BO Relationship" column to the result section on all alerts if not visible
#    And I click element by id: "ToolTables_EIM_AlertingSubjects_interactiveListTable_17"
    And I click on popup icon in column: "BO Relationships" for row: "1" in section "Alerting Subjects"
#    And I click element by id: "popup_EIM_AlertingSubjectsrow0__EIM_AlertingSubjects_BORelationships__EIM_RelationshipsAlertingSubject"
    Then I see header with name: "Subject CIF" in field: "cell_EIM_BO_Subject_ID_v48"
    When I click button with label: "ui-dialog-titlebar-close"

    Then I see value: "Client ID" in field: "DataTables_sort_wrapper"
    And I see value: "Subject CIF" in field: "DataTables_sort_wrapper"
    When I click element by id: "ToolTables_EIM_AlertingSubjects_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_AlertingSubjects_interactiveListTable_4"
    And I click element with label: "Select to hide or show columns"
    And I click element by id: "ToolTables_EIM_AlertingSubjects_interactiveListTable_28"
    Then I see value: "Client ID Type" in field: "DataTables_sort_wrapper"
    When I click element by id: "popup_EIM_AlertingSubjectsrow0__EIM_AlertingSubjects_TaxNumber__EIM_CustomerTaxNumbersRO"
    Then I see value: "Client ID" in field: "EIM_CustomerTaxNumRO_TaxNumber"
    And I see value: "Client ID Type" in field: "EIM_CTR_TAX_NUMBER_TYPE"
    And I see value: "Unified National Number" in field: "EIM_CustomerTaxNumRO_RegistrationNumber"

    Examples:
      | user  |
      | admin |