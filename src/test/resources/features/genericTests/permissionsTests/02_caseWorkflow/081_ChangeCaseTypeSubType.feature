#mvn clean verify -Dcucumber.filter.tags="@GEN_081_ChangeCaseTypeSubType" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#No DATA - Case - AML - Under Investigation

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@GEN_081_ChangeCaseTypeSubType
@ignore

Feature: Permissions - 081 - Case - Change Case Type/Sub-Type

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can remove document
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value               |
      | Status        | Under Investigation |
      | Type/Sub-Type | AML                 |
      | Assigned to   | admin               |
    And I select the first not locked Case on All Cases Page
    And I make sure that Case has description on all Cases Page
    And I get Case Type/Sub-Type on Case Details Page
    And I change Case Type on Case Details Page
    Then I assert that Case has remembered Type/Sub-Type on Case Details Page
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                |
      | Status        | Awaiting Information |
      | Type/Sub-Type | AML                  |
      | Assigned to   | admin                |
    And I select the first not locked Case on All Cases Page
    And I make sure that Case has description on all Cases Page
    And I get Case Type/Sub-Type on Case Details Page
    And I change Case Type on Case Details Page
    Then I assert that Case has remembered Type/Sub-Type on Case Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |