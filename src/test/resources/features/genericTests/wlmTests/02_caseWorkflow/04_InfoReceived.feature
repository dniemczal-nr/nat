#mvn clean verify -Dcucumber.filter.tags="@04_WlmInfoReceived" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmCases
@04_WlmInfoReceived

Feature: WLM - Permissions - 04 - Case - Info Received

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create WLM case with following data and save:
      | field             | value                  |
      | Name              | Beast Case Name        |
      | Description       | Beast Case Description |
      | Type/Sub-Type     | WLM                    |
      | Organization Unit | Group                  |
    And I click key action type: "Request Info" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    And I wait, refresh and check status with name: "Awaiting Information"
    Then I am logging out

  Scenario Outline: Checking if user with permissions can perform Info Received action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Awaiting Information" and type "WLM" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Info Received" on Case Details Page
    Then I see following values in dropdown field
      | VALUE                               | DROPDOWN FIELD NAME |
      | Information Received                | REASON_CODE         |
    When I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Under Investigation" on Case Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |