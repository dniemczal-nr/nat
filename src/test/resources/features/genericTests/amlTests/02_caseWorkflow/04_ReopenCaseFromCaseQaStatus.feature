#mvn clean verify -Dcucumber.filter.tags="@04_AmlReopenCaseFromCaseQaStatus" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AmlSa
@OOTB_AML
@AmlSaCases
@04_AmlReopenCaseFromCaseQaStatus

Feature: AML - Permissions - 04 - Case - Reopen case from Case Qa status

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
    And I click key action type: "Close" on Case Details Page
    And I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Closed" on Case Details Page
    When I am getting Case ID from main content on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I search for stored Case ID on All Cases Page
    Then I assert that QA review automated action have changed the Case status to Case QA on All Cases Page
    And I am logging out

  Scenario Outline: Checking if user with permissions can perform Reopen from Case Qa action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Case QA" and type "AML - Suspicious Activity" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I click key action type: "Re-Open" on Case Details Page
    Then I see following values in dropdown field
      | VALUE                                             | DROPDOWN FIELD NAME |
      | Additional Information Received From Other Source | REASON_CODE         |
      | Additional Information Received From Business     | REASON_CODE         |
      | Additional Alert                                  | REASON_CODE         |
      | Other                                             | REASON_CODE         |
    When I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Under Investigation" on Case Details Page
    
    Examples:
      | user  |
      | admin |
