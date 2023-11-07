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

  @BHFS-4111
  Scenario Outline: Check CDD-KYB Alert "New" Workflow with details
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I make sure that select view is set to "Generic" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I assign one of alerts to me on All Alerts screen
    Then I see status: "Business Entity in Review"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "Assign to me" in: " ACTION_RESOURCE_KEY"

    Examples:
      | user  |
      | admin |

  @BHFS-4111
  @BHFS-4113
  @BHFS-4114
  Scenario Outline: Check CDD-KYB Alert Workflow with details
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I make sure that select view is set to "Generic" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<Active/inactive>" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<Status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see status: "<Status>"
    And I see text: "<Action_1>" in section: ""
    And I see text: "<Action_2>" in section: ""
    And I see text: "<Action_3>" in section: ""
    And I see text: "<Action_4>" in section: ""
    And I see text: "<Action_5>" in section: ""
    When I run action: "<Perform Action>" with reason: "<Reason>"
    And I click icon button with hint: "Alert Audit Log"
    Then I see text: "<Perform Action>" in: " ACTION_RESOURCE_KEY"

    Examples:
      | user  | Active/inactive | Status                          | Perform Action    | Reason | Action_1         | Action_2  | Action_3  | Action_4        | Action_5     |
      | admin | Active          | New                             | Assign To Me      |        | Assign To Me     | Assign    |           |                 |              |
      | admin | Active          | Business Entity in Review       | Assign To Me      | Other  | Review Completed | Assign    |           |                 |              |
      | admin | Active          | Business Entity Review Complete | Assign To Me      | Other  | Assign To Me     | Assign    | Rework    | Close - Accept  | Close - Fail |
