#mvn clean verify -Dcucumber.filter.tags=@SNBV8_73 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_73

Feature: SNBV8-73 - WLM S&P Screen Changes - Rename Registration Number to Unified National Number

  Background:
    Given I open NetReveal Environment

  @SNBV8_73a
  Scenario: CONF - Rename Registration Number to Unified National Number / Alerting subjects
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Alerting Subjects"
    And I wait here for: "3" seconds
    #And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I click element by id: "popup_EIM_AlertingSubjectsrow0__EIM_AlertingSubjects_TaxNumber__EIM_CustomerTaxNumbersRO"
    Then I see value: "Unified National Number" in field: "pairLeft captionspan_EIM_CustomerTaxNumRO_RegistrationNumber"
    And I do not see field: "Registration Number"

  @SNBV8_73b
  Scenario: CONF - Rename Registration Number to Unified National Number / Subject Summary
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Alerting Subjects"
    And I wait here for: "3" seconds
    #And I click icon button with hint: "Select to change a view or reset view to default"
    And I click element with label: "Select to change a view or reset view to default"
    And I click element with label: "Reset to Default View"
    And I click element by id: "correlation.EIM_AlertingSubjects_SubjectSummary.EIM_AlertingSubjectsrow0"
    And I click element by id: "popup_null__EIM_SubjectsSummary_TaxNumber__EIM_CustomerTaxNumbersRO"
    Then I see value: "Unified National Number" in field: "pairLeft captionspan_EIM_CustomerTaxNumRO_RegistrationNumber"
    And I do not see field: "Registration Number"

  @SNBV8_73c
  Scenario: CONF - Rename Registration Number to Unified National Number / Listing Associated Parties
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I enter value: "% %" to text field with Id: "EIM_SearchAssociatedParties__EIM_SearchAssociatedPartyName"
    And I click button with label: "Search"
    Then I see value: "Unified National Number" in field: "DataTables_sort_wrapper"
    And I do not see field: "Registration Number"

  @SNBV8_73d
  Scenario: CONF - Rename Registration Number to Unified National Number / Adding Associated Parties (Corporate)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I enter value: "% %" to text field with Id: "EIM_SearchAssociatedParties__EIM_SearchAssociatedPartyName"
    And I click button with label: "Search"
    And I click element by id: "EIM_ListAssociatedPartiesMatchingEIM_AssociatedParty_CreateAssociatedParty2"
    And I click element by id: "EIM_ListAssociatedPartiesMatchingEIM_AssociatedParty_AddCorporateEIM_AssociatedParty_CreateAssociatedParty2_spanicon"
    Then I see value: "Unified National Number" in field: "pairLeft captionspan_EIM_CreateAssociatedParty_RegistrationNo"
    And I do not see field: "Registration Number"

  @SNBV8_73e
  Scenario: CONF - Rename Registration Number to Unified National Number / Associated Party Details - Associated Party Summary
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I enter value: "% %" to text field with Id: "EIM_SearchAssociatedParties__EIM_SearchAssociatedPartyName"
    And I click button with label: "Search"
    And I select the first available Associated Party on Associated Parties Page
    And I click element by id: "popup_null__EIM_AssocPartyTAXNumber__EIM_AssociatedPartyTax_Edit"
    Then I see value: "Unified National Number" in field: "pairLeft captionspan_EIM_AssocPartyTaxEdit_RegNumber"
    And I do not see field: "Registration Number"

  @SNBV8_73f
  Scenario: CONF - Rename Registration Number to Unified National Number / Viewing Customer Details
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "CUSTQA-SNBV8-521002" to text field with Id: "EIM_SearchCustomer__EIM_SearchCustomerSourceRefId"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "popup_null__EIM_CustomerTaxNumber_RO__EIM_CustomerTaxNumbersRO"
    Then I see value: "Unified National Number" in field: "pairLeft captionspan_EIM_CustomerTaxNumRO_RegistrationNumber"
    And I do not see field: "Registration Number"

  @SNBV8_73g
  Scenario: CONF - Rename Registration Number to Unified National Number / Customer Details - Subject
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "% %" to text field with Id: "EIM_SearchCustomer__EIM_SearchCustomerName_7"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click element by id: "EIM_CustAssocSubjectsHeadSubjectstab"
    And I navigate to "Other Associated Parties" tab in Subject tab on Customer Details Page
    And I wait here for: "2" seconds
    And I click element by id: "ToolTables_EIM_CustomerOtherAssociatedParties_interactiveListTable_1"
    And I click element by id: "ToolTables_EIM_CustomerOtherAssociatedParties_interactiveListTable_4"
    #And I click icon button with hint: "Select to hide or show columns"
    And I click element with label: "Select to hide or show columns"
    And I wait here for: "2" seconds
    And I click element by id: "ToolTables_EIM_CustomerOtherAssociatedParties_interactiveListTable_33"
    Then I see value: "Unified National Number" in field: "DataTables_sort_wrapper"
    And I do not see field: "Registration Number"

  @SNBV8_73h
  Scenario: CONF - Rename Registration Number to Unified National Number / S&P Alert Details > Subject Details section
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I click element by id: "WLM_SubjectAlertDetails_Section_EimInt_v47tab"
    And I click element by id: "popup_null__EIM_AlertSubjectDetailsTaxNumber__EIM_CustomerTaxNumbersRO"
    Then I see value: "Unified National Number" in field: "pairLeft captionspan_EIM_CustomerTaxNumRO_RegistrationNumber"
    And I do not see field: "Registration Number"

  @SNBV8_73i
  Scenario: CONF - Rename Registration Number to Unified National Number / View Watchperson and Customer Details > Subject Details section
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click button with label: "Select View"
    And I click on link with text: "Watch List Manager"
    And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    And I select value: "Real Time" from dropdown list with name: "SOURCE_SYSTEM"
    And I select value: "Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Search"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    And I select the first not locked alert on All Alerts Page
    And I wait here for: "5" seconds
    And I click element with label: "Detailed"
    And I click element by id: "WLM_SubjectAlertDetails_Section_EimInt_v47tab"
    And I click element by id: "popup_null__EIM_AlertSubjectDetailsTaxNumber__EIM_CustomerTaxNumbersRO"
    Then I see value: "Unified National Number" in field: "pairLeft captionspan_EIM_CustomerTaxNumRO_RegistrationNumber"
    And I do not see field: "Registration Number"
