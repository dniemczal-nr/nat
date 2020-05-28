#mvn clean verify -Dtags="@26" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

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
    And I search for "admin lastname" Name in Find User section on EIM Search User screen
    And I click on link with text: "admin lastname"
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that Case is assigned to "admin lastname" on Case Details screen
    When In Key Actions section I click on "Close" button on Case Details screen
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I am on Case Details screen and I see case is in status "Closed"
    When In Key Actions section I click on "Re-Open" button on Case Details screen
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I am on Case Details screen and I see case is in status "Under Investigation"
    When I am on Main Menu
    Then I log out

  @26-2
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
    And I search for "admin lastname" Name in Find User section on EIM Search User screen
    And I click on link with text: "admin lastname"
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that Case is assigned to "admin lastname" on Case Details screen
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
    And I search for "admin lastname" Name in Find User section on EIM Search User screen
    And I click on link with text: "admin lastname"
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that Case is assigned to "admin lastname" on Case Details screen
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

  @ignore
  @26-4
  @P2
  @EIM
  @ManualCase
  @NetRevealSanity
  @Positive
  @OpenJDK
  @CreateCase
  @ActionLinkAnAlertToTheCase
  @MyCases
  @Functional
  @NetReveal
  @ActionOnSave
  @EBE000320-1428
  @EBE000320-1247
  Scenario: Verify possibility of manually creating a case in EIM from My Cases menu item
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    When I create a new case with the following data:
      | field             | value                     |
      | Name              | AutoTestCase[AML]         |
      | Description       | testest                   |
      | Type/Sub-Type     | Filtering Transactions    |
      | Organization Unit | Nordea Bank Denmark - CBB |
      | Due Date          | 01/01/2022                |
    Then I see "CFG-20009 - Workflow action completed" success message
    And I assert that the title of the page contains: "AutoTestCase[AML]"
    When I note case name on Case Details screen
    And In Key Actions section I click on "Assign" button on Case Details screen
    And I search for "admin lastname" Name in Find User section on EIM Search User screen
    And I click on link with text: "admin lastname"
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that Case is assigned to "admin lastname" on Case Details screen
    When I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    And I open case with saved case name on My Active Cases screen
    And I click link alert to case icon on Case Details screen
    And I search for alerts with following data on Eim Search Alerts screen:
      | field         | value                  |
      | Type/Sub-Type | Filtering Transactions |
    And I select first alert and save it's identifier on Eim Search Alerts screen
    And I add comment in Action Comment Section without changing Action on Save and click Save button
    Then I can see selected alert in Current Alerts tab on Case Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @26-5
  @P2
  @Aml
  @Positive
  @Workflows
  @EBE000320-1520
  @1520-Workflows1
  Scenario Outline: 26-5 Verify that logged user with <User 2 Role> role is able to to see cases in status 'Case QA'
    When I log into NetReveal as "<User 1 Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | <Case Name>         |
      | Description       | <Case Name>         |
      | Type/Sub-Type     | <Type/Sub-Type>     |
      | Organization Unit | <Organization Unit> |
      | Risk              | High                |
    And In Key Actions section I click on "Close" button on Case Details screen
    And I populate mandatory fields on Action Comment Section and click Save button
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "<User 2 Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field             | value               |
      | Case Name         | <Case Name>         |
      | Status            | Case QA             |
      | Type/Sub-Type     | <Type/Sub-Type>     |
      | Organization Unit | <Organization Unit> |
    Then I see at least one case in Matching Cases section on All Cases screen
    And I am on Main Menu
    And I log out

    Examples:
      | User 1 Role | User 2 Role           | Case Name       | Type/Sub-Type             | Organization Unit   |
      | admin       | AML Quality Assurance | testAmlSaCaseQa | AML - Suspicious Activity | Nordea Bank Finland |

  @ignore
  @26-6
  @P2
  @Aml
  @Negative
  @Workflows
  @KeyActionsSection
  @EBE000320-1520
  @1520-Workflows1
  Scenario Outline: 26-6 Verify that user logged with <User 2 Role> role can't perform any workflow action on cases
    When I log into NetReveal as "<User 1 Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | <Case Name>         |
      | Description       | <Case Name>         |
      | Type/Sub-Type     | <Type/Sub-Type>     |
      | Organization Unit | <Organization Unit> |
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "<User 2 Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field             | value               |
      | Case Name         | <Case Name>         |
      | Type/Sub-Type     | <Type/Sub-Type>     |
      | Organization Unit | <Organization Unit> |
    And I open the first not locked case from the search results list on All Cases screen
    Then Key Actions section is empty on Case Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User 1 Role | User 2 Role   | Case Name             | Type/Sub-Type             | Organization Unit   |
      | admin       | AML Read-Only | testAmlSaCaseReadOnly | AML - Suspicious Activity | Nordea Bank Finland |

  @26-7
  @EBE000320-1218
  @Positive
  @LinkCustomerToCase
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario Outline: Verify that logged user with "<User Role>" role can perform Link Customer to AML Case
    Given I open NetReveal Environment
    And I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    When I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[26-7]  |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I see "CFG-20009 - Workflow action completed" success message
    When I click on link with text: "Subjects"
    And I click on link with text: "Customers"
    And I click on link customer to case icon on Case Details screen
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field         | value    |
      | Customer Type | Personal |
    And I save first matched customer name on EIM Search Subjects screen
    And I select first matched customer on EIM Search Subjects screen
    Then I can see that customer with saved name is linked to case on Case Details screen
    Examples:
      | User Role        |
      | AML Investigator |
      | AML Supervisor   |

  @26-8
  @EBE000320-1218
  @Positive
  @LinkTransactionToCase
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario Outline: Verify that logged user with "<User Role>" role can perform Link Transaction to AML Case
    Given I open NetReveal Environment
    And I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    When I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[26-8]  |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I see "CFG-20009 - Workflow action completed" success message
    When I click on link with text: "Entities"
    And I click on link with text: "Transactions"
    And I click on link another transaction to the case on Case Details screen
    And I provide and submit a search criteria on EIM Search Transactions screen:
      | field      | value   |
      | Value From | 0       |
      | Value To   | 1000000 |
    And I save first matched transaction id on EIM Search Transactions screen
    And I select first matched transaction on EIM Search Transactions screen
    And I click on link with text: "Entities"
    And I click on link with text: "Transactions"
    Then I can see that transaction with saved id is linked to case on Case Details screen
    Examples:
      | User Role        |
      | AML Investigator |
      | AML Supervisor   |

  @26-9
  @EBE000320-1218
  @Positive
  @LinkAccountToCase
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario Outline: Verify that logged user with "<User Role>" role can perform Link Transaction to AML Case
    Given I open NetReveal Environment
    And I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    When I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[26-9]  |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I see "CFG-20009 - Workflow action completed" success message
    When I click on link with text: "Entities"
    And I click on link with text: "Accounts"
    And I click on link an account to the case on Case Details screen
    And I provide and submit a search criteria on EIM Search Accounts screen:
      | field         | value    |
      | Customer Type | Personal |
    And I save first matched account name on EIM Search Accounts screen
    And I select first matched account on EIM Search Accounts screen
    Then I can see that account with saved name is linked to case
    Examples:
      | User Role        |
      | AML Investigator |
      | AML Supervisor   |

  @26-10
  @EBE000320-1218
  @Positive
  @Disclosures
  @CreateDisclosure
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario Outline: Verify that logged user with <User Role> role can perform Create 'NORDEA' type disclousure action on AML case (<Status Before> -> <Status After>)
    Given I open NetReveal Environment
    And I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    When I create a new case with the following data:
      | field             | value                           |
      | Name              | AutoTestCase[26-10] <User Role> |
      | Description       | desc                            |
      | Type/Sub-Type     | AML                             |
      | Organization Unit | Nordea Bank Finland             |
    Then I see "CFG-20009 - Workflow action completed" success message
    And I can see that case is in status "<Status Before>" on Case Details screen
    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
    And I create disclosure with following data on Create Disclosure screen:
      | field                     | value                           |
      | Script                    | Case Narrative                  |
      | Explanation / Description | AutoTestDisc[26-10] <User Role> |
    Then I can see that case is in status "<Status After>" on Case Details screen
    And I can see that case description is equal to "AutoTestDisc[26-10] <User Role>" on Case Details screen
    When I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    Then I can see following data in disclosures tab on Case Details screen
      | Created By       | Status         |
      | <User Full Name> | New Disclosure |

    Examples:
      | User Role        | Status Before       | Status After          | User Full Name   |
      | AML Investigator | Under Investigation | Disclosure Determined | AML Investigator |
      | AML Supervisor   | Under Investigation | Disclosure Determined | AML Supervisor   |

  @26-11
  @EBE000320-1218
  @Negative
  @Disclosures
  @CreateDisclosure
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario Outline: (OUTLINE) Verify that logged user with <User Role> role can't perform Create 'NORDEA' type disclousure action on AML case with <Status> status
    Given I open NetReveal Environment
    And I log into NetReveal as "<User Role>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field  | value    |
      | Status | <Status> |
    And I open the first not locked case from the search results list on All Cases screen
    Then I can see that case is in status "<Status>" on Case Details screen
    And I cannot see "<Create Disclosure>" button in Key Actions sections on Case Details screen

    Examples:
      | User Role        | Status                |
      | AML Investigator | Awaiting Information  |
      | AML Supervisor   | Awaiting Information  |
      | AML Investigator | Closed                |
      | AML Supervisor   | Closed                |
      | AML Investigator | Case QA               |
      | AML Supervisor   | Case QA               |
      | AML Investigator | Disclosure determined |
      | AML Supervisor   | Disclosure determined |
      | AML Investigator | Disclosure Review     |
      | AML Supervisor   | Disclosure Review     |
      | AML Investigator | Reported              |
      | AML Supervisor   | Reported              |
      | AML Investigator | Reported/Closed       |
      | AML Supervisor   | Reported/Closed       |

  @26-12
  @EBE000320-1218
  @Negative
  @Disclosures
  @CreateDisclosure
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario Outline: (OUTLINE) Verify that logged user with <User Role> role can't perform Create 'FINCEN' type disclousure action on AML case with <Status> status
    Given I open NetReveal Environment
    And I log into NetReveal as "<User Role>"
    And I am on Main Menu
    When I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field  | value    |
      | Status | <Status> |
    And I open the first not locked case from the search results list on All Cases screen
    Then I can see that case is in status "<Status>" on Case Details screen
    And I cannot see "<Create FinCEN Disclosure>" button in Key Actions sections on Case Details screen
    Examples:
      | User Role        | Status                |
      | AML Investigator | Under Investigation   |
      | AML Supervisor   | Under Investigation   |
      | AML Investigator | Awaiting Information  |
      | AML Supervisor   | Awaiting Information  |
      | AML Investigator | Closed                |
      | AML Supervisor   | Closed                |
      | AML Investigator | Case QA               |
      | AML Supervisor   | Case QA               |
      | AML Investigator | Disclosure determined |
      | AML Supervisor   | Disclosure determined |
      | AML Investigator | Disclosure Review     |
      | AML Supervisor   | Disclosure Review     |
      | AML Investigator | Reported              |
      | AML Supervisor   | Reported              |
      | AML Investigator | Reported/Closed       |
      | AML Supervisor   | Reported/Closed       |


  @26-13
  @EBE000320-1218
  @Positive
  @Disclosures
  @DisclosureScreens
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario: Verify that Case Details screen – Disclosures section contains expected elements
    Given I open NetReveal Environment
    And I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    When I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[26-13] |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I see "CFG-20009 - Workflow action completed" success message
    When I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    Then I can see following columns in disclosures table on Case Details screen
      | Disclosure ID |
      | Date Created  |
      | Date Filed    |
      | Created By    |
      | Status        |
      | Last Updated  |
      | Form          |

  @ignore
  @26-14
  @1520-Workflows1
  Scenario Outline: 26-7 Verify that user logged with <User Role> role can access Case Details screen from My Active Cases screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value                     |
      | Created Between (From) | 04/04/2020                |
      | Type/Sub-Type          | AML - Suspicious Activity |
    And I open the first not locked case from the search results list on All Cases screen
    And In Key Actions section I click on "Assign" button on Case Details screen
    And I search for "<User Name>" Name in Find User section on EIM Search User screen
    And I click on link with text: "<User Name>"
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that Case is assigned to "<User Name>" on Case Details screen
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    And I provide and submit a search criteria on My Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
    And I open the first not locked case from the search results list on All Cases screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

    Examples:
      | User Role             | User Name                      |
      | Group CRO Role        | group_cro_lastname             |
      | AML Supervisor        | aml_supervisor_lastname        |
      | AML Read-Only         | aml_read_only_lastname         |
      | AML Quality Assurance | aml_quality_assurance_lastname |
      | AML Investigator      | aml_investigator_lastname      |

  @ignore
  @26-15
  @1520-Workflows1
  Scenario Outline: 26-8 Verify that user logged with <User Role> role can access Case Details screen from All Cases screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value                     |
      | Created Between (From) | 04/04/2020                |
      | Type/Sub-Type          | AML - Suspicious Activity |
    And I open the first not locked case from the search results list on All Cases screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

    Examples:
      | User Role             |
      | Group CRO Role        |
      | AML Supervisor        |
      | AML Read-Only         |
      | AML Quality Assurance |
      | AML Investigator      |