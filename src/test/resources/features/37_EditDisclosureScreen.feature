#mvn clean verify -Dtags="@37" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cases
@EditDisclosureScreen
@AML
@Screens
@Workflows
Feature: 37 Edit Disclosure Screen

  @37-1
  @Positive
  @Disclosures
  @EditDisclosure
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario Outline: Verify that logged user with <User Role> role can edit disclosure in status <Status>
    Given I open NetReveal Environment
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value    |
      | Disclosure Status | <Status> |
    And I open the first not locked case from matching disclosures on EIM Search Disclosures screen
    And I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    And I start to edit first disclosure in case on Case Details screen
    And I edit disclosure with following values on Disclosure Narrative screen
      | field                     | value                     |
      | Script                    | Case Narrative            |
      | Explanation / Description | 37-1 <User Role> <Status> |
    Then I can see that case description is equal to "37-1 <User Role> <Status>" on Case Details screen

    Examples:
      | User Role        | Status                      |
      | AML Investigator | New Disclosure              |
      | AML Supervisor   | New Disclosure              |
      | AML Supervisor   | Disclosure Pending Approval |

  @37-2
  @Positive
  @Disclosures
  @EditDisclosure
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario: Verify that logged user with <AML Supervisor> role can edit disclosure in status <Disclosure Pending Approval> from Pending Disclosures screen
    Given I open NetReveal Environment
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Pending Disclosures"
    And I start editing the first not locked disclosure My Pending Disclosures screen
    And I edit disclosure with following values on Disclosure Narrative screen
      | field                     | value          |
      | Script                    | Case Narrative |
      | Explanation / Description | 37-2 Test      |
    Then I can see that case description is equal to "37-2 Test" on Case Details screen

  @37-3
  @Positive
  @Disclosures
  @DeleteDisclosure
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario Outline: Verify that logged user with <User Role> role can delete disclosure in status New
    Given I open NetReveal Environment
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    When I create a new case with the following data:
      | field             | value               |
      | Name              | AutoTestCase[37-3]  |
      | Description       | desc                |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Finland |
    Then I see "CFG-20009 - Workflow action completed" success message
    When In Key Actions section I click on "Create Disclosure" button on Case Details screen
    And I create disclosure with following data on Create Disclosure screen:
      | field                     | value                    |
      | Script                    | Case Narrative           |
      | Explanation / Description | AutoTestDisclosure[37-3] |
    And I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    And I save first editable disclosure id on Case Details screen
    And I start to edit first disclosure in case on Case Details screen
    And I click "Delete Disclosure" on key action section on Edit Disclosure screen
    Then I can see that disclosure with saved id is in status "Disclosure Deleted" on Case Details screen
    And I can see that disclosure with saved id status changed in DB to "Disclosure Deleted"
    And I can see that disclosure with saved id is suppressed from case in DB


    Examples:
      | User Role        |
      | AML Investigator |
      | AML Supervisor   |

  @37-4
  @Negative
  @Disclosures
  @DeleteDisclosure
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario Outline: Verify that disclosure in status <Status> can not be deleted
    Examples:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value    |
      | Disclosure Status | <Status> |
    And I open the first not locked case from matching disclosures on EIM Search Disclosures screen
    And I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    And I start to edit first disclosure in case on Case Details screen
    And I cannot see "Delete Disclosure" button in Key Actions section on Edit Disclosure screen
    Examples:
      | Status                      |
      | Disclosure Pending Approval |
      | Disclosure Declined         |
      | Disclosure Approved         |
      | Disclosed                   |


  @37-5
  @Positive
  @Disclosures
  @RecommendDisclosureForApproval
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario: Verify that it is possible to send the disclosure in status New for approval
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value            |
      | Disclosure Status | <New Disclosure> |
    And I open the first not locked case from matching disclosures on EIM Search Disclosures screen
    And I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    And I save first editable disclosure id on Case Details screen
    And I start to edit first disclosure in case on Case Details screen
    And I click "Recommend for Approval" on key action section on Edit Disclosure screen
    Then I check that all users in the Approver dropdown have supervisor permissions on EIM Submit Disclosure for Approval screen
    When I fill approval form with following data on EIM Submit Disclosure for Approval screen:
      | field    | value                       |
      | Reason   | Approval to Disclose        |
      | Approver | Disclosure Supervisor       |
      | Comment  | Comment to send to approver |
    Then I can see that disclosure with saved id is in status "Disclosure Pending Approval" on Case Details screen
    When I am on Main Menu
    And I log out
    When I log into NetReveal as "Disclosure Supervisor"
    And I am on Main Menu
    And I open menu item: "My Work->My Disclosures->Pending"
    Then I can see disclosure with saved id on My Pending Disclosure screen
    When I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    Then I can see notification with following data on Notifications screen:
      | First Line of Notification Text | From           |
      | Comment to send to approver     | admin lastname |

