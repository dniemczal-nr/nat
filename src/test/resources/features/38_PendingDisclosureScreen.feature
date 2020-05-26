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
  @NetReveal
  @P2
  @EBE000320-1218
  Scenario: Verify that user with role AML Supervisor is able to perform 'Rework' mass action on Pending Disclosures
    When I log into NetReveal as "amlinvestigator"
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

  @38-4
  @Positive
  @Disclosures
  @Functional
  @ignore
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
    When I click on hyperlink from "Case Name" column on My Disclosures screen
    Then I assert that screen ID of the page contains: "CaseDetails"
    When I click on Back button on Common NetReveal screen
    And I click on hyperlink from "Action: Edit" column on My Disclosures screen
    Then I assert that screen ID of the page contains: "DisclosureWorflowApprover"
    When I click on Back button on Common NetReveal screen
    And I click on hyperlink from "Action: View Audit Log" column on My Disclosures screen
    Then I assert that screen ID of the page contains: "AuditLogs"
    When I am on Main Menu
    And I log out
