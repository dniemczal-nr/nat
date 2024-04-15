@all
@common
@P2
@CaseName_CustomerName
Feature: [BASE][P2] Common - Case Name related to the Linked Customer - Created a Case on alert, but the Customer is not Implicated automatically

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

    # Link To Current Case with main Customer

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
    @DNBPLATMIG-3213
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3213] Link to New Case
    When I unlock all entities
    And I go to Alert with description: "<description>"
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
      | description       | customer                    |
      | DNBPLATMIG-3136-1 | NICHOLAS GOCHE TASUNUNGURWA |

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
      | WLM - Employee            | New    |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206] WLM alert - Link To Current Case with main Customer
    When I go to Alert with description: "<description>"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I logout from application

    Examples:
      | customer     | description       |
      | HENRY CAVILL | DNBPLATMIG-3136-2 |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206] WLM alert - Link To Current Case with main Customer
    When I go to Case with alternate identifier: "<altID>"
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
      | altID             | status | custName       | domain         |
      | DNBPLATMIG-3136-1 | Triage | MOUNIR YARRAYA | AML - Employee |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206] WLM alert - Link To Current CDD/ODD and WLM Case with main Customer
    When I go to Case with alternate identifier: "<altID>"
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
      | altID             | status | domain                    |
      | DNBPLATMIG-3136-2 | New    | CDD - Customer Acceptance |
      | DNBPLATMIG-3136-3 | New    | WLM - Employee            |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
    @DNBPLATMIG-3414
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3414] WLM alert - Link To Current Case with main Customer - Preparing Alerts
    When I go to Alert with description: "<description>"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I logout from application

    Examples:
      | customer               | description       |
      | SAMI ELSSEID           | DNBPLATMIG-3136-3 |
      | REGINALD GOODRIDGE     | DNBPLATMIG-3136-4 |
      | JOSEPH KIIA TAI JOSEPH | DNBPLATMIG-3136-5 |

  # Link To Current Case without any Customer

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206] WLM alert - Link To Current Case without any Customer
    When I go to Alert with description: "DNBPLATMIG-3136-6"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I go to Alert with description: "DNBPLATMIG-3136-7"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I go to Alert with description: "DNBPLATMIG-3136-8"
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
      | domain                    | status | customer     |
      | AML - Suspicious Activity | Triage | SAMI ELSSEID |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206] WLM alert - Link To Current CDD/ODD and WLM Case without any Customer
    When I unlock all entities
    And I go to Case with alternate identifier: "<altID>"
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
      | altID             | status | domain                |
      | DNBPLATMIG-3136-4 | New    | CDD - Employee        |
#      | CDD - ODD                 | New    | We can not do Make Main for Customers in ODD Alerts
#      | ODD - Employee            | New    | We can not do Make Main for Customers in ODD Alerts
      | DNBPLATMIG-3136-5 | New    | WLM - Sanctions & PEP |

  # Link To Current Case without main Customer

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
    @DNBPLATMIG-3414
    @DNBPLATMIG-3417
  Scenario Outline: [AC S1][AC S7][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3414][DNBPLATMIG-3417] WLM alert - Link To Current Case without main Customer - Validating Linking Customer
    When I go to Case with alternate identifier: "<description>"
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
      | description       | status | customer     | customerToLink | domain                    |
      | DNBPLATMIG-3136-6 | Triage | SAMI ELSSEID | TOM HOLLAND    | AML - Suspicious Activity |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3206
    @DNBPLATMIG-3414
  Scenario Outline: [AC S1][AC S7][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3414] WLM alert - Link To Current CDD/ODD and WLM Case without main Customer - Preparing Case
    When I go to Case with alternate identifier: "<altID>"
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
      | altID             | status | custName    | domain                |
      | DNBPLATMIG-3136-7 | New    | TOM HOLLAND | CDD - Employee        |
      | DNBPLATMIG-3136-8 | New    | TOM HOLLAND | WLM - Sanctions & PEP |

    # Link To Existing Case without main Customer

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
    @DNBPLATMIG-3414
  Scenario Outline: [AC S1][AC S7][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3414][DNBPLATMIG-3165] Link To Existing Case without main customer
    When I go to Alert with description: "DNBPLATMIG-3136-9"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I go to Alert with description: "DNBPLATMIG-3136-10"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I go to Alert with description: "DNBPLATMIG-3136-11"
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
      | domain       | status | customer              |
      | AML - Manual | Triage | TSITSI MUZENDA TSITSI |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
    @DNBPLATMIG-3414
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3414][DNBPLATMIG-3165] Link To Existing CDD/WLM Case without main customer
    When I go to Case with alternate identifier: "<altID>"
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
      | altID              | status | isImplicated | linkCode     | domain                    |
      | DNBPLATMIG-3136-9  | New    | Yes          | Main Subject | CDD - Customer Acceptance |
      | DNBPLATMIG-3136-10 | New    | Yes          | Main Subject | WLM - Employee            |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3165] WLM alert - Link To Existing Case with main customer
    When I go to Alert with description: "DNBPLATMIG-3136-12"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I go to Alert with description: "DNBPLATMIG-3136-13"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I go to Case with alternate identifier: "DNBPLATMIG-3136-11"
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
      | domain       | status | customer        |
      | AML - Manual | Triage | JOHN NKOMO JOHN |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3165] WLM alert - Link To Existing CDD/ODD and WLM Case with main customer
    When I go to Case with alternate identifier: "<altID>"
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
      | altID              | status | domain                    |
      | DNBPLATMIG-3136-12 | New    | CDD - Customer Acceptance |
      | DNBPLATMIG-3136-13 | New    | WLM - Employee            |

  # Link To Existing Case without any Customer

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3165] Link To Existing Case without any customer
    When I go to Alert with description: "DNBPLATMIG-3136-14"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I go to Alert with description: "DNBPLATMIG-3136-15"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I go to Alert with description: "DNBPLATMIG-3136-16"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I go to Case with alternate identifier: "DNBPLATMIG-3136-14"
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
      | domain         | status | customer            |
      | AML - Employee | Triage | ISACK MUDENGE ISACK |

  @DNBPLATMIG-3136
    @DNBPLATMIG-3165
    @DNBPLATMIG-3206
  Scenario Outline: [AC S1][DNBPLATMIG-3136][DNBPLATMIG-3206][DNBPLATMIG-3165] Link To Existing CDD/ODD and WLM Case without any customer
    When I go to Case with alternate identifier: "<altID>"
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
      | domain                | status | customer         | altID              |
      | CDD - Employee        | New    | Jens Stoltenberg | DNBPLATMIG-3136-15 |
      | WLM - Sanctions & PEP | New    | * *              | DNBPLATMIG-3136-16 |