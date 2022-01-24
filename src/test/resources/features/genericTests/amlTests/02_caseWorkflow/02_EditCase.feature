#mvn clean verify -Dcucumber.filter.tags="@02_AmlEditCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AmlSa
@AmlSaCases
@02_AmlEditCase

Feature: AML - Permissions - 02 - Case - Edit Case

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create case with following data and save:
      | field             | value                     |
      | Name              | Beast Case Name           |
      | Description       | Beast Case Description    |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Group                     |
    Then I am logging out

  Scenario Outline: Checking if user with permissions can edit case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation" and type "AML - Suspicious Activity" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I edit case details with following data and update:
      | field                  | value                               |
      | Name                   | Case Name Update Test               |
      | Description            | Beast Case Name Update Test         |
      | Organization Unit      | Shared                              |
      | Category               | Cheque                              |
      | Sub-Category           | Large volume of cheque transactions |
      | Risk                   | Medium                              |
      | Alternative Identifier | Alternative Id Update Test          |
      | Due Date               | 01/01/2030                          |
    And I wait for end of the processing
    Then I assert that case details have following data:
      | field                  | value                       |
      | Name                   | Case Name Update Test       |
      | Description            | Beast Case Name Update Test |
      | Organization Unit      | Shared                      |
      | Category               | Mule Account                |
      | Sub-Category           | High Velocity Transfers     |
      | Risk                   | Medium                      |
      | Alternative Identifier | Alternative Id Update Test  |
      | Due Date               | 01/01/2030                  |
    When I click on Audit button on Case Details Page
    And I select date from on Case Audit Page
    And I wait for end of the processing
    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Comment      | Update Case Details |
      | Performed By | System User         |
      | Action       | Update Case Details |
      | From Status  | Under Investigation |
      | To Status    | Under Investigation |
      | Reason       | Update Required     |

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |