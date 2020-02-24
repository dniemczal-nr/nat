#mvn clean verify -Dtags="@AWorkflow_03" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true



@ChangeStatus
@AChangeStatus
Feature: Alert Workflow Change

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "motorinvestigator"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"

  @AChangeToTriage
  Scenario Outline: Assign To Me alert in New status
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I click on "<keyAction>" key action on Alert Details
    Then Success prompt is displayed on Any Page
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus | keyAction       |
      | New        | Assign to Me    |


  @AChangeToAwaitAllocation
  Scenario Outline: From Triage alert to Awaiting Allocation
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I click on "<keyAction>" key action on Alert Details
    And I add default comment to Alert Reason key action
    And I perform key action after verification
    Then Success prompt is displayed on Any Page
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus | keyAction             |
      | Triage     | Send to Investigation |

  @AChangeToInProgress
  Scenario Outline: From Awaiting Allocation alert to In Progress
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I click on "<keyAction>" key action on Alert Details
    Then Success prompt is displayed on Any Page
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus           | keyAction    |
      | Awaiting Allocation  | Assign to Me |

  @AChangeToNonSuspicious
  Scenario Outline: From In Progress alert to Non Suspicious
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I click on "<keyAction>" key action on Alert Details
    And I add default comment to Alert Reason key action
    And I perform key action after verification
    Then Success prompt is displayed on Any Page
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus  | keyAction       |
      | In Progress | Close Not Fraud |

  @AChangeToSuspicious
  Scenario Outline: From In Progress alert to Suspicious
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I click on "<keyAction>" key action on Alert Details
    And I fill the rest of fraud options:
      | field        | value             |
      | Comment      | Short comment     |
      | Category     | Exaggerated Injury|
      | Risk         | High              |
      | Action Taken | Yes               |
    And I perform key action after verification
    Then Success prompt is displayed on Any Page
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus  | keyAction    |
      | In Progress | Close Fraud  |

  @AChangeToNotInvestigated
  Scenario Outline: From Triage alert to Close not Investigated
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I click on "<keyAction>" key action on Alert Details
    And I add default comment to Alert Reason key action
    And I perform key action after verification
    Then Success prompt is displayed on Any Page
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus | keyAction |
      | Triage     | Close     |


  @AReopenSuspicious
  Scenario Outline: Re-open alert in Suspicious status
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Inactive     |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I click on "<keyAction>" key action on Alert Details
    And I add default comment to Alert Reason key action
    And I perform key action after verification
    Then Success prompt is displayed on Any Page
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus        | keyAction  |
      | Closed Suspicious | Re-Open    |

  @AReopenNonSuspicious
  Scenario Outline: Re-open alert in Non Suspicious status
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Inactive     |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I click on "<keyAction>" key action on Alert Details
    And I add default comment to Alert Reason key action
    And I perform key action after verification
    Then Success prompt is displayed on Any Page
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus            | keyAction  |
      | Closed Non-Suspicious | Re-Open    |

  @AReopenNotInvestigated
  Scenario Outline: Re-open alert in Not Investigated status
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Inactive     |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I click on "<keyAction>" key action on Alert Details
    And I add default comment to Alert Reason key action
    And I perform key action after verification
    Then Success prompt is displayed on Any Page
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus              | keyAction |
      | Closed Not Investigated | Re-Open   |

  @AInProgressToLinked
  Scenario Outline: Alert In Progress status to linked status
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Active/Inactive | Active       |
      | Date From       | 01/01/2005   |
      | Status          | <fromStatus> |
    And I open first not locked alert on All Alerts Page
    And I click on "<keyAction>" key action on Alert Details
    And I add default comment to Alert Reason key action
    And I perform key action after verification
    And I fill all fields in create new case page:
      | field                | value            |
      | Name                 | Test_name        |
      | Description          | Automatic Test   |
      | Type/Sub-Type        | Personal Motor   |
      | Organization Unit    | ACG              |
      | Alternate Identifier | Other_name       |
    And I click on save button on create new case page
    Then Success prompt is displayed on Any Page
    And I am on Main Menu
    And I am logging out

    Examples:
      | fromStatus              | keyAction        |
      | In Progress             | Link to New Case |