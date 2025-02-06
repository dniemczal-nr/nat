#mvn clean verify -Dcucumber.filter.tags="@PRO_323_WLM_Pre-Screening_Check_For_FP_Wlmprescreen_Ts_Str_In_Exceptions"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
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
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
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
  @BHFS-4256
  Scenario Outline: Check CDD-KYB Alert Workflow with details
    When I log into NetReveal as "<user>"
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<active/inactive>" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see status: "<status>"
    And I see text: "<action_1>" in section: ""
    And I see text: "<action_2>" in section: ""
    And I see text: "<action_3>" in section: ""
    And I see text: "<action_4>" in section: ""
    And I see text: "<action_5>" in section: ""
    When I run action: "<performAction>" with reason: "<reason>"
    And I click icon button with hint: "Alert Audit Log"
    Then I see text: "<performAction>" in: " ACTION_RESOURCE_KEY"

    Examples:
      | user                    | active/inactive | status                          | performAction     | reason | action_1         | action_2  | action_3  | action_4        | action_5     |
      | admin                   | Active          | New                             | Assign To Me      |        | Assign To Me     | Assign    |           |                 |              |
      | admin                   | Active          | Business Entity Review Complete | Assign To Me      | Other  | Assign To Me     | Assign    | Rework    | Close - Accept  | Close - Fail |
      | test-cddinvestigator    | Active          | New                             | Assign To Me      | Other  | Assign To Me     | Assign    |           |                 |              |
      | test-cddsupervisor      | Active          | New                             | Assign To Me      | Other  | Assign To Me     | Assign    |           |                 |              |

  @BHFS-4114
  @BHFS-4256
  Scenario Outline: Check CDD-KYB Alert Workflow with details
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<active/inactive>" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see status: "<status>"
    And I see text: "<action_1>" in section: ""
    And I see text: "<action_2>" in section: ""
    And I see text: "<action_3>" in section: ""
    And I see text: "<action_4>" in section: ""
    And I see text: "<action_5>" in section: ""
    When I click button with label: "<performAction>"
    And I enter value: "test cddinvestigator" to text field: "USER_NAME"
    And I click element by id: "Search"
    And I click on link with text: "test cddinvestigator"
    And I select value: "<reason>" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see status: "<starusAfter>"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "<performAction>" in: " ACTION_RESOURCE_KEY"

    Examples:
      | user                 | active/inactive | status                    | starusAfter                   | performAction     | reason                                                                | action_1         | action_2  | action_3  | action_4        | action_5     |
      | test-cddinvestigator | Active          | New                       | Business Entity in Review     | Assign            | Other                                                                 | Assign To Me     | Assign    |           |                 |              |
      | test-cddinvestigator | Active          | Business Entity in Review | Business Entity in Review     | Assign            | Other                                                                 | Review Completed | Assign    |           |                 |              |
      | test-cddsupervisor   | Active          | Business Entity in Review | Business Entity in Review     | Assign            | Other                                                                 | Review Completed | Assign    |           |                 |              |

  @BHFS-4256
  Scenario Outline: Check CDD-KYB Alert Workflow with details
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_KYB.xml" and store Response Info
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<active/inactive>" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see status: "<status>"
    And I see text: "<action_1>" in section: ""
    And I see text: "<action_2>" in section: ""
    And I see text: "<action_3>" in section: ""
    And I see text: "<action_4>" in section: ""
    And I see text: "<action_5>" in section: ""
    When I click button with label: "<performAction>"
    And I enter value: "test cddinvestigator" to text field: "USER_NAME"
    And I click element by id: "Search"
    And I click on link with text: "test cddinvestigator"
    And I select value: "<reason>" from dropdown list with name: "REASON_CODE"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    And I see status: "<starusAfter>"
    When I click icon button with hint: "Alert Audit Log"
    Then I see text: "<performAction>" in: " ACTION_RESOURCE_KEY"

    Examples:
      | user                 | active/inactive | status                    | starusAfter                   | performAction     | reason                     | action_1         | action_2  | action_3  | action_4        | action_5     |
      | test-cddsupervisor   | Active          | New                       | Business Entity in Review     | Assign            | Alert Ready For Treatment  | Assign To Me     | Assign    |           |                 |              |

  @BHFS-4257
  Scenario Outline: Check CDD-KYB Alert Workflow with details
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<active/inactive>" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I see status: "<status>"
    And I see text: "<action_1>" in section: ""
    And I see text: "<action_2>" in section: ""
    And I see text: "<action_3>" in section: ""
    And I see text: "<action_4>" in section: ""
    And I see text: "<action_5>" in section: ""
    When I click button with label: "<performAction>"
    And I enter value: "test cddinvestigator" to text field: "USER_NAME"
    And I click element by id: "Search"
    And I click on link with text: "test cddinvestigator"
    And I select value: "<reason>" from dropdown list with name: "REASON_CODE"
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I see notification text: "Workflow action completed" in: "ab-notification success"
    Then I see status: "<starusAfter>"
    And I click icon button with hint: "Alert Audit Log"
    Then I see text: "<performAction>" in: " ACTION_RESOURCE_KEY"

    Examples:
      | user                 | active/inactive | status                    | starusAfter                    | performAction     | reason            | action_1         | action_2  | action_3  | action_4        | action_5     |
      | test-cddinvestigator | Active          | Business Entity in Review | Business Entity Review Complete| Review Completed  | Review Completed  | Review Completed | Assign    |           |                 |              |
      | test-cddsupervisor   | Active          | Business Entity in Review | Business Entity Review Complete| Review Completed  | Review Completed  | Review Completed | Assign    |           |                 |              |




  @BHFS-4117
    @Negative
  Scenario Outline: Check if CDD-KYB closed Alerts actions are not accessible
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<active/inactive>" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I am not able to assign one of alerts to me on All Alerts screen
    And I select the first available alert on All Alerts Page
   Then I see status: "<status>"
    And I do not see any action button

    Examples:
      | user                 | active/inactive | status              |
      | test-cddinvestigator | Inactive        | Closed - Verified   |
      | test-cddinvestigator | Inactive        | Closed - Rejected   |
      | test-cddsupervisor   | Inactive        | Closed - Verified   |
      | test-cddsupervisor   | Inactive        | Closed - Rejected   |

    @BHFS-4118
  Scenario Outline: Check if CDD-KYB Alerts Mass actions are work properly
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<active/inactive>" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select first alert checkbox on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "test cddinvestigator" to text field: "USER_NAME"
    And I click element by id: "Search"
    And I click on link with text: "test cddinvestigator"
    And I enter value: "test" to text field: "COMMENT"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"

      Examples:
      | user                 | active/inactive | status                          |
      | test-cddsupervisor   | Active          | New                             |
      | test-cddsupervisor   | Active          | Business Entity in Review       |
      | test-cddsupervisor   | Active          | Business Entity Review Complete |
