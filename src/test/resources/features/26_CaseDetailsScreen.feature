#mvn clean verify -Dtags="@26" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@26

Feature: 26 Case Details Screen

  Background:
    Given I open NetReveal Environment

  @26-10
  @Sanity
  @Sanity26-10
  @Positive
  @Disclosures
  @CreateDisclosure
  @Functional
  @EBE000320-1218
  @EBE000320-3402Regression
  Scenario: 26-10 Verify that logged user can Create 'NORDEA' type disclousure action on AML case (Under Investigation -> Disclosure Determined)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[26-10] |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I assert that I see "CFG-20009 - Workflow action completed" success message
    And I assert that the case is in status "Under Investigation" on Case Details screen
    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
    And I click on link with text: "Continue"
    And I create disclosure with following data on Create Disclosure screen:
      | field                     | value               |
      | Script                    | Case Narrative      |
      | Explanation / Description | AutoTestDisc[26-10] |
    Then I assert that the case is in status "Disclosure Determined" on Case Details screen
    When I click on link with text: "Case Details"
    Then I assert that case description is equal to "AutoTestDisc[26-10]" on Case Details screen
    When I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    Then I assert that I can see following data in disclosures tab on Case Details screen
      | Created By     | Status         |
      | admin lastname | New Disclosure |
    And I am on Main Menu
    And I log out

    @26-11
    @Negative
    @Disclosures
    @CreateDisclosure
    @Functional
    @EBE000320-1218
    @EBE000320-3402Regression
  Scenario Outline: 26-11 Verify that logged user can't perform Create 'NORDEA' type disclousure action on S&P case with <Status> status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Type/Sub-Type          | AML        |
      | Status                 | <Status>   |
      | Created Between (From) | 01/05/2020 |
    And I open the first not locked case from the search results list on All Cases screen
    Then I assert that the case is in status "<Status>" on Case Details screen
    And I assert that I cannot see "Create Disclosure" button in Key Actions sections on Case Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Status                |
      | Awaiting Information  |
      | Closed                |
      | Case QA               |
      | Disclosure Determined |
      | Disclosure Review     |
      | Reported              |
      | Reported/Closed       |

  @26-12
  @CSS
  @Sanity
  @Sanity26-12
  @Positive
  @Disclosures
  @CreateDisclosure
  @Functional
  @EBE000320-1218
  @EBE000320-3402Regression
  Scenario: 26-10 Verify that logged user can Create 'NORDEA' type disclousure action on S&P case (Under Investigation -> Disclosure Determined)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[26-10] |
      | Description       | desc                |
      | Type/Sub-Type     | Sanctions & PEP     |
      | Organization Unit | Nordea Bank Finland |
    Then I assert that I see "CFG-20009 - Workflow action completed" success message
    And I assert that the case is in status "Under Investigation" on Case Details screen
    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
    And I click on link with text: "Continue"
    And I create disclosure with following data on Create Disclosure screen:
      | field                     | value               |
      | Script                    | Case Narrative      |
      | Explanation / Description | AutoTestDisc[26-10] |
    Then I assert that the case is in status "Disclosure Determined" on Case Details screen
    When I click on link with text: "Case Details"
    Then I assert that case description is equal to "AutoTestDisc[26-10]" on Case Details screen
    When I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    Then I assert that I can see following data in disclosures tab on Case Details screen
      | Created By     | Status         |
      | admin lastname | New Disclosure |
    And I am on Main Menu
    And I log out

    @26-13
    @CSS
    @Negative
    @Disclosures
    @CreateDisclosure
    @Functional
    @EBE000320-1218
    @EBE000320-3402Regression
  Scenario Outline: 26-11 Verify that logged user can't perform Create 'NORDEA' type disclousure action on AML case with <Status> status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Type/Sub-Type          | AML        |
      | Status                 | <Status>   |
      | Created Between (From) | 01/05/2020 |
    And I open the first not locked case from the search results list on All Cases screen
    Then I assert that the case is in status "<Status>" on Case Details screen
    And I assert that I cannot see "Create Disclosure" button in Key Actions sections on Case Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Status                |
      | Awaiting Information  |
      | Closed                |
      | Case QA               |
      | Disclosure Determined |
      | Disclosure Review     |
      | Reported              |
      | Reported/Closed       |