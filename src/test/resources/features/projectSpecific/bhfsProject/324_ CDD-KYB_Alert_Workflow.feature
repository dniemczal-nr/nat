#mvn clean verify -Dcucumber.filter.tags="@PRO_323_WLM_Pre-Screening_Check_For_FP_Wlmprescreen_Ts_Str_In_Exceptions" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@324_CDD-KYB_Alert_Workflow
@screenshot
@BHFS-3711

Feature: Project Specific - 324 - CDD-KYB Alert Workflow
  
  Background:
    Given I open NetReveal Environment

    #need work
  @BHFS-4111
  Scenario Outline: Check CDD-KYB Alert "New" Workflow with details
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I am searching for all alerts on All Alerts Page
    And I assign one of alerts to me on All Alerts screen
    ##check select alert that is assigned to me
    And I select first alert checkbox on All Alerts Page
    And I click icon button with hint: "Alert Audit Log"
    And I assert audit record is present
    And I click element by text: "Subject"
    And I enter value: "Prescreening" to text field with title: "Check Name"
    And I click on link with text: "<Check_name>"
    Then I see text: "fp_wlmprescreen_ts_str" in: "ab-ruleset-content"
    #note to self part of test ts same as next one need to check with Shashi Raj
    #https://netreveal.atlassian.net/browse/BHFS-4117

    Examples:
      | user  |
      | sone L1 user |

    #need work

  Scenario Outline: Check if FP Wlmprescreen Ts Str is present in Exceptions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I enter value: "Prescreening" to text field with title: "List Name"
    And I click on link with text: "Prescreening DJ Exclusion List"
    And I see text: "fp_wlmprescreen_ts_str" in: "sys_wlm_section_SearchIndexes_listTable"
    Then I see following values in dropdown field
      | VALUE                               | DROPDOWN FIELD NAME |
      | FP_WLMPRESCREEN_TS_STR              | COLUMN_NAME         |

    Examples:
      | user  |
      | admin |
