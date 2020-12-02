#mvn clean verify -Dtags="@80" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0732 -Dheadless=true
#mvn clean verify -Dtags="@80-3a" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247 -Dheadless=false
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@80-3a" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

#  @80-6
#  Scenario: Verifying if email form has not editable subject
#    When I log into NetReveal as "qa_lost_emails_l2_investigator_1a"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value                  |
#      | Created Between (From) | 01/01/2000             |
#      | Data Source            | SWIFT_MX               |
#      | Alert Source           | Real Time              |
#      | Type/Sub-Type          | Filtering Transactions |
#      | Active/Inactive        | Active                 |
#      | Status                 | L2 Pending             |
#      | Organization Unit      | Nordea Bank Poland     |
#    And I open first alert from search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "RTAlertDetails"
#    When I set Outcome to "Request Transaction Information" with comment "test" and click Save button on Alert Details WLM SEPA screen
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    When I click button with label: "Request Transaction Information"
#    Then I assert that screen ID of the page contains: "SelectReasonAndComment_Email"
#    When I click button with label: "Save"
#    Then I assert that screen ID of the page contains: "EmailWizzard_RequestTxnInfo"
##    below step is not implemented because it was moved to iteration 26:
##    And I assert that subject field is not editable in Compose Mail section on Request Transaction Info wizard screen
#    And I am on Main Menu
#    And I log out

#  Lost email related group does not exists yet, we have only role
#  @80-7
#  Scenario Outline: Verify that Lost Emails Manager related group contains all required roles
#    When I log into NetReveal as "admin"
#    And I am on Main Menu
#    And I open menu item: "Administration->Authentication->Groups"
#    And I select a group with name: "<Group>" on the Groups screen
#    Then I assert that the following roles are present in the Roles tab on the Group Details screen:
#      | Role   | Domain   | Organization Unit   |
#      | <Role> | <Domain> | <Organization Unit> |
#    And I am on Main Menu
#    And I log out
#    Examples:
#      | Group | Role | Domain | Organization Unit |


#    @80-10
#    @Positive
#    @Manual
#     Scenario: sprawdzic czy mozna otworzyc zalaczniki z alert details page dla maila poprzez klikniecie Open i pobranie maila w formacie .eml
#               sprawdzic czy mozna pobierac i otwierac zalaczniki bezposrednio z listy załączników

#  @80-11 sprawdzic manualnie czy mozna otwierac zalaczniki z lost email manager screen

  # test sprawdzajacy czy mozna 10 zalacznikow przeslac?
  # sprawdzic czy mozna usunac zalaczniki