#mvn clean verify -Dcucumber.filter.tags="@02_WlmRequestInfo" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmCases
@02_WlmRequestInfo

Feature: WLM - Permissions - 02 - Case - Request Info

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
    Then I am logging out

  Scenario Outline: Checking if user with permissions can perform request info action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation" and type "WLM" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Request Info" on Case Details Page
    Then I see following values in dropdown field
      | VALUE                        | DROPDOWN FIELD NAME |
      | Further Information Required | REASON_CODE         |
    When I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Awaiting Information" on Case Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |