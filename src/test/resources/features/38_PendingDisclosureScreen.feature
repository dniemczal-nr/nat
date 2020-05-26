#mvn clean verify -Dtags="@38" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0732
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@38" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0422

@38
@Cases
@PendingDisclosureScreen
@AML
@Screens
@Workflows

Feature: 38 Pending Disclosures Screen

  Background:
    Given I open NetReveal Environment

  @38-1
  @Positive
  @Disclosures
  @ReworkActionOnDisclosures
  @Functional
  @ignore
  @draft
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario: Verify that user with role AML Supervisor is able to perform 'Rework' mass action on Pending Disclosures
    When I log into NetReveal as "amlinvestigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Disclosures->Pending"
    Then I assert that screen ID of the page contains: "MyDisclosuresList"
    When I save Disclosure ID values for first "2" not locked disclosures on My Disclosures screen
    And I select check boxes for saved disclosures on My Pending Disclosures screen
    And I assert that Pending Disclosures List contains column with name "Disclosure ID23123" on My Disclosures screen
#    And I click on "Rework" action button on My Pending Disclosures screen
#    Then I assert that the screen ID of the page contains: "SubmitForRework"
#    When I select "Missing/Incorrect Information" from Reason dropdown on Submit For Rework screen
#    And I enter a comment "automated test" and submit on Submit For Rework screen
#    Then I assert that the screen ID of the page contains: "PendingDisclosures"
#    And I assert that saved Disclosure Ids are not present anymore on My Pending Disclosures screen
    And I am on Main Menu
    And I log out
#
#  @38-2
#  @Positive
#  @Disclosures
#  @DeclineActionOnDisclosures
#  @Functional
#  @ignore
#  @draft
#  @NetReveal
#  @P2
#  @EBE000320-1218
#  Scenario: Verify that user with role AML Supervisor is able to perform 'Decline' mass action on Pending Disclosures
#    When I log into NetReveal as "AML Supervisor"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Disclosures->Pending"
#    Then I assert that screen ID of the page contains: "MyDisclosuresList"
#    When I save Disclosure ID values for first "1" disclosures on My Pending Disclosures screen
#    And I select check box for first "1" disclosures on My Pending Disclosures screen
#    And I click on "Decline" action button on My Pending Disclosures screen
#    Then I assert that screen ID of the page contains: "DeclineDisclosure"
#    When I select "More investigation required" from Reason dropdown on Decline Disclosure screen
#    And I enter a comment "automated test for decline disclosure" and submit on Decline Disclosure screen
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    When I am on Main Menu
#    And I open menu item: "Group Work-> All Disclosures"
#    And I search for saved Disclosures IDs and I assert their disclosure status is "Disclosure Declined" on Search Disclosures screen
#    And I search for saved Disclosures IDs and I assert their cases statuses are "Under Investigation" on Case Details screen
#    When I search for saved Disclosures IDs and I save user credentials of creator on Search Disclosures screen
#    And I click on "My Notifications" button on Search Disclosures screen
#    And I click on Sent Items button on My Notifications screen
#    Then I assert that notification was sent to saved user credentials on Sent Notifications creen
#    And I assert that sent notifications contains "automated test for decline disclosure" text on Sent Notifications/Sent Notifications Details screen
#    When I am on Main Menu
#    And I log out
#
#  @38-3
#  @Positive
#  @Disclosures
#  @ApproveActionOnDisclosures
#  @Functional
#  @ignore
#  @draft
#  @NetReveal
#  @P2
#  @EBE000320-1218
#  Scenario: Verify that user with role AML Supervisor is able to perform 'Approve' mass action on Pending Disclosures
#    When I log into NetReveal as "AML Supervisor"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Disclosures->Pending"
#    Then I assert that screen ID of the page contains: "MyDisclosuresList"
#    When I save Disclosure ID values for first "1" disclosures on My Pending Disclosures screen
#    And I select check box for first "1" disclosures on My Pending Disclosures screen
#    And I click on "Approve" action button on My Pending Disclosures screen
#    Then I assert that screen ID of the page contains: "ApproveDisclosure"
#    When I select "More investigation required" from Reason dropdown on Approve Disclosure screen
#    And I enter a comment "automated test for approve disclosure" and submit on Approves creen
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    When I am on Main Menu
#    And I open menu item: "Group Work-> All Disclosures"
#    And I search for saved Disclosures IDs and I assert their disclosure status is "Disclosure Approved" on Search Disclosures screen
#    And I search for saved Disclosures IDs and I assert their cases statuses are "Disclosure Review" on Case Details screen
#    When I search for saved Disclosures IDs and I save user credentials of creator on Search Disclosures screen
#    And I click on "My Notifications" button on Search Disclosures screen
#    And I click on Sent Items button on My Notifications screen
#    Then I assert that notification was sent to saved user credentials on Sent Notifications creen
#    And I assert that sent notifications contains "automated test for approve disclosure" text on Sent Notifications/Sent Notifications Details screen
#    When I am on Main Menu
#    And I log out

  @38-4
  @Positive
  @Disclosures
  @Functional
  @ignore
  @draft
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario: Verify that user with role AML Supervisor is able to access Pending Disclosures screen and that screen contains expected elements
    When I log into NetReveal as "amlinvestigator"
    And I am on Main Menu
    And I open menu item: "My Work->My Disclosures->Pending"
    Then I assert that screen ID of the page contains: "MyDisclosuresList"
    And I assert that toolbar contains button with name "Approve" on My Disclosures screen
    And I assert that toolbar contains button with name "Decline" on My Disclosures screen
    And I assert that toolbar contains button with name "Rework" on My Disclosures screen
    And I assert that toolbar contains button with label "Export to CSV" on My Disclosures screen
    And I assert that Pending Disclosures List contains column with name "Disclosure ID" on My Disclosures screen
    And I assert that Pending Disclosures List contains column with name "Date Created" on My Disclosures screen
    And I assert that Pending Disclosures List contains column with name "Main Subject" on My Disclosures screen
    And I assert that Pending Disclosures List contains column with name "Case Name" on My Disclosures screen
    And I assert that Pending Disclosures List contains column with name "Created By" on My Disclosures screen
    And I assert that Pending Disclosures List contains column with name "Last Updated" on My Disclosures screen
    #TODO: Type column is not available at the moment on DEV environment, uncomment when feature is ready
#    And I assert that Pending Disclosures List contains column with name "Type" on My Disclosures screen
    And I assert that Pending Disclosures List contains column with name "Form" on My Disclosures screen
    And I assert that Pending Disclosures List contains two columns with name "Action" on My Disclosures screen
    #TODO: uncomment below line(s) when feature is ready to test (data with required elements is provided)
#    And I assert that table contains hyperlink in cell for "Main Subject" column on My Disclosures screen
    And I assert that table contains hyperlink in cell for "Case Name" column on My Disclosures screen
    And I assert that table contains hyperlink in cell for "Action: Edit" column on My Disclosures screen
    And I assert that table contains hyperlink in cell for "Action: View Audit Log" column on My Disclosures screen
    #TODO: uncomment below line(s) when feature is ready to test (data with required elements is provided)
#    When I click on hyperlink from "Main Subject" subject column on My Disclosures screen
#    Then I assert that screen ID of the page contains: "XXX"
#    When I click on Back button on Common NetReveal screen
    And I click on hyperlink from "Case Name" column on My Disclosures screen
    Then I assert that screen ID of the page contains: "CaseDetails"
    When I click on Back button on Common NetReveal screen
    And I click on hyperlink from "Action: Edit" column on My Disclosures screen
    Then I assert that screen ID of the page contains: "DisclosureWorflowApprover"
    When I click on Back button on Common NetReveal screen
    And I click on hyperlink from "Action: View Audit Log" column on My Disclosures screen
    Then I assert that screen ID of the page contains: "AuditLogs"
    When I am on Main Menu
    And I log out

#  @38-5
#  @Negative
#  @Disclosures
#  @Functional
#  @ignore
#  @NetReveal
#  @P2
#  @EBE000320-1218
#  Scenario: Verify that user with role AML Investigator is not able to access Pending Disclosures screen
#    When I log into NetReveal as "AML Investigator"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Disclosures->Pending"
#    Then I assert that screen ID of the page does not contain: "MyDisclosuresList"
#    And I assert error message with text: "XXX" is present on Common NetReveal screen
#    When I am on Main Menu
#    And I log out