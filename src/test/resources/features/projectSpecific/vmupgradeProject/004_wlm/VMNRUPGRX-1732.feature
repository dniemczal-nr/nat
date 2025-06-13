#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1732
@wlm_regression
@full_regression
@ab_testing
Feature: [VMNRUPGRX-1732] - Adding of any documents in WLM alerts screen in documents tab it is not showing any action in Audit log.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in popup are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    When I am providing and submitting a search criteria in WLM view on All Alerts:
    | field                | value      |
    | Created Between/From | 01/01/2015 |
    And I click button with label: "Search"
    Then I select the first not locked Wlm Alert on the All Alerts Page
    Then I click element by id: "VMWLM_ArchivedDocuments_New_EimInt_v47tab"
    Then I click element by id: "VMWLM_ArchivedDocuments_New_EimInt_v47VMWLM_ArchivedDocument_Add_EimInt_v4710"
    Then I attach document on Alert Details Page
    Then I go to the the Audit Log on Alert Details Page
    Then I assert that there is a row in Audit Logs entry that contains following columns values on Alert Details Page:
    | column                | value         |
    | Action                | Add Document  |
    Then I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60"
    Then I assert that following action: "Add Document" is present on Alert Audit Log page
    And I logout

    Examples:
      | user  |
      |test_lpe_inv         |