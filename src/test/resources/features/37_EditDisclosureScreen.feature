#mvn clean verify -Dtags="@37" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cases
@EditDisclosureScreen
@AML
@Screens
@Workflows
@37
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
  @EBE000320-1896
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
    Then I can't see disclosure with saved id on Case Details Screen
    And I can see that disclosure with saved id status changed in DB to "Disclosure Deleted"
#    And I can see that disclosure with saved id is suppressed from case in DB
    And I am on Main Menu
    And I log out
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
    And I am on Main Menu
    And I log out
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
  @EBE000320-1874
  Scenario: Verify that it is possible to send the disclosure in status New for approval
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value          |
      | Disclosure Status | New Disclosure |
    And I open the first not locked case from matching disclosures on EIM Search Disclosures screen
    And I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    And I save first editable disclosure id on Case Details screen
    And I start to edit first disclosure in case on Case Details screen
    And I click "Recommend for Approval" on key action section on Edit Disclosure screen
    Then I check that all users in the Approver dropdown have AML Supervisor role on EIM Submit Disclosure for Approval screen
    When I fill approval form with following data on EIM Submit Disclosure for Approval screen:
      | field    | value                       |
      | Reason   | Approval to Disclose        |
      | Approver | Disclosure Supervisor       |
      | Comment  | Comment to send to approver |
    Then I can see that disclosure with saved id is in status "Disclosure Pending Approval" on Case Details screen
    And I don't see any link on "Action" column in Disclosure Table on Case Details Screen
    When I click on link with text: "Case Details"
    Then I can see that case is in status "Disclosure Review" on Case Details screen
    When I am on Main Menu
    And I log out
    When I log into NetReveal as "AML Supervisor"
    And I am on Main Menu
    And I open menu item: "My Work->My Disclosures->Pending"
    Then I can see disclosure with saved id on My Pending Disclosure screen
    When I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    Then I can see notification with following data on Notifications screen:
      | First Line of Notification Text | From           |
      | Comment to send to approver     | admin lastname |
    And I am on Main Menu
    And I log out

  @37-6
  @Positive
  @Disclosures
  @ReworkDisclosure
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario: Verify that Approver is able to ask to rework the disclosure by using the 'Rework' button on Edit Disclosure screen when Disclosure is in status 'Disclosure Pending Approval'
    Given I open NetReveal Environment
    When I log into NetReveal as "AML Supervisor"
    And I am on Main Menu
    And I open menu item: "My Work->My Disclosures->Pending"
    And I save first editable disclosure id on My Pending Disclosures screen
    And I start editing the first not locked disclosure My Pending Disclosures screen
    And I click "Rework Disclosure" on key action section on Edit Disclosure screen
    And I fill rework form with following data on EIM Submit Disclosure for Rework screen:
      | field   | value          |
      | Reason  | Formatting     |
      | Comment | Rework Comment |
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "AML Investigator"
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value          |
      | Disclosure Status | New Disclosure |
    And I open the case with saved disclosure id from matching disclosures on EIM Search Disclosures screen
    Then I can see that case is in status "Disclosure Determined" on Case Details screen
    When I am on Main Menu
    And I open menu item: "My work->My Notifications->Inbox"
    Then I can see notification with following data on Notifications screen:
      | First Line of Notification Text | From           |
      | Rework Comment                  | AML Supervisor |

  @37-7
  @Positive
  @Disclosures
  @DeclineDisclosure
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario: Verify that Approver is able to decline the disclosure by using the 'Decline' button on Edit Disclosure screen when Disclosure is in status 'Disclosure Pending Approval'
    Given I open NetReveal Environment
    When I log into NetReveal as "AML Supervisor"
    And I am on Main Menu
    And I open menu item: "My Work->My Disclosures->Pending"
    And I save first editable disclosure id on My Pending Disclosures screen
    And I start editing the first not locked disclosure My Pending Disclosures screen
    And I click "Decline Disclosure" on key action section on Edit Disclosure screen
    And I fill decline form with following data on EIM Decline Disclosure screen:
      | field   | value           |
      | Reason  | Formatting      |
      | Comment | Decline Comment |
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "AML Investigator"
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value               |
      | Disclosure Status | Disclosure Declined |
    And I open the case with saved disclosure id from matching disclosures on EIM Search Disclosures screen
    Then I can see that case is in status "Under Investigation" on Case Details screen
    When I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    Then I can see that disclosure with saved id is in status "New Disclosure" on Case Details screen
    When I am on Main Menu
    And I open menu item: "My work->My Notifications->Inbox"
    Then I can see notification with following data on Notifications screen:
      | First Line of Notification Text | From           |
      | Decline Comment                 | AML Supervisor |

  @37-8
  @Positive
  @Disclosures
  @ApproveDisclosure
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario: Verify that Approver is able to approve the disclosure by using the 'Approve' button on Edit Disclosure screen when Disclosure is in status 'Disclosure Pending Approval'
    Given I open NetReveal Environment
    When I log into NetReveal as "AML Supervisor"
    And I am on Main Menu
    And I open menu item: "My Work->My Disclosures->Pending"
    And I save first editable disclosure id on My Pending Disclosures screen
    And I start editing the first not locked disclosure My Pending Disclosures screen
    And I click "Approve Disclosure" on key action section on Edit Disclosure screen
    And I fill approve form with following data on EIM Decline Disclosure screen:
      | field   | value              |
      | Reason  | Approve Disclosure |
      | Comment | Approve Comment    |
    And I am on Main Menu
    And I log out
    And I log into NetReveal as "AML Investigator"
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value               |
      | Disclosure Status | Disclosure Approved |
    And I open the case with saved disclosure id from matching disclosures on EIM Search Disclosures screen
    Then I can see that case is in status "Under Investigation" on Case Details screen
    When I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    Then I can see that disclosure with saved id is in status "Disclosure Review" on Case Details screen
    When I am on Main Menu
    And I open menu item: "My work->My Notifications->Inbox"
    Then I can see notification with following data on Notifications screen:
      | First Line of Notification Text | From           |
      | Approve Comment                 | AML Supervisor |


  @37-9
  @Positive
  @Disclosures
  @DisclosureScreens
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario: Verify that Edit Disclosure screen contains expected elements
    Given I open NetReveal Environment
    When I log into NetReveal as "AML Investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I provide and submit a search criteria on EIM Search Disclosures screen:
      | field             | value    |
      | Disclosure Status | <Status> |
    And I open the first not locked case from matching disclosures on EIM Search Disclosures screen
    And I click on link with text: "Content"
    And I click on link with text: "Disclosures"
    And I start to edit first disclosure in case on Case Details screen
    Then I assert that the title of the page contains: "Disclosure Narrative"
    And I assert that script dropdown have following options on Edit Disclosure screen:
      | Case Narrative |
    And I can see Key Actions section on Edit Disclosure screen
    And I see Explanation / Description text area on Edit Disclosure screen
    And I see button with label: "Cancel"
    And I see button with label: "Save"