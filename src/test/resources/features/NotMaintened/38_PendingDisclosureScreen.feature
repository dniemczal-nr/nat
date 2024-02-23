#mvn clean verify -Dtags="@38" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0732
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@38" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0422
# do not work
@38
@Cases
@PendingDisclosureScreen
@AML
@Screens
@Workflows

Feature: 38 Pending Disclosures Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @38-1
  @Positive
  @Disclosures
  @ReworkActionOnDisclosures
  @Functional
  @NetReveal
  @P2
  @EBE000320-1218
  @EBE000320-3402Regression
  Scenario: Verify that user with role MLRO is able to perform 'Rework' mass action on Pending Disclosures
    When I log into NetReveal as "mlro"
    And I am on Main Menu
    And I open menu item: "My Work->My Disclosures->Pending"
    Then I assert that screen ID of the page contains: "MyDisclosuresList"
    When I save Disclosure ID values for first "1" not locked disclosures on My Disclosures screen
    And I select check boxes for saved disclosures on My Pending Disclosures screen
    And I click on "Rework" action button on My Pending Disclosures screen
    Then I assert that screen ID of the page contains: "SubmitForRework"
    When I select "Missing/Incorrect Information" from Reason dropdown on Submit Disclosure For Rework screen
    And I enter a comment "automated test" and submit on Submit Disclosure For Rework screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I assert that screen ID of the page contains: "MyDisclosuresList"
    And I assert that saved Disclosure Ids are not present anymore on My Pending Disclosures screen
    And I am on Main Menu
    And I log out

  @ignore
  @38-2
  @Positive
  @Disclosures
  @DeclineActionOnDisclosures
  @Functional
  @NetReveal
  @P2
  @EBE000320-1218
  @EBE000320-3402Regression
  Scenario: Verify that user with role MLRO is able to perform 'Decline' mass action on Pending Disclosures
    When I log into NetReveal as "mlro"
    And I am on Main Menu
    And I open menu item: "My Work->My Disclosures->Pending"
    Then I assert that screen ID of the page contains: "MyDisclosuresList"
    When I save Disclosure ID values for first "1" not locked disclosures on My Disclosures screen
    And I save case name values for first "1" not locked disclosures on My Disclosures screen
    And I select check boxes for saved disclosures on My Pending Disclosures screen
    And I click on "Decline" action button on My Pending Disclosures screen
    Then I assert that screen ID of the page contains: "DeclineDisclosure"
    When I select "More investigation required" from Reason dropdown on Decline Disclosure screen
    And I enter a comment "automated test for decline disclosure" and submit on Decline Disclosure screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    Then I assert that screen ID of the page contains: "SearchDisclosures"
    And I assert that saved disclosures statuses are "Disclosure Declined" on Search Disclosures screen
    And I assert that cases statuses of saved disclosures are "Under Investigation" on Search Disclosures screen
    When I save user credentials for current disclosure on Search Disclosures screen
    And I click on "My Notifications" button on Search Disclosures screen
    And I click on "Sent Items" button on My Notifications screen
    Then I assert that notification was sent to saved user on Sent Notifications screen
    And I assert that sent notification contains "automated test for decline disclosure" text on Sent Notifications screen
    And I am on Main Menu
    And I log out

  @ignore
  @38-3
  @Positive
  @Disclosures
  @ApproveActionOnDisclosures
  @Functional
  @NetReveal
  @P2
  @EBE000320-1218
  @EBE000320-3402Regression
  Scenario: Verify that user with role MLRO is able to perform 'Approve' mass action on Pending Disclosures
    When I log into NetReveal as "mlro"
    And I am on Main Menu
    And I open menu item: "My Work->My Disclosures->Pending"
    Then I assert that screen ID of the page contains: "MyDisclosuresList"
    When I save Disclosure ID values for first "1" not locked disclosures on My Disclosures screen
    And I save case name values for first "1" not locked disclosures on My Disclosures screen
    And I select check boxes for saved disclosures on My Pending Disclosures screen
    And I click on "Approve" action button on My Pending Disclosures screen
    Then I assert that screen ID of the page contains: "ApproveDisclosure"
    When I select "Approve Disclosure" from Reason dropdown on Approve Disclosure screen
    And I enter a comment "automated test for approve disclosure" and submit on Approve Disclosure screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    Then I assert that screen ID of the page contains: "SearchDisclosures"
    And I assert that saved disclosures statuses are "Disclosure Approved" on Search Disclosures screen
    And I assert that cases statuses of saved disclosures are "Disclosure Review" on Search Disclosures screen
    When I save user credentials for current disclosure on Search Disclosures screen
    And I click on "My Notifications" button on Search Disclosures screen
    And I click on "Sent Items" button on My Notifications screen
    Then I assert that notification was sent to saved user on Sent Notifications screen
    And I assert that sent notification contains "automated test for approve disclosure" text on Sent Notifications screen
    And I am on Main Menu
    And I log out

  @ignore
  @38-4
  @Positive
  @Disclosures
  @Functional
  @NetReveal
  @P2
  @EBE000320-1218
  @EBE000320-3402Regression
  Scenario: Verify that user with role MLRO is able to access Pending Disclosures screen and that screen contains expected elements
    When I log into NetReveal as "mlro"
    And I am on Main Menu
    And I open menu item: "My Work->My Disclosures->Pending"
    Then I assert that screen ID of the page contains: "MyDisclosuresList"
    And I assert that toolbar contains buttons with following names on My Disclosures screen:
      | Approve |
      | Decline |
      | Rework  |
    And I assert that toolbar contains button with label "Export to CSV" on My Disclosures screen
    And I assert that disclosures table contains columns with following names on My Disclosures screen:
      | Disclosure ID   |
      | Date Created  1 |
      | Main Subject    |
      | Case Name       |
      | Created By      |
      | Last Updated    |
      | Form            |
    And I assert that Pending Disclosures List contains two columns with name "Action" on My Disclosures screen
    And I assert that table contains hyperlinks in cells for following columns on My Disclosures screen:
      | Case Name              |
      | Action: Edit           |
      | Action: View Audit Log |
#      | Main Subject           |
    #TODO: uncomment below line(s) when feature is ready to test (development is done)
#    When I click on hyperlink from "Main Subject" subject column on My Disclosures screen
#    Then I assert that screen ID of the page contains: "TODO:enter screen ID here when development is done"
#    When I click on Back button on Common NetReveal screen
    When I click on hyperlink from "Case Name" column on My Disclosures screen
    Then I assert that screen ID of the page contains: "CaseDetails"
    When I click on Back button on Common NetReveal screen
    And I click on hyperlink from "Action: Edit" column on My Disclosures screen
    Then I assert that screen ID of the page contains: "DisclosureWorflowApprover"
    When I click on Back button on Common NetReveal screen
    And I click on hyperlink from "Action: View Audit Log" column on My Disclosures screen
    Then I assert that screen ID of the page contains: "AuditLogs"
    And I am on Main Menu
    And I log out

  @ignore
  @38-5
  @Negative
  @Disclosures
  @Functional
  @NetReveal
  @P2
  @EBE000320-1218
  @EBE000320-3402Regression
  Scenario: Verify that user with role AML Investigator is not able to access Pending Disclosures screen
    When I log into NetReveal as "AML Investigator"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "My Work->My Disclosures"
    And I log out

  @38-7
  @Positive
  @Disclosures
  @DisclosureScreens
  @EBE000320-1901
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-1936
  Scenario: Verify that default sort order is asc by 'CREATE_DATE' on My Pending Disclosures
    When I log into NetReveal as "mlro"
    And I am on Main Menu
    And I open menu item: "My Work->My Disclosures->Pending"
    Then I assert that I see that disclosures are in asc order by "Date Created" column on My Pending Disclosures
    And I am on Main Menu
    And I log out