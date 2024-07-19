#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=
#snb_dev -Dcucumber.filter.tags=@SNBv8_1637_SNB_WLM__uCloseWithoutExclusion

@SNBv8_1607_AdditionalDeliverables
@SNBv8_1637_OperationsSupervisorPermissions
@SNBv8_1637_SNB_WLM__uCloseWithoutExclusion

Feature: WLM - Operations WLM - 1653 - Alert - Close Case with linked alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Prepare alert with status: Closed Requested
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Type/Sub-Type     | Operations WLM |
      | Date From         | 01/01/2000     |
      | Active/Inactive   | Active         |
      | Status            | New            |
      | Assignment Status | Unassigned     |
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Request to Close" on Alert Details Page
    And I search and select for "<assignedToUsername>" user in "Operations Supervisory Group" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is exactly "Close Requested" on Alert Details Page

    Examples:
      | user  | assignedToUsername                  |
      | admin | SNB Operations Supervisor Test User |

  Scenario Outline: Perform Close without Exclusion action
    When I log into application by login: "<user>" and password: "<password>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I select key action "Close Without Exclusion" on Alert Details Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is exactly "Closed" on Alert Details Page

    Examples:
      | user          | password   |
      | opssupervisor | Password2! |
   # Check flag Open WLM Alert Flag = N in customer dynamic / connected_party_dynamic table (unless there is unresolved
   # sanctions & pep
    # Exceptions for N but not closed:
    # - unresolved sactions and pep
    # - Ad hoc lookup / single lookup
    # - no subject id

    # Plan:
    # Prerequirements
    # 5 alerts
    # 1) New -> Request To Close (Status: Closed Requested) 3 alerts
    # 2) New -> Request To Match (Status: Matched Requested) 2 alerts
    # Test:
    # 1) Matched Requested -> Escalated to Sanctions (Status: New, feature: uEscalateToSanctions)
    # 2) Matched Requested -> Investigation Required (Status: New, feature: uAlertInvestigationRequired)
    # 3) Closed Requested -> Escalated to Sanctions (Status: New, feature: uEscalateToSanctions)
    # 4) Closed Requested -> Investigation Required (Status: New, feature: uAlertInvestigationRequired)
    # 5) Closed Requested -> Close without Exclusion (Status: Closed, feature: uCloseWithoutExclusion)
