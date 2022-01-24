#mvn clean verify -Dcucumber.filter.tags="@03_WlmCloseCaseFromUnderInvestigationStatus" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmCases
@03_WlmCloseCaseFromUnderInvestigationStatus

Feature: WLM - Permissions - 03 - Case - Close case from Under Investigation status

  Background:
    Given I open NetReveal Environment
#    When I log into NetReveal as "admin"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Cases->Create Case"
#    And I create WLM case with following data and save:
#      | field             | value                  |
#      | Name              | Beast Case Name        |
#      | Description       | Beast Case Description |
#      | Type/Sub-Type     | WLM                    |
#      | Organization Unit | Group                  |
#    Then I am logging out

  Scenario Outline: Checking if user with permissions can perform close case from Under Investigation status action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am searching for all Cases in status "Under Investigation" and type "WLM" on All Cases Page
    And I select the first not locked Case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I link Alert to current Case in Current Alerts tab on Case Details Page
    And I click key action type: "Close" on Case Details Page
    Then I see following values in dropdown field
      | VALUE                               | DROPDOWN FIELD NAME |
      | Recipient not Identified            | REASON_CODE         |
      | Client Not Identified               | REASON_CODE         |
      | Origin of funds not identified      | REASON_CODE         |
      | Destination of funds not identified | REASON_CODE         |
      | No economic justification           | REASON_CODE         |
      | Schema Not Identified               | REASON_CODE         |
      | Recipient Identified                | REASON_CODE         |
      | Client Identified                   | REASON_CODE         |
      | Origin of Funds Identified          | REASON_CODE         |
      | Destination Of Funds Identified     | REASON_CODE         |
      | Economic Justification              | REASON_CODE         |
      | Schema Identified                   | REASON_CODE         |
      | Other                               | REASON_CODE         |
    When I enter the comment on Action Comment Section on Case Details Page
    Then I assert that Case status is "Closed" on Case Details Page
    When I search remembered Alert ID using subsearcher on Case Details Page
    And I wait for end of the processing
    Then I assert that Alert with remembered id is present on Case Details Page
    When I select remembered Alert on Case Details Page
    Then I assert that Alert status is "Linked Closed" on Alert Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |