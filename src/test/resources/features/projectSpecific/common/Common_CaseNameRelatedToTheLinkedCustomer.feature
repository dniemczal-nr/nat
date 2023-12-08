@all
@common
@P2
@CaseName_CustomerName
Feature: [BASE][P2] Common - Case Name related to the Linked Customer - Created a Case on alert, but the Customer is not Implicated automatically

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
    @DNBPLATMIG-3213
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3213] Link to New Case
    When I unlock all entities
    And I create new Alert with alertDescription: "test", type: "<domain>", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I click AML Key Action button with label: "Link To New Case"
    And I store value in field: "CASE_NAME"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    Then I see value: "[CASE_NAME]" in field: "pairRight fieldspan_AML__CaseName"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    Then I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear step specific jiras
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    Then I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    And I logout from application

    Examples:
      | domain                    | customer                    |
      | AML - Suspicious Activity | SAMI ELSSEID                |
      | AML - Manual              | URSULA CORBERTO             |
      | AML - Employee            | NICHOLAS GOCHE TASUNUNGURWA |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
    @DNBPLATMIG-3213
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3213] WLM alert - Link to New CDD and WLM Case
    When I unlock all entities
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
    Then I see value: "[CASE_NAME]" in field: "pairRight fieldspan_AML__CaseName"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    Then I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear step specific jiras
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    But I do not see value: "[CASE_NAME]" in field: "pairRight fieldspan_AML__CaseName"

    Examples:
      | domain                    | status |
      | CDD - Customer Acceptance | New    |
      | CDD - Employee            | New    |
#      | CDD - ODD                 | New    |
#      | ODD - Employee            | New    |
      | WLM - Sanctions & PEP     | New    |
      | WLM - Employee            | New    |
#      | WLM - Filtering Transactions | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206] WLM alert - Link To Current Case with main Customer
    When I create new Alert with alertDescription: "test", type: "<type>", organizationUnit: "<orgUnit>", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I logout from application

    Examples:
      | customer          | type                      | orgUnit        |
      | HENRY CAVILL      | AML - Employee            | Norway Eiendom |
      | HENRY CAVILL      | AML - Manual              | Norway LC      |
      | HENRY CAVILL      | AML - Suspicious Activity | Norway Eiendom |
      | CYRIL ALLEN CYRIL | AML - Employee            | Norway Eiendom |
      | CYRIL ALLEN CYRIL | AML - Manual              | Norway LC      |
      | CYRIL ALLEN CYRIL | AML - Suspicious Activity | Norway Eiendom |
      | PATRICK CHINAMASA | AML - Employee            | Norway Eiendom |
      | PATRICK CHINAMASA | AML - Manual              | Norway LC      |
      | PATRICK CHINAMASA | AML - Suspicious Activity | Norway Eiendom |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206] WLM alert - Link To Current Case with main Customer
    When I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "<custName>"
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
    Then I see value: "[CASE_NAME]" in field: "pairRight fieldspan_AML__CaseName"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    Then I see value: "No" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Unknown" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear filters on interactive section
    And I run test for following jira stories: "DNBPLATMIG-3417"
    And I enter value: "<custName>" to filter field: "Name"
    Then I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear step specific jiras
    And I logout from application

    Examples:
      | domain                    | status | custName       |
      | AML - Suspicious Activity | Triage | MOUNIR YARRAYA |
      | AML - Manual              | Triage | MOUNIR YARRAYA |
      | AML - Employee            | Triage | MOUNIR YARRAYA |
#      | AML - External            | Triage ||

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206] WLM alert - Link To Current CDD/ODD and WLM Case with main Customer
    When I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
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
    Then I see value: "[CASE_NAME]" in field: "pairRight fieldspan_AML__CaseName"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    Then I see value: "No" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Default" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear filters on interactive section
    And I enter value: "MOUNIR YARRAYA" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    Then I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status |
      | CDD - Customer Acceptance | New    |
      | CDD - Employee            | New    |
#      | CDD - ODD                 | New    |
#      | ODD - Employee            | New    |
      | WLM - Sanctions & PEP     | New    |
      | WLM - Employee            | New    |
#      | WLM - Filtering Transactions | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206] WLM alert - Link To Current Case without any Customer
    When I create new Alert with alertDescription: "test", type: "AML - Employee", organizationUnit: "Norway Eiendom", score: "99"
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
    Then I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    Then I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status | customer               |
      | AML - Suspicious Activity | Triage | SAMI ELSSEID           |
      | AML - Manual              | Triage | SAIFI AMMARI           |
      | AML - Employee            | Triage | OTHMAN DERAMCHI OTHMAN |
#      | AML - External            | Triage |a|

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206] WLM alert - Link To Current CDD/ODD and WLM Case without any Customer
    When I unlock all entities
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
    Then I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    Then I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status |
      | CDD - Customer Acceptance | New    |
      | CDD - Employee            | New    |
#      | CDD - ODD                 | New    | We can not do Make Main for Customers in ODD Alerts
#      | ODD - Employee            | New    | We can not do Make Main for Customers in ODD Alerts
      | WLM - Sanctions & PEP     | New    |
      | WLM - Employee            | New    |
#      | WLM - Filtering Transactions | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
    @DNBPLATMIG-3414
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3414] WLM alert - Link To Current Case with main Customer - Preparing Alerts
    When I create new Alert with alertDescription: "test", type: "<type>", organizationUnit: "<orgUnit>", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I logout from application

    Examples:
      | customer               | type                      | orgUnit        |
      | SAMI ELSSEID           | AML - Employee            | Norway Eiendom |
      | SAMI ELSSEID           | AML - Manual              | Norway LC      |
      | SAMI ELSSEID           | AML - Suspicious Activity | Norway LC      |
      | REGINALD GOODRIDGE     | AML - Employee            | Norway Eiendom |
      | REGINALD GOODRIDGE     | AML - Manual              | Norway LC      |
      | REGINALD GOODRIDGE     | AML - Suspicious Activity | Norway LC      |
      | JOSEPH KIIA TAI JOSEPH | AML - Employee            | Norway Eiendom |
      | JOSEPH KIIA TAI JOSEPH | AML - Manual              | Norway LC      |
      | JOSEPH KIIA TAI JOSEPH | AML - Suspicious Activity | Norway LC      |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
    @DNBPLATMIG-3414
    @DNBPLATMIG-3417
  Scenario Outline: [AC S1][AC S7][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3414][DNBPLATMIG-3417] WLM alert - Link To Current Case without main Customer - Validating Linking Customer
    When I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "<customerToLink>"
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
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "<customerToLink>" to filter field: "Name"
    And I run test for following jira stories: ""
    Then I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status | customer               | customerToLink |
      | AML - Suspicious Activity | Triage | SAMI ELSSEID           | TOM HOLLAND    |
      | AML - Manual              | Triage | REGINALD GOODRIDGE     | TOM HOLLAND    |
      | AML - Employee            | Triage | JOSEPH KIIA TAI JOSEPH | TOM HOLLAND    |
#      | AML - External            | Triage |a|

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
    @DNBPLATMIG-3414
  Scenario Outline: [AC S1][AC S7][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3414] WLM alert - Link To Current CDD/ODD and WLM Case without main Customer - Preparing Case
    When I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I link Case to New Customer as Main Subject with customerName: "<custName>"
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
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "TOM HOLLAND" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    Then I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status | custName    |
      | CDD - Customer Acceptance | New    | TOM HOLLAND |
      | CDD - Employee            | New    | TOM HOLLAND |
#      | CDD - ODD                 | New    | TOM HOLLAND |
#      | ODD - Employee            | New    | TOM HOLLAND |
      | WLM - Sanctions & PEP     | New    | TOM HOLLAND |
      | WLM - Employee            | New    | TOM HOLLAND |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
    @DNBPLATMIG-3414
  Scenario Outline: [AC S1][AC S7][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3414][DNBPLATMIG-3165] Link To Existing Case without main customer
    When I create new Alert with alertDescription: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Alert with alertDescription: "test", type: "AML - Employee", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Alert with alertDescription: "test", type: "AML - Manual", organizationUnit: "Norway LC", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I link Case to New Customer as Main Subject with customerName: "RACHID AMINE DEL BELGIO"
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
    Then I do not see value: "[CASE_NAME]" in field: "pairRight fieldspan_AML__CaseName"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "RACHID AMINE DEL BELGIO" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    Then I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear step specific jiras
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
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3414][DNBPLATMIG-3165] Link To Existing CDD/WLM Case without main customer
    When I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I link Case to New Customer as Main Subject with customerName: "RACHID AMINE DEL BELGIO"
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
    And I enter value: "RACHID AMINE DEL BELGIO" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    Then I see value: "<isImplicated>" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "<linkCode>" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status | isImplicated | linkCode     |
      | CDD - Customer Acceptance | New    | Yes          | Main Subject |
      | CDD - Employee            | New    | Yes          | Main Subject |
#      | CDD - ODD                 | New    |
#      | ODD - Employee            | New    |
      | WLM - Sanctions & PEP     | New    | Yes          | Main Subject |
      | WLM - Employee            | New    | Yes          | Main Subject |
#      | WLM - Filtering Transactions | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3165] WLM alert - Link To Existing Case with main customer
    When I create new Alert with alertDescription: "test", type: "AML - Employee", organizationUnit: "Norway Eiendom", score: "99"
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
    Then I see value: "TUN TUN NAING," in field: "pairRight fieldspan_AML__CaseName"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    Then I see value: "No" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Unknown" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear filters on interactive section
    And I enter value: "TUN TUN NAING" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    Then I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear step specific jiras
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
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3165] WLM alert - Link To Existing CDD/ODD and WLM Case with main customer
    When I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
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
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    Then I see value: "No" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Default" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear filters on interactive section
    And I enter value: "TUN TUN NAING" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    Then I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear step specific jiras
    And I logout from application

    Examples:
      | domain                    | status |
      | CDD - Customer Acceptance | New    |
      | CDD - Employee            | New    |
#      | CDD - ODD                 | New    |
#      | ODD - Employee            | New    |
      | WLM - Sanctions & PEP     | New    |
      | WLM - Employee            | New    |
#      | WLM - Filtering Transactions | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3165] Link To Existing Case without any customer
    When I create new Alert with alertDescription: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom", score: "99"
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
    Then I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    Then I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear step specific jiras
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
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3165] Link To Existing CDD/ODD and WLM Case without any customer
    When I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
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
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To Existing Case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I click button with label: "Save"
    Then I do not see value: "[CASE_NAME]" in field: "CASE_NAME"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "[CUSTOMER_NAME]" to filter field: "Name"
    And I run test for following jira stories: "DNBPLATMIG-3417"
    Then I see value: "Yes" in field: " IS_IMPLICATED" in row: "1" in section: "Customers"
    And I see value: "Main Subject" in field: " LINK_CODE" in row: "1" in section: "Customers"
    When I clear step specific jiras
    Then I logout from application

    Examples:
      | domain                    | status | customer         |
      | CDD - Customer Acceptance | New    | Jens Stoltenberg |
      | CDD - Employee            | New    | Jens Stoltenberg |
#      | CDD - ODD                 | New    |
#      | ODD - Employee            | New    |
      | WLM - Sanctions & PEP     | New    | * *              |
      | WLM - Employee            | New    | * *              |