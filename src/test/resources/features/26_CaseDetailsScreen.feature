#mvn clean verify -Dtags="@26" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0623

@26
@CaseDetailsScreen
@NetReveal
@Cases

Feature: 26 Case Details Screen

  Background:
    Given I open NetReveal Environment

  @26-1
  @P1
  @Workflows
  @NetRevealSanity
  @Sanctions&PEP
  @ActionClose
  @ActionReOpen
  @Positive
  Scenario: 26-1 Close and re-open Sanctions & PEP case
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | testCasePep         |
      | Description       | testCasePep         |
      | Type/Sub-Type     | Sanctions & PEP     |
      | Organization Unit | Nordea Bank Finland |
      | Due Date          | 01/01/2022          |
    And In Key Actions section I click on "Assign" button on Case Details screen
    And I search for "admin lastname" Name in Find User section
    And I click on link with text: "admin lastname"
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that Case is assigned to "admin lastname"
    When In Key Actions section I click on "Close" button on Case Details screen
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I am on Case Details screen and I see case is in status "Closed"
    When In Key Actions section I click on "Re-Open" button on Case Details screen
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I am on Case Details screen and I see case is in status "Under Investigation"
    When I am on Main Menu
    Then I log out

  @26-2
  @P1
  @Workflows
  @NetRevealSanity
  @FilteringTransactions
  @ActionRequestInfo
  @ActionInfoReceived
  @ActionCreateFinCenDisclosure
  @Positive
  Scenario: 26-2 Filtering Transactions case workflow
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | testCasePep         |
      | Description       | testCasePep         |
      | Type/Sub-Type     | Sanctions & PEP     |
      | Organization Unit | Nordea Bank Finland |
      | Due Date          | 01/01/2022          |
    And In Key Actions section I click on "Assign" button on Case Details screen
    And I search for "admin lastname" Name in Find User section
    And I click on link with text: "admin lastname"
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that Case is assigned to "admin lastname"
    When In Key Actions section I click on "Request Info" button on Case Details screen
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I am on Case Details screen and I see case is in status "Awaiting Information"
    When In Key Actions section I click on "Info Received" button on Case Details screen
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I am on Case Details screen and I see case is in status "Under Investigation"
    When In Key Actions section I click on "Create FinCEN Disclosure" button on Case Details screen
    Then I assert that the title of the page contains: "Disclosure"
    When I am on Main Menu
    Then I log out

  @26-3
  @P1
  @Workflows
  @NetRevealSanity
  @Aml
  @ActionLinkToANewMinorGroup
  @Positive
  Scenario: 26-3 Link an AML - Suspicious Activity case to a New Minor Group
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | testCaseAmlSa             |
      | Description       | testCaseAmlSa             |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    And In Key Actions section I click on "Assign" button on Case Details screen
    And I search for "admin lastname" Name in Find User section
    And I click on link with text: "admin lastname"
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that Case is assigned to "admin lastname"
    When In Key Actions section I click on "Link to a New Minor Group" button on Case Details screen
    And I create a new Minor Group with following data:
      | field             | value                     |
      | Name              | testMinorGroupAmlSa       |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I provide and submit a search criteria on All Minor Groups screen:
      | field | value               |
      | Name  | testMinorGroupAmlSa |
    Then I see "testMinorGroupAmlSa" link in Matching Matching Minor Groups section
    When I am on Main Menu
    Then I log out

  @26-5
  @P2
  @Aml
  @Positive
  @Workflows
  @EBE000320-1520
  Scenario Outline: 26-5 Verify that logged user with <User2> role is able to to see cases in status 'Case QA'
    When I log into NetReveal as "<User1>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | testCaseAmlSa             |
      | Description       | testCaseAmlSa             |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
      | Risk              | High                      |
    And In Key Actions section I click on "Close" button on Case Details screen
    And I populate mandatory fields on Action Comment Section and click Save button
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "<User2>"
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field  | value   |
      | Status | Case QA |
    Then I see at least one case in Matching Cases section
    And I am on Main Menu
    And I log out

    Examples:
      | User1 | User2 |
      | pioz  | pioz  |
#      | pioz  | AML Quality Assurance |

  @26-6
  @P2
  @Aml
  @Negative
  @Workflows
  @KeyActionsSection
  @EBE000320-1520
  Scenario Outline: 26-6 Verify that user logged with <User2> role can't perform any workflow action on cases
    When I log into NetReveal as "<User1>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | testCaseAmlSa             |
      | Description       | testCaseAmlSa             |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "<User2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field             | value                     |
      | Case Name         | testCaseAmlSa%            |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    And I open the first not locked case from the search results list
    Then Key Actions section is empty on Case Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User1 | User2 |
      | pioz  | pioz  |
#      | pioz  | AML Read Only |