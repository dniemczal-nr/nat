#mvn clean verify -Dcucumber.filter.tags="@PRO_323_WLM_Pre-Screening_Check_For_FP_Wlmprescreen_Ts_Str_In_Exceptions"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_323_WLM_Pre-Screening_Check_For_FP_Wlmprescreen_Ts_Str_In_Exceptions
@BHFS-3751
@screenshot

Feature: Project Specific - 323 - WLM Pre-Screening Check For FP Wlmprescreen Ts Str In Exceptions
  
  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if FP Wlmprescreen Ts Str is present in Exceptions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click element by text: "Subject"
    And I enter value: "Prescreening" to text field with title: "Check Name"
    And I click on link with text: "<Check_name>"
    Then I see text: "fp_wlmprescreen_ts_str" in: "ab-ruleset-content"

    Examples:
      | user  | Check_name                                                         |
      | admin | Full Personal Account Holder Name against Prescreening Sanctions   |
      | admin | Full Corporate Account Holder Name against Prescreening Sanctions  |
      | admin | Full Bank Institution Name against Prescreening Sanctions          |
      | admin | Delta Personal Account Holder Name against Prescreening Sanctions  |
      | admin | Delta Corporate Account Holder Name against Prescreening Sanctions |
      | admin | Delta Bank Institution Name against Prescreening Sanctions         |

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
