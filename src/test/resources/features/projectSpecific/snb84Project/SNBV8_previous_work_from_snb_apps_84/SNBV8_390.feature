#mvn clean verify -Dcucumber.filter.tags=@SNBV8_390 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_390

Feature: SNBV8-390 - WLM S&P Screen Changes - Subject submmary section

  Background:
    Given I open NetReveal Environment

  Scenario: Changing field text name section 4.10.2 Subject summary section
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Alerting Subjects"
    And I wait here for: "3" seconds
    And I click element with label: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I filter results by "Segment" column with "PERS" value
    And I click element by id: "correlation.EIM_AlertingSubjects_SubjectSummary.EIM_AlertingSubjectsrow1"
    Then I see value: "Client ID" in field: "pairLeft captionspan_EIM_SubjectsSummary_TaxNumber"
    But I do not see field: "Tax Number"
    When I click element by id: "popup_null__EIM_SubjectsSummary_TaxNumber__EIM_CustomerTaxNumbersRO"
    Then I see value: "Client ID" in field: "pairLeft captionspan_EIM_CustomerTaxNumRO_TaxNumber"
    And I see value: "Client ID Type" in field: "pairLeft captionspan_EIM_CTR_TAX_NUMBER_TYPE"
    And I see value: "Unified National Number" in field: "pairLeft captionspan_EIM_CustomerTaxNumRO_RegistrationNumber"
    But I do not see field: "Tax Number"
    And I do not see field: "Tax Number Type"
    And I do not see field: "Registration Number"