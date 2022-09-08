#mvn clean verify -Dcucumber.filter.tags="@50_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmAlerts
@WlmTf
@50_Assign
@TESTAUTOAI-656
@JenkinsBG

Feature: WLM - TF - 050 - Case - Assign the Case to a NetReveal user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Assign the Case to a NetReveal user on Case Details Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new WLM case with following data and save
      | field             | value                 |
      | Name              | Create Case Test      |
      | Description       | Beast Create Case     |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | Group                 |
    Then I see successfully created Case on case Details Page
    When I click key action type: "Assign" on Case Details Page
    And I select user "TF Supervisor" to whom the Case will be assigned on Case Details Page
    And I continue action choosing reason "<reason>" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is assigned to "TF Supervisor" on Case Details Page

    Examples:
      | user  | reason                           |
      | admin | Case Officer Absent              |
      | admin | Case Officer Left                |
      | admin | Case Officer return from absence |
      | admin | Change in responsibility         |

  Scenario Outline: Assign the Case to a NetReveal user on All Case Page (mass action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                 |
      | Type/Sub-Type | Transaction Filtering |
      | Status        | Under Investigation   |
      | Date From     | 01/05/2009            |
    And I select first available Case checkbox on all Cases Page
    And I assign case to user "TF Supervisor" (mass action) with reason "<reason>" on All Cases Page
    Then I assert that first Case is assigned to "TF Supervisor" on All Cases Page

    Examples:
      | user  | reason                           |
      | admin | Case Officer Absent              |
      | admin | Case Officer Left                |
      | admin | Case Officer return from absence |
      | admin | Change in responsibility         |