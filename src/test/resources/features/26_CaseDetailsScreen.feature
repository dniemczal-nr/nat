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
    Then I assert that I am on Case Details screen and I see case is in status "Closed"
    When In Key Actions section I click on "Re-Open" button on Case Details screen
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that I am on Case Details screen and I see case is in status "Under Investigation"
    And I am on Main Menu
    And I log out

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
    Then I assert that I am on Case Details screen and I see case is in status "Awaiting Information"
    When In Key Actions section I click on "Info Received" button on Case Details screen
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that I am on Case Details screen and I see case is in status "Under Investigation"
    When In Key Actions section I click on "Create FinCEN Disclosure" button on Case Details screen
    Then I assert that the title of the page contains: "Disclosure"
    And I am on Main Menu
    And I log out

  @26-3
  @P2
  @Workflows
  @NetRevealSanity
  @Aml
  @ActionLinkToANewMinorGroup
  @Positive
  @EBE000320-978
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
    And I open audit log on Case Details screen
    And I provide and submit a search criteria on EIM Audit Log Search screen:
      | field                  | value                     |
      | Performed Between From | 01/05/2020                |
      | Action                 | Link to a New Minor Group |
      | Performed By           | admin lastname            |
    Then I assert that elements are displayed on list table on Case Audit Log page:
      | field        | value                                                |
      | Comment      | Linking Case(s) to Minor Group 'testMinorGroupAmlSa' |
      | Action       | Link to a New Minor Group                            |
      | Performed By | admin lastname                                       |
    When I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I provide and submit a search criteria on All Minor Groups screen:
      | field | value               |
      | Name  | testMinorGroupAmlSa |
    Then I assert that I see "testMinorGroupAmlSa" link in Matching Matching Minor Groups section
    And I am on Main Menu
    And I log out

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
  @EBE000320-1219
  @EBE000320-978
  Scenario: 26-4 Verify possibility of manually creating a case in EIM from My Cases menu item and linking it to an alert
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    When I create a new case with the following data:
      | field             | value                     |
      | Name              | AutoTestCase[26-4]        |
      | Description       | testest                   |
      | Type/Sub-Type     | Filtering Transactions    |
      | Organization Unit | Nordea Bank Denmark - CBB |
      | Due Date          | 01/01/2022                |
    Then I assert that I see "CFG-20009 - Workflow action completed" success message
    And I assert that the title of the page contains: "AutoTestCase[26-4]"
    When I note case identifier on Case Details screen
    And In Key Actions section I click on "Assign" button on Case Details screen
    And I search for "admin lastname" Name in Find User section on EIM Search User screen
    And I click on link with text: "admin lastname"
    And I populate mandatory fields on Action Comment Section and click Save button
    Then I assert that Case is assigned to "admin lastname" on Case Details screen
    When I am on Main Menu
    And I open menu item: "My Work->My Cases->My Active Cases"
    And I open case with saved case identifier on My Active Cases screen
    And I click link alert to case icon on Case Details screen
    And I search for alerts with following data on Eim Search Alerts screen:
      | field         | value                  |
      | Type/Sub-Type | Filtering Transactions |
    And I select first alert and save it's identifier on Eim Search Alerts screen
    And I add comment in Action Comment Section without changing Action on Save and click Save button
    Then I assert that I can see selected alert in Current Alerts tab on Case Details screen
    And I am on Main Menu
    And I log out

  @ignore
    @26-5
    @P2
    @Aml
    @Positive
    @Workflows
  Scenario Outline: 26-5 Verify that logged user with <User Role> role is able to to see cases in status 'Case QA'
    And I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value           |
      | Created Between (From) | 11/05/2011      |
      | Status                 | Case QA         |
      | Type/Sub-Type          | <Type/Sub-Type> |
    Then I assert that I see at least one case in Matching Cases section on All Cases screen
    And I am on Main Menu
    And I log out

    @EBE000320-1036
    Examples:
      | User Role             | Type/Sub-Type             |
      | AML Quality Assurance | AML - Suspicious Activity |

  @ignore
    @26-6
    @P3
    @Aml
    @Negative
    @Workflows
    @KeyActionsSection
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
    Then I assert that Key Actions section is empty on Case Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-1036
    @EBE000320-1924
    Examples:
      | User 1 Role | User 2 Role   | Case Name             | Type/Sub-Type             | Organization Unit   |
      | admin       | AML Read-Only | testAmlSaCaseReadOnly | AML - Suspicious Activity | Nordea Bank Finland |

    @EBE000320-3737
    Examples:
      | User 1 Role | User 2 Role                     | Case Name | Type/Sub-Type | Organization Unit   |
      | admin       | AML Read-Only Nordea Bank group | Test      | AML           | Nordea Bank Denmark |

  @26-7
  @EBE000320-1218
  @EBE000320-3402Regression
  @Positive
  @LinkCustomerToCase
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario: 26-7 Verify that logged user can Link Customer to AML Case
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    When I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[26-7]  |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I assert that I see "CFG-20009 - Workflow action completed" success message
    When I click on link with text: "Subjects"
    And I click on link with text: "Customers"
    And I click on link customer to case icon on Case Details screen
    And I provide and submit a search criteria on EIM Search Subjects screen:
      | field         | value    |
      | Customer Type | Personal |
      | Subject Type  | Customer |
    And I save first matched customer name on EIM Search Subjects screen
    And I select first matched customer and save its id on EIM Search Subjects screen
    Then I assert that the customer with saved name is linked to case on Case Details screen
    And I am on Main Menu
    And I log out

  @26-8
  @EBE000320-1218
  @EBE000320-3402Regression
  @Positive
  @LinkTransactionToCase
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario: 26-8 Verify that logged user can Link Transaction to AML Case
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[26-8]  |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I assert that I see "CFG-20009 - Workflow action completed" success message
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
    Then I assert that the transaction with saved ID is linked to case on Case Details screen
    And I am on Main Menu
    And I log out

  @26-9
  @EBE000320-1218
  @EBE000320-3402Regression
  @Positive
  @LinkAccountToCase
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario: 26-9 Verify that logged user can perform Link Transaction to AML Case
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[26-9]  |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I assert that I see "CFG-20009 - Workflow action completed" success message
    When I click on link with text: "Entities"
    And I click on link with text: "Accounts"
    And I click on link an account to the case on Case Details screen
    And I provide and submit a search criteria on EIM Search Accounts screen:
      | field        | value    |
      | Account Type | Currency |
    And I save first matched account name on EIM Search Accounts screen
    And I select first matched account on EIM Search Accounts screen
    Then I assert that the account with saved name is linked to case
    And I am on Main Menu
    And I log out

  @26-10
  @EBE000320-1218
  @EBE000320-3402Regression
  @Positive
  @Disclosures
  @CreateDisclosure
  @Functional
  @ignore
  @NetReveal
  @P2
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
    @EBE000320-1218
    @EBE000320-3402Regression
    @Negative
    @Disclosures
    @CreateDisclosure
    @Functional
    @ignore
    @NetReveal
    @P2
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

  @26-12
    @EBE000320-1218
    @EBE000320-3402Regression
    @Negative
    @Disclosures
    @CreateDisclosure
    @Functional
    @ignore
    @NetReveal
    @P2
  Scenario Outline: 26-12 Verify that logged user can't perform Create 'FINCEN' type disclousure action on AML case with <Status> status
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Status                 | <Status>   |
      | Created Between (From) | 01/05/2020 |
    And I open the first not locked case from the search results list on All Cases screen
    Then I assert that the case is in status "<Status>" on Case Details screen
    And I assert that I cannot see "<Create FinCEN Disclosure>" button in Key Actions sections on Case Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Status                |
      | Under Investigation   |
      | Awaiting Information  |
      | Closed                |
      | Case QA               |
      | Disclosure Determined |
      | Disclosure Review     |
      | Reported              |
      | Reported/Closed       |

  @26-13
  @EBE000320-1218
  @EBE000320-3402Regression
  @Positive
  @Disclosures
  @DisclosureScreens
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario: Verify that Case Details screen – Disclosures section contains expected elements
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value          |
      | Disclosure Status | New Disclosure |
    And I open the first not locked case from matching disclosures on EIM Search Disclosures screen
    When I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    Then I assert that I can see following columns in disclosures table on Case Details screen
      | Disclosure ID |
      | Date Created  |
      | Date Filed    |
      | Customer Name |
      | Created By    |
      | Status        |
      | Last Updated  |
      | Form          |
      | Action        |
    And I am on Main Menu
    And I log out

  @ignore
    @26-14
    @P2
    @AML
    @Permissions
    @Functional
    @Positive
  Scenario Outline: 26-14 Verify that user logged with <User Role> role can access Case Details screen from My Active Cases screen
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
    And I choose first matched user on EIM Search User screen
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
    Then I assert that the title of the page contains: "AML - Suspicious Activity Case"
    And I am on Main Menu
    And I log out

    @EBE000320-1036
    Examples:
      | User Role             | User Name                      |
      | AML Investigator      | aml_investigator lastname      |
      | AML Quality Assurance | aml_quality_assurance lastname |
    @EBE000320-1036
    @EBE000320-1933
    @EBE000320-1924
    Examples:
      | User Role     | User Name                 |
      | AML Read-Only | qa_aml_read_only lastname |
    @EBE000320-1036
    @EBE000320-1923
    Examples:
      | User Role      | User Name                  |
      | AML Supervisor | qa_aml_supervisor lastname |
    @EBE000320-1036
    @EBE000320-1922
    Examples:
      | User Role | User Name             |
      | Group CRO | qa_group_cro lastname |

  @ignore
    @26-15
    @P3
    @AML
    @Permissions
    @Functional
    @Positive
  Scenario Outline: 26-15 Verify that user logged with <User Role> role can access Case Details screen from All Cases screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value                     |
      | Created Between (From) | 04/04/2020                |
      | Type/Sub-Type          | AML - Suspicious Activity |
    And I open the first not locked case from the search results list on All Cases screen
    Then I assert that the title of the page contains: "AML - Suspicious Activity Case"
    And I am on Main Menu
    And I log out

    @EBE000320-1036
    Examples:
      | User Role             |
      | AML Investigator      |
      | AML Quality Assurance |
    @EBE000320-1036
    @EBE000320-1924
    @EBE000320-1933
    Examples:
      | User Role     |
      | AML Read-Only |
    @EBE000320-1036
    @EBE000320-1923
    Examples:
      | User Role      |
      | AML Supervisor |
    @EBE000320-1036
    @EBE000320-1922
    Examples:
      | User Role |
      | Group CRO |
    @EBE000320-3737
    Examples:
      | User Role                       |
      | AML Read-Only Nordea Bank group |

  @26-16
  @EBE000320-1218
  @EBE000320-3402Regression
  @EBE000320-3402
  @EBE000320-1892
  @Positive
  @Disclosures
  @DisclosureScreens
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario: Verify that there is no update action on Disclosed disclosure on reopened case
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value     |
      | Disclosure Status | Disclosed |
    And I open the first not locked case from matching disclosures on EIM Search Disclosures screen
    Then I assert that I cannot see "Create Disclosure" button in Key Actions sections on Case Details screen
    When In Key Actions section I click on "Re-Open" button on Case Details screen
    And I populate mandatory fields on Action Comment Section and click Save button
    And I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    Then I assert that I can't see link with text "Update"
    And I am on Main Menu
    And I log out

  @26-17
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 26-17 Verify that the "<User>" user cannot see the "<Action>" action button under the "<Tab>" tab on the AML Case Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click on tab with label: "<Tab>"
    Then I assert that I cannot see the "<Action>" action button on the AML Case Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab            | Action                                               |
      | AML Read-Only Nordea Bank group | Current Alerts | Attach new Note to selected alert(s)                 |
      | AML Read-Only Nordea Bank group | Current Alerts | Send notification                                    |
      | AML Read-Only Nordea Bank group | Current Alerts | Send Email                                           |
      | AML Read-Only Nordea Bank group | Current Alerts | Create new task and associate with selected alert(s) |
      | AML Read-Only Nordea Bank group | Current Alerts | Link an Alert to the Case                            |
      | AML Read-Only Nordea Bank group | Related Alerts | Attach new Note to selected alert(s)                 |
      | AML Read-Only Nordea Bank group | Related Alerts | Send notification                                    |
      | AML Read-Only Nordea Bank group | Related Alerts | Send Email                                           |
      | AML Read-Only Nordea Bank group | Related Alerts | Create new task and associate with selected alert(s) |
      | AML Read-Only Nordea Bank group | Related Alerts | Link alert(s) to a new case                          |
      | AML Read-Only Nordea Bank group | Related Alerts | Link selected alert(s) to the current case           |
      | AML Read-Only Nordea Bank group | Related Alerts | Link alert(s) to an existing case                    |
      | AML Read-Only Nordea Bank group | Related Alerts | Assign                                               |
      | AML Read-Only Nordea Bank group | Related Cases  | Add Note                                             |
      | AML Read-Only Nordea Bank group | Related Cases  | Send notification                                    |
      | AML Read-Only Nordea Bank group | Related Cases  | Send Email                                           |
      | AML Read-Only Nordea Bank group | Related Cases  | Create New Task                                      |
      | AML Read-Only Nordea Bank group | Related Cases  | Create New Minor Group on selected Cases             |
      | AML Read-Only Nordea Bank group | Related Cases  | Link to existing Minor Group                         |
      | AML Read-Only Nordea Bank group | Related Cases  | Assign                                               |
      | AML Read-Only Nordea Bank group | Related Cases  | Link another case to this case                       |
      | AML Read-Only Nordea Bank group | Transactions   | Create a new case on selected Transaction(s)         |
      | AML Read-Only Nordea Bank group | Transactions   | Link selected Transaction(s) to the current case     |
      | AML Read-Only Nordea Bank group | Transactions   | Link selected Transaction(s) to an existing case     |
      | AML Read-Only Nordea Bank group | Transactions   | Create a new alert on selected Transaction(s)        |
      | AML Read-Only Nordea Bank group | Transactions   | Link another Transaction to the Case                 |
      | AML Read-Only Nordea Bank group | Events         | Create a new case on selected Event(s)               |
      | AML Read-Only Nordea Bank group | Events         | Link selected Event(s) to the current case           |
      | AML Read-Only Nordea Bank group | Events         | Link selected Event(s) to an existing case           |
      | AML Read-Only Nordea Bank group | Events         | Create a new alert on selected Event(s)              |
      | AML Read-Only Nordea Bank group | Events         | Link another event to the Case                       |

  @26-18
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 26-18 Verify that the "<User>" user cannot see the "<Action>" action button in the "Case Details" section on the AML Case Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    Then I assert that I cannot see the "<Action>" action button on the AML Case Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Action              |
      | AML Read-Only Nordea Bank group | Update Case Details |
      | AML Read-Only Nordea Bank group | Change Case Type    |

  @26-19
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 26-19 Verify that the "<User>" user cannot click on the "<Action>" action button under the "<Tab>" tab on the AML Case Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click on tab with label: "<Tab>"
    Then I assert that the "<Action>" action button is inactive on the AML Case Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Tab           | Action                              |
      | AML Read-Only Nordea Bank group | Related Cases | Link selected cases to current case |
      | AML Read-Only Nordea Bank group | Subjects      | Link Customer                       |
      | AML Read-Only Nordea Bank group | Subjects      | Link Employee                       |
      | AML Read-Only Nordea Bank group | Subjects      | Link Associated Party               |
      | AML Read-Only Nordea Bank group | Narrative     | Save                                |

  @26-20
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @AddNoteAction
    @ActionUnavailable
  Scenario Outline: 26-20 Verify that the "<User>" user cannot perform the "Add Note" action in the "Assemble and View Case Information" section on the AML Case Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click on the Add Note action button in the Assemble and View Case Information section on the AML Case Details screen
    Then I assert that I cannot see the Save button in the Add Note pop-up window on the AML Case Details screen
    And I click on the Cancel button in the Add Note pop-up window on the AML Case Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @26-21
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @AddNoteAction
    @ActionUnavailable
  Scenario Outline: 26-21 Verify that the "<User>" user cannot perform the "Add Note" action under the "Notes" tab on the AML Case Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click on the Add Note action button under the Notes tab on the AML Case Details screen
    Then I assert that I cannot see the Save button in the Add Note pop-up window on the AML Case Details screen
    And I click on the Cancel button in the Add Note pop-up window on the AML Case Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @26-22
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @AddNoteAction
    @ActionUnavailable
  Scenario Outline: 26-22 Verify that the "<User>" user cannot perform the "<Action>" action under the "Subjects" tab on the AML Case Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
    And I open the first not locked case from the search results list on All Cases screen
    And I click on tab with label: "Subjects"
    And I click on the "<Action>" action button on the AML Case Details screen
    Then I assert that the "Submit" action button is inactive on the AML Case Details screen
    And I click on the Cancel button in the New Associated Party pop-up window on the AML Case Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Action                         |
      | AML Read-Only Nordea Bank group | Add Personal Associated Party  |
      | AML Read-Only Nordea Bank group | Add Corporate Associated Party |