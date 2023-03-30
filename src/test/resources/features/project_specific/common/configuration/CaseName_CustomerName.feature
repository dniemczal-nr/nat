@all
@common
@P2
@CaseName_CustomerName
Feature: [BASE][P2] Case Name related to the Linked Customer

  Background:
    Given I open environment

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
    @DNBPLATMIG-3213
  Scenario Outline: [AC S1][AC S3] Created a Case on WLM alert, but the Customer is not Implicated automatically (Link to New Case)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "test", type: "<domain>", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I click AML Key Action button with label: "Link To New Case"
    And I store value in field: "CASE_NAME"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    Then I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    When I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    Then I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    Then I logout from application

    Examples:
      | domain                    | customer        |
      | AML - Suspicious Activity | SAMI ELSSEID    |
      | AML - Manual              | URSULA CORBERTO |
      | AML - Employee            | JEREMY CLARCSON |


  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
    @DNBPLATMIG-3213
  Scenario Outline: [AC S1][AC S3] Created a Case on WLM alert, but the Customer is not Implicated automatically (Link to New CDD Case)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To New Case"
    And I store value in field: "CASE_NAME"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    When I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    Then I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    Then I logout from application

    Examples:
      | domain                    | status |
      | CDD - Customer Acceptance | New    |
      | CDD - Employee            | New    |
#      | CDD - ODD                 | New    |
#      | ODD - Employee            | New    |


  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
    @DNBPLATMIG-3213
  Scenario Outline: [AC S1][AC S3] Created a Case on WLM alert, but the Customer is not Implicated automatically (Link to New WLM Case)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To New Case"
    And I store value in field: "CASE_NAME"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    When I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    Then I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    Then I logout from application

    Examples:
      | domain                | status |
      | WLM - Sanctions & PEP | New    |
      | WLM - Employee        | New    |
#      | WLM - Filtering Transactions | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1] Created a Case on WLM alert, but the Customer is not Implicated automatically (Link To Current Case with main Customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "test", type: "AML - Employee", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Alert with alertDescription: "test", type: "AML - Manual", organizationUnit: "Norway LC", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "MOUNIR YARRAYA"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click AML Key Action button with label: "Link To Current Case"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I see value: "No" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Default" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear filters on interactive section
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I enter value: "MOUNIR YARRAYA" to filter field: "Name"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status | customer          |
      | AML - Suspicious Activity | Triage | HENRY CAVILL      |
      | AML - Manual              | Triage | CYRIL ALLEN CYRIL |
      | AML - Employee            | Triage | PATRICK CHINAMASA |
#      | AML - External            | Triage ||

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1] Created a Case on WLM alert, but the Customer is not Implicated automatically (Link To Current CDD/ODD Case with main Customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "MOUNIR YARRAYA"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To Current Case"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I see value: "No" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Default" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear filters on interactive section
    And I enter value: "MOUNIR YARRAYA" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status |
      | CDD - Customer Acceptance | New    |
      | CDD - Employee            | New    |
#      | CDD - ODD                 | New    |
#      | ODD - Employee            | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1] Created a Case on WLM alert, but the Customer is not Implicated automatically (Link To Current WLM Case with main Customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "MOUNIR YARRAYA"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To Current Case"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I see value: "No" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Default" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear filters on interactive section
    And I enter value: "MOUNIR YARRAYA" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                | status |
      | WLM - Sanctions & PEP | New    |
      | WLM - Employee        | New    |
#      | WLM - Filtering Transactions | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1] Created a Case on WLM alert, but the Customer is not Implicated automatically (Link To Current Case without any Customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "test", type: "AML - Employee", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Alert with alertDescription: "test", type: "AML - Manual", organizationUnit: "Norway LC", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Alert with alertDescription: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway LC", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "<customer>" to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click AML Key Action button with label: "Link To Current Case"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status | customer               |
      | AML - Suspicious Activity | Triage | SAMI ELSSEID           |
      | AML - Manual              | Triage | SAIFI AMMARI           |
      | AML - Employee            | Triage | OTHMAN DERAMCHI OTHMAN |
#      | AML - External            | Triage |a|

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1] Created a Case on WLM alert, but the Customer is not Implicated automatically (Link To Current CDD/ODD Case without any Customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To Current Case"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status |
      | CDD - Customer Acceptance | New    |
      | CDD - Employee            | New    |
#      | CDD - ODD                 | New    | We can not do Make Main for Customers in ODD Alerts
#      | ODD - Employee            | New    | We can not do Make Main for Customers in ODD Alerts

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1] Created a Case on WLM alert, but the Customer is not Implicated automatically (Link To Current WLM Case without any Customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To Current Case"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                | status |
      | WLM - Sanctions & PEP | New    |
      | WLM - Employee        | New    |
#      | WLM - Filtering Transactions | New    |


  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
    @DNBPLATMIG-3414
  Scenario Outline: [AC S1][AC S7] Created a Case on WLM alert, but the Customer is not Implicated automatically (Link
  To Current Case without main Customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "test", type: "AML - Employee", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Alert with alertDescription: "test", type: "AML - Manual", organizationUnit: "Norway LC", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Alert with alertDescription: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway LC", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer with customerName: "TOM HOLLAND"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "<customer>" to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click AML Key Action button with label: "Link To Current Case"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "TOM HOLLAND" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status | customer               |
      | AML - Suspicious Activity | Triage | SAMI ELSSEID           |
      | AML - Manual              | Triage | REGINALD GOODRIDGE     |
      | AML - Employee            | Triage | JOSEPH KIIA TAI JOSEPH |
#      | AML - External            | Triage |a|


  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
    @DNBPLATMIG-3414
  Scenario Outline: [AC S1][AC S7] Created a Case on WLM alert, but the Customer is not Implicated automatically (Link
  To Current CDD/ODD Case without main Customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer with customerName: "TOM HOLLAND"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To Current Case"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "TOM HOLLAND" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status |
      | CDD - Customer Acceptance | New    |
      | CDD - Employee            | New    |
#      | CDD - ODD                 | New    |
#      | ODD - Employee            | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
    @DNBPLATMIG-3414
  Scenario Outline: [AC S1][AC S7] Created a Case on WLM alert, but the Customer is not Implicated automatically (Link
  To Current WLM Case without main Customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer with customerName: "TOM HOLLAND"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To Current Case"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "TOM HOLLAND" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                | status |
      | WLM - Sanctions & PEP | New    |
      | WLM - Employee        | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
    @DNBPLATMIG-3414
  Scenario Outline: [AC S1][AC S7] Created a Case on alert, but the Customer is not Implicated automatically (Link To
  Existing Case without main customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Alert with alertDescription: "test", type: "AML - Employee", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Alert with alertDescription: "test", type: "AML - Manual", organizationUnit: "Norway LC", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I link Case to New Customer with customerName: "RACHID AMINE DEL BELGIO"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "<customer>" to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click AML Key Action button with label: "Link To Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "RACHID AMINE DEL BELGIO" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status | customer                  |
      | AML - Suspicious Activity | Triage | SAMUEL MUMBENGEGWI SAMUEL |
      | AML - Manual              | Triage | TSITSI MUZENDA TSITSI     |
      | AML - Employee            | Triage | MARKO MILISEVIC MARKO     |
#      | AML - External            | Triage |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
    @DNBPLATMIG-3414
  Scenario Outline: [AC S1] Created a Case on alert, but the Customer is not Implicated automatically (Link To Existing CDD Case without main customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I link Case to New Customer with customerName: "RACHID AMINE DEL BELGIO"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "RACHID AMINE DEL BELGIO" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status |
      | CDD - Customer Acceptance | New    |
      | CDD - Employee            | New    |
#      | CDD - ODD                 | New    |
#      | ODD - Employee            | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1] Created a Case on alert, but the Customer is not Implicated automatically (Link To Existing WLM Case without main customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I link Case to New Customer with customerName: "RACHID AMINE DEL BELGIO"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I run test for following jira stories: "DNBPLATMIG-3414"
    And I enter value: "RACHID AMINE DEL BELGIO" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear filters on interactive section
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I see value: "No" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Default" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                | status |
      | WLM - Sanctions & PEP | New    |
      | WLM - Employee        | New    |
#      | WLM - Filtering Transactions | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1] Created a Case on WLM alert, but the Customer is not Implicated automatically (Link To Existing Case with main customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "test", type: "AML - Employee", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Alert with alertDescription: "test", type: "AML - Manual", organizationUnit: "Norway LC", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I store value in field: "CASE_NAME"
    And I link Case to New Customer as Main Subject with customerName: "TUN TUN NAING"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click AML Key Action button with label: "Link To Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I see value: "TUN TUN NAING," in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I see value: "No" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Unknown" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear filters on interactive section
    And I enter value: "TUN TUN NAING" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status | customer                         |
      | AML - Suspicious Activity | Triage | CHRISTOPHER MUSHOHWE CHRISTOPHER |
      | AML - Manual              | Triage | JOHN NKOMO JOHN                  |
      | AML - Employee            | Triage | SITHEMBISO NYONI SITHEMBISO      |
#      | AML - External            | Triage |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1] Created a Case on WLM alert, but the Customer is not Implicated automatically (Link To Existing CDD/ODD Case with main customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I link Case to New Customer as Main Subject with customerName: "TUN TUN NAING"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I see value: "No" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Default" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear filters on interactive section
    And I enter value: "TUN TUN NAING" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status |
      | CDD - Customer Acceptance | New    |
      | CDD - Employee            | New    |
#      | CDD - ODD                 | New    |
#      | ODD - Employee            | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1] Created a Case on WLM alert, but the Customer is not Implicated automatically (Link To Existing WLM Case with main customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I link Case to New Customer as Main Subject with customerName: "TUN TUN NAING"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I see value: "No" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Default" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear filters on interactive section
    And I enter value: "TUN TUN NAING" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                | status |
      | WLM - Sanctions & PEP | New    |
      | WLM - Employee        | New    |
#      | WLM - Filtering Transactions | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1] Created a Case on alert, but the Customer is not Implicated automatically (Link To Existing Case without any customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Alert with alertDescription: "test", type: "AML - Employee", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Alert with alertDescription: "test", type: "AML - Manual", organizationUnit: "Norway LC", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click AML Key Action button with label: "Link To Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status | customer            |
      | AML - Suspicious Activity | Triage | SELINA POTE SELINA  |
      | AML - Manual              | Triage | JOYCE MUJURU JOYCE  |
      | AML - Employee            | Triage | ISACK MUDENGE ISACK |
#      | AML - External            | Triage |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1] Created a Case on alert, but the Customer is not Implicated automatically (Link To Existing CDD/ODD Case without any customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "<customer>" to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign To Me"
    And I click Key Action button with label: "Link To Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status | customer         |
      | CDD - Customer Acceptance | New    | Jens Stoltenberg |
      | CDD - Employee            | New    | Jens Stoltenberg |
#      | CDD - ODD                 | New    |
#      | ODD - Employee            | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1] Created a Case on alert, but the Customer is not Implicated automatically (Link To Existing WLM Case without any customer)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "* " to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status>" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_NAME" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    And I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                | status |
      | WLM - Sanctions & PEP | New    |
      | WLM - Employee        | New    |
#      | WLM - Filtering Transactions | New    |
