#mvn clean verify -Dcucumber.filter.tags="@SNBV8_PersonalCorporate" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@PsBackground
@SNBV8_workflowactions
@SNBV8_PersonalCorporate

Feature: SNBV8-QA Data- Personal/Corporate Associated Party Creation and Assigning alert to current user

  Background:
    Given I open NetReveal Environment

  @QAAssign
  Scenario Outline: Assigning alert to current user
    When I log into NetReveal as "<Users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am clearing search criteria on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Date From         | 28/04/2025 |
      | Assignment Status | Unassigned |
      | Active/Inactive   | Active     |
      | Status            | New        |
      | Type/Sub-Type     | <Type>     |
    #And I click button with label: "Select View"
    #And I click on link with text: "Watch List Manager"
    #And I click element by id: "WLM_AlertsSearch_SupplementaryAttr_Static"
    #And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    #And I select value: "New" from dropdown list with name: "STATUS_ID"
    #And I click button with label: "Search"
    #And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_1"
    #And I click element by id: "ToolTables_SNB_WLM_AlertsSearchResults_interactiveListTable_4"
    #And I enter value: "<Type>" to filter field: "Type/Sub-Type"
    And I select the first not locked alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "Assign"
    And I select value: "<GroupId>" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click element with label: "<TestUser>"
    And I click button with label: "Save"

    Examples:
      | Users             | Type           | GroupId                        | TestUser                                           |
      | opsinvestigator   | Operations WLM | Operations Investigation Group | Select User: SNB Ops Investigator Test User        |
      | opssupervisor     | Operations WLM | Operations Supervisory Group   | Select User: SNB Operations Supervisor Test User   |
      | ssuinvestigator   | SSU WLM | SSU Investigation Group | Select User: SNB SSU Investigator Test User        |
      | ssusupervisor     | SSU WLM | SSU Supervisory Group   | Select User: SSU Supervisor Test User   |
      | samainvestigator   | SAMA WLM | SAMA Investigation Group | Select User: SNB SAMA Investigator Test User        |
      | samasupervisor     | SAMA WLM | SAMA Supervisory Group   | Select User: SNB SAMA Supervisor Test User    |
      #| sanctinvestigator | Sanctions WLM  | Sanctions Investigation Group  | Select User: SNB Sanctions Investigator Test User  |
      #| sanctsupervisor   | Sanctions WLM  | Sanctions Supervisory Group    | Select User: SNB Sanctions Supervisor Test User    |

  @QAPersonal
  Scenario Outline: Personal Associated Party Creation
    When I log into NetReveal as "<Users>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I click element by id: "EIM_ListAssociatedPartiesMatchingEIM_AssociatedParty_CreateAssociatedParty2"
    And I click element by id: "EIM_ListAssociatedPartiesMatchingEIM_AssociatedParty_AddPersonalEIM_AssociatedParty_CreateAssociatedParty1_spanicon"
    And I enter unique value including: "<APFirstName>" to text field: "FIRSTNAME"
    And I enter value: "<APLastName>" to text field: "LASTNAME"
    And I click element by id: "EIM_AssociatedParty_CreatePersonalEIM_AssociatedParties_CreateAP1"

    Examples:
      | Users | APFirstName  | APLastName |
      | admin | APPersonalQA | Test       |

  @QACorporate
  Scenario Outline: Corporate Associated Party Creation
    When I log into NetReveal as "<Users>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I click element by id: "EIM_ListAssociatedPartiesMatchingEIM_AssociatedParty_CreateAssociatedParty2"
    And I click element by id: "EIM_ListAssociatedPartiesMatchingEIM_AssociatedParty_AddCorporateEIM_AssociatedParty_CreateAssociatedParty2_spanicon"
    And I enter unique value including: "<Name>" to text field: "COMPANYNAME"
    And I click element by id: "EIM_AssociatedParty_CreateCorporateEIM_AssociatedParties_CreateAP1"

    Examples:
      | Users | Name               |
      | admin | APCorporateQA Test |
