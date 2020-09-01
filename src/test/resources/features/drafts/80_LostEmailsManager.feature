#mvn clean verify -Dtags="@80" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0732 -Dheadless=true
#mvn clean verify -Dtags="@80-3a" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247 -Dheadless=false
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@80-3a" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@LostEmailsManager
@EBE000320-2299
@ignore
@NetReveal
@P2
@80

Feature: Tests for Lost Emails Manager - new feature

  Background:
    Given I open NetReveal Environment

  @80-1
  Scenario: Verifying if user with correct permission can access Group Work -> Lost Email Manager screen
    When I log into NetReveal as "qa_lost_emails_manager_1"
    And I am on Main Menu
    Then I assert that I can open menu item: "Group Work->Lost Emails Manager"
    And I assert I don't see
    When I open menu item: "Group Work->Lost Emails Manager"
    Then I assert that screen ID of the page contains: "NORD_Email_Manager"
    And I am on Main Menu
    And I log out

  @80-2
  Scenario: Verifying if user with incorrect permission cannot access Group Work -> Lost Email Manager screen
    When I log into NetReveal as "qa_lost_emails_l2_investigator_1a"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "Group Work->Lost Emails Manager"
    And I am on Main Menu
    And I log out

  @80-3a-h
  Scenario: Sending e-mail by performing Request Transaction Information workflow
    When I log into NetReveal as "qa_lost_emails_l2_investigator_1a"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | L2 Pending             |
      | Organization Unit      | Nordea Bank Poland     |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Request Information" with comment "test" and click Save button on Alert Details WLM SEPA screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I click button with label: "Request Transaction Information"
    Then I assert that screen ID of the page contains: "SelectReasonAndComment_Email"
    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    When I click button with label: "Save"
    Then I assert that screen ID of the page contains: "EmailWizzard_RequestTxnInfo"
    When I fill fields in Compose Mail section on Request Transaction Info wizard screen
      | field | value                                                     |
      | To    | investigator-dragondev@iedc1nkmdevv0519.dublin.norkom.com |
      | Body  | automated test                                            |
    And I set Include Match Information to "Yes" on Request Transaction Info wizard screen
    And I click button with label: "Save"
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I log out

  @80-3a
  Scenario: Linking lost e-mail without attachments to the alert in status Active
    When I log into NetReveal as "qa_lost_emails_manager_1"
    And I am on Main Menu
    And I open menu item: "Group Work->Lost Email Manager"
    Then I assert that screen ID of the page contains: "NORD_Email_Manager"
    When I search for active alert ID in body of the emails without attachments and save it on Lost Email Manager screen
    And I check and save status for saved alert ID in database
    And I select saved email from Email Manager table on Lost Emails Manager screen
    And I click button with label: "Add to alert"
    Then I assert that screen ID of the page contains: "NORD_Email_Manager_1"
    When I search for an alert by previously stored alert identifier on Lost Emails Manager Search Alerts screen
    And I open first alert from search results list on Lost Emails Manager Search Alerts screen
    Then I assert that screen ID of the page contains: "LinkEmailToAlert"
    When I enter a comment "automated test for linking lost e-mail without attachment with active alert" and submit on Common NetReveal screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I assert that screen ID of the page contains: "AlertDetails"
    And I click on tab with label: "Email"
    Then I assert that email with saved email date is present on Alert Details screen
    When I click on tab with label: "Attached Files"
    Then I assert that there are no email attachments on Alert Details screen
    When I click on tab with label: "Audit Log"
    Then I assert there is an audit log entry that contains comment "Email added manually with comment: automated test for linking lost e-mail without attachment with active alert" on Alert Details screen
    And I assert that saved alert status is unchanged in database
    And I am on Main Menu
    And I log out

  @80-3b-h
  Scenario: Sending e-mail by performing Request Transaction Information workflow
    When I log into NetReveal as "qa_lost_emails_l2_investigator_1b"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Inactive               |
      | Status                 | L2 Released            |
      | Organization Unit      | Nordea Bank Poland     |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I click on tab with label: "Email"
    And I click button with description: "Send email via EIM Form"
#    will be implemented in iteration 26:
#    Then I assert that subject field is not editable in Compose Mail section on Request Transaction Info wizard screen
    When I fill fields in Compose Mail section on Request Transaction Info wizard screen
      | field | value                                            |
      | To    | jarek.burtnik@iedc1nkmdevv0519.dublin.norkom.com |
      | Body  | inactive alert test                              |
    And I click button with label: "Save"
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I am on Main Menu
    And I log out

  @80-3b
  Scenario: Linking lost e-mail without attachments to the alert in status Inactive
    When I log into NetReveal as "qa_lost_emails_manager_1"
    And I am on Main Menu
    And I open menu item: "Group Work->Lost Emails Manager"
    Then I assert that screen ID of the page contains: "NORD_Email_Manager"
    When I search for inactive alert ID in body of the emails without attachments and save it on Lost Email Manager screen
    And I check and save status for saved alert ID in database
    And I select saved email from Email Manager table on Lost Emails Manager screen
    And I click button with label: "Add to alert"
    Then I assert that screen ID of the page contains: "NORD_Email_Manager_1"
    When I search for an alert by previously stored alert identifier on Lost Emails Manager Search Alerts screen
    And I open first alert from search results list on Lost Emails Manager Search Alerts screen
    Then I assert that screen ID of the page contains: "LinkEmailToAlert"
    When I enter a comment "automated test for linking lost e-mail without attachment with inactive alert" and submit on Common NetReveal screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I assert that screen ID of the page contains: "AlertDetails"
    And I click on tab with label: "Email"
    Then I assert that email with saved email date is present on Alert Details screen
    When I click on tab with label: "Attached Files"
    Then I assert that there are no email attachments on Alert Details screen
    When I click on tab with label: "Audit Log"
    Then I assert there is an audit log entry that contains comment "Email added manually with comment: automated test for linking lost e-mail without attachment with inactive alert" on Alert Details screen
    And I assert that saved alert status is unchanged in database
    And I am on Main Menu
    And I log out

  @80-4
  Scenario: Linking lost e-mail with attachments to the alert in status Active
    When I log into NetReveal as "qa_lost_emails_manager_1"
    And I am on Main Menu
    And I open menu item: "Group Work->Lost Email Manager"
    Then I assert that screen ID of the page contains: "NORD_Email_Manager"
    When I search for active alert ID in body of the emails with attachments and save it on Lost Email Manager screen
    And I check and save status for saved alert ID in database
    And I select saved email from Email Manager table on Lost Emails Manager screen
    And I click button with label: "Add to alert"
    Then I assert that screen ID of the page contains: "NORD_Email_Manager_1"
    When I search for an alert by previously stored alert identifier on Lost Emails Manager Search Alerts screen
    And I open first alert from search results list on Lost Emails Manager Search Alerts screen
    Then I assert that screen ID of the page contains: "LinkEmailToAlert"
    When I enter a comment "automated test for linking lost e-mail with attachment(s) with active alert" and submit on Common NetReveal screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I assert that screen ID of the page contains: "AlertDetails"
    And I click on tab with label: "Email"
    Then I assert that email with saved email date is present on Alert Details screen
    When I click on tab with label: "Attached Files"
    Then I assert that there are email attachments on Alert Details screen
    When I click on tab with label: "Audit Log"
    Then I assert there is an audit log entry that contains comment "Email added manually with comment: automated test for linking lost e-mail with attachment(s) with active alert" on Alert Details screen
    And I assert that saved alert status is unchanged in database
    And I am on Main Menu
    And I log out

  @80-5
  Scenario: Verifying the content of Lost Emails Manager screen
    When I log into NetReveal as "qa_lost_emails_manager_1"
    And I am on Main Menu
    And I open menu item: "Group Work->Lost Emails Manager"
    Then I assert that screen ID of the page contains: "XXX"
    And I assert that following columns are present on Lost Emails Manager screen:
    And I assert that Email Body column contains button View as a hyperlink on Lost Emails Manager screen
      #And I assert that button with label "<any>" is not present on Common NetReveal screen
    And I assert that button with label "Add to alert" is present on Common NetReveal screen
    And I am on Main Menu
    And I log out

  @80-6
  Scenario: Verifying if email form has not editable subject
    #dodac dla ponizszego uzytkownika jakis e-mail ktory mozna zweryfikowac w @80-1a, np. @80-1a@test.norkom
    When I log into NetReveal as "qa_lost_emails_l2_investigator_1a"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | L2 Pending             |
      | Organization Unit      | Nordea Bank Poland     |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Request Transaction Information" with comment "test" and click Save button on Alert Details WLM SEPA screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    When I click button with label: "Request Transaction Information"
    Then I assert that screen ID of the page contains: "SelectReasonAndComment_Email"
    When I click button with label: "Save"
    Then I assert that screen ID of the page contains: "EmailWizzard_RequestTxnInfo"
#    below step is not implemented because it was moved to iteration 26:
#    And I assert that subject field is not editable in Compose Mail section on Request Transaction Info wizard screen
    And I am on Main Menu
    And I log out

  @80-7
  Scenario Outline: Verifying if user with correct permission can access only L2 and L3 alerts but with no permissions to actions on Alert Details screen
    When I log into NetReveal as "qa_lost_emails_manager_1"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
      | Organization Unit      | Nordea Bank Poland     |
    # sprawdzic czy trzeba tutaj dac first not locked alert (bo akcje moga byc wyszarzone i nieklikalne, gdy alert jest zablokowany przez kogos innego)
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    And I assert that Key Actions section is empty on Alert Details screen
    And I am on Main Menu
    And I log out
    Examples:
      | Status     |
      | L2 Pending |
      | L3 Pending |

  @80-8
  Scenario Outline: Verify that the Lost Emails Manager related groups contains all required roles
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "<Group>" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role   | Domain   | Organization Unit   |
      | <Role> | <Domain> | <Organization Unit> |
    And I am on Main Menu
    And I log out
    Examples:
      | Group | Role | Domain | Organization Unit |

  @80-9
  @Positive
  Scenario Outline: Verify that user with Lost Emails Manager related role can access certain screens, and cannot see any other screens
    #zrobic tez negative do tego scenariusza
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I select a group with name: "<Group>" on the Groups screen
    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
      | Role   | Domain   | Organization Unit   |
      | <Role> | <Domain> | <Organization Unit> |
    And I am on Main Menu
    And I log out
    Examples:
      | Group | Role | Domain | Organization Unit |

#    @80-10
#    @Positive
#    @Manual
#     Scenario: sprawdzic czy mozna otworzyc zalaczniki z alert details page dla maila poprzez klikniecie Open i pobranie maila w formacie .eml

#  @80-11 sprawdzic manualnie czy mozna otwierac zalaczniki z lost email manager screen

  # test sprawdzajacy czy mozna 10 zalacznikow przeslac?
  # sprawdzic czy mozna usunac zalaczniki