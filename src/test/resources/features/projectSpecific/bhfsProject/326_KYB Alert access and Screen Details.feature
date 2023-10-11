#mvn clean verify -Dcucumber.filter.tags="@PRO_323_WLM_Pre-Screening_Check_For_FP_Wlmprescreen_Ts_Str_In_Exceptions" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_323_WLM_Pre-Screening_Check_For_FP_Wlmprescreen_Ts_Str_In_Exceptions
@BHFS-4024
@screenshot
@WIP
Feature: Project Specific - 323 - WLM Pre-Screening Check For FP Wlmprescreen Ts Str In Exceptions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if FP Wlmprescreen Ts Str is present in Exceptions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I click element by id: "Search"
    Then I am getting Alert ID from first Alert on All Alerts Page
    When I make sure that select view is set to "Generic" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I click element by id: "Search"
    And I select the first available alert on All Alerts Page
    Then I see page with title: "CDD - KYB Alert"
    And I see header with name: "Assemble and View Alert Information"
    And I see link with text: "Key Actions"
    And I see header with name: "KYB Alert Details"
    And I see text: "KYB Details" in section: "ab-collapse expanded"
    And I see text: "People And Dates" in section: "ab-collapse expanded"
    And I see any text in section: "CustRefID"
    

#  - Subject ID
 # - Subject Name
 # - Type/Sub-Type
 # - Organisation Unit
 # - Description
 # - "Orbis ID",
 # - "KYP Admin URL",
 # - "BvD Search Result",
 # - "BvD Business Entity Review Result",
 # - "BvD Source",
 # - "BvD Source Date"

    Examples:
      | user  |
      | admin |
