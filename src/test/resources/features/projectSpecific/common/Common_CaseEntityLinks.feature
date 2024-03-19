@all
@common
@P1
@CaseEntityLinksProcessing
Feature: [BASE][P1][DNBPLATMIG-3174] Common - Case Entity Links - Customer removed from Case but still visible in Entity link

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-3174
  Scenario Outline: AML Case - removed before Create Altinn Report -  preparing Alerts
    When I create new Alert with alertDescription: "test", type: "<domain>", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I logout from application

    Examples:
      | domain                    | customer     |
      | AML - Suspicious Activity | SAMI ELSSEID |
      | AML - Manual              | SAMI ELSSEID |
      | AML - Employee            | SAMI ELSSEID |

  @DNBPLATMIG-3174
  Scenario Outline: AML Case - removed before Create Altinn Report - Linking <type> Alert to <customer>
    When I go to any active alert with type: "<type>" and status: "New"
    And I link Alert to New Customer with customerName: "<customer>"
    And I logout from application

    Examples:
      | type           | customer         |
      | CDD - Employee | Jens Stoltenberg |
      | WLM - Employee | Jens Stoltenberg |
      | CDD - Employee | TOM HOLLAND      |

  @DNBPLATMIG-3174
  Scenario Outline: AML Case - removed after Create Altinn Report - Linking <type> Alert to <customer>
    When I go to any active alert with type: "<type>" and status: "Under Investigation"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I assign to me the current Alert if it is not already assigned to me
    And I link Alert to New Customer with customerName: "<customer>"
    # workaround for navigating to the alert
    And I run DB update: "UPDATE ALERT_HEADER SET CUSTOMER_NAME = '<customer>' WHERE ALERT_IDENTIFIER = '[ALERT_IDENTIFIER]'"
    And I logout from application

    Examples:
      | type                      | customer       |
      | CDD - Customer Acceptance | CHARLES TAYLOR |

  @DNBPLATMIG-3174
  Scenario Outline: AML Case - removed before Create Altinn Report - Linking AML - External Alert to <customer>
    When I select value: "ALERT_IDENTIFIER" from "ALERT_HEADER" where "SOURCE_SYSTEM = 'EXTERNAL' AND CUSTOMER_NAME IS NULL AND ROWNUM = 1"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I assign to me the current Alert if it is not already assigned to me
    And I link Alert to New Customer with customerName: "<customer>"
     # workaround for navigating to the alert
    And I run DB update: "UPDATE ALERT_HEADER SET CUSTOMER_NAME = '<customer>' WHERE ALERT_IDENTIFIER = '[ALERT_IDENTIFIER]'"
    And I logout from application

    Examples:
      | customer     |
      | SAMI ELSSEID |

  @DNBPLATMIG-3174
  Scenario Outline: AML Case - removed after Create Altinn Report
    When I select menu option: "Group Work->All Alerts" to call screen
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
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click AML Key Action button with label: "Link To New Case"
    And I store value in field: "CASE_NAME"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I link Case to New Customer as Main Subject with customerName: "<customer2>"
    And I create Altinn Report with caseReasons: "Annet"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "<customer2>" to filter field: "Name"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Entity Links"
    And I click icon button with hint: "Add Entity Link"
    Then I do not see value: "<poSelectedNumberA_B>" in list with name: "PO_SELECTED_NUMBER_A"
    And I do not see value: "<poSelectedNumberA_B>" in list with name: "PO_SELECTED_NUMBER_B"
    When I click button with label: "Cancel"
    And I logout from application

    Examples:
      | domain                    | status | customer     | customer2          | poSelectedNumberA_B               |
      | AML - Suspicious Activity | Triage | SAMI ELSSEID | HASSAN STAREJJI    | 13001050000 - , HASSAN STAREJJI   |
      | AML - Manual              | Triage | SAMI ELSSEID | JOSEPH MADE        | 88010500000 - MADE JOSEPH, JOSEPH |
      | AML - External            | Triage | SAMI ELSSEID | SELINA POTE SELINA | 18201050000 - POTE SELINA, SELINA |
      | AML - Employee            | Triage | SAMI ELSSEID | HASSAN STAREJJI    | 13001050000 - , HASSAN STAREJJI   |

  @DNBPLATMIG-3174
  Scenario Outline: CDD Case - removed after Create Altinn Report
    When I select menu option: "Group Work->All Alerts" to call screen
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
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I click Key Action button with label: "Link To New Case"
    And I store value in field: "CASE_NAME"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I link Case to New Customer as Main Subject with customerName: "<customer2>"
    And I create Altinn Report with caseReasons: "Annet"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "<customer2>" to filter field: "Name"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I wait for end of the processing
    Then I see success containing message: "Workflow action completed."
    When I select Altinn Information tab in Assemble and View Case Information menu and go to: "Entity Links"
    And I click icon button with hint: "Add Entity Link"
    Then I do not see value: "<poSelectedNumberA_B>" in list with name: "PO_SELECTED_NUMBER_A"
    And I do not see value: "<poSelectedNumberA_B>" in list with name: "PO_SELECTED_NUMBER_B"
    When I click button with label: "Cancel"
    And I logout from application

    Examples:
      | domain                    | status              | customer         | customer2          | poSelectedNumberA_B               |
      | CDD - Customer Acceptance | Under Investigation | CHARLES TAYLOR   | IRIS SHORT         | 16001050000 - SHORT, IRIS         |
      | CDD - Employee            | New                 | Jens Stoltenberg | SELINA POTE SELINA | 18201050000 - POTE SELINA, SELINA |

  @DNBPLATMIG-3174
  Scenario Outline: WLM Case - removed after Create Altinn Report
    When I select menu option: "Group Work->All Alerts" to call screen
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
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To New Case"
    And I store value in field: "CASE_NAME"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I link Case to New Customer as Main Subject with customerName: "JOSEPH MADE"
    And I create Altinn Report with caseReasons: "Annet"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "JOSEPH MADE" to filter field: "Name"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Entity Links"
    And I click icon button with hint: "Add Entity Link"
    Then I do not see value: "88010500000 - MADE JOSEPH, JOSEPH" in list with name: "PO_SELECTED_NUMBER_A"
    And I do not see value: "88010500000 - MADE JOSEPH, JOSEPH" in list with name: "PO_SELECTED_NUMBER_B"
    When I click button with label: "Cancel"
    And I logout from application

    Examples:
      | domain                | status | customer         |
      | WLM - Sanctions & PEP | New    | HENRY CAVILL     |
      | WLM - Employee        | New    | Jens Stoltenberg |

  @DNBPLATMIG-3174
  Scenario Outline: AML Case - removed after Create Altinn Report -  preparing Alerts
    When I create new Alert with alertDescription: "test", type: "<domain>", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<customer>"
    And I logout from application

    Examples:
      | domain                    | customer     |
      | AML - Suspicious Activity | SAMI ELSSEID |
      | AML - Manual              | SAMI ELSSEID |
      | AML - Employee            | SAMI ELSSEID |

  @DNBPLATMIG-3174
  Scenario Outline: AML Case - removed before Create Altinn Report - <domain>
    When I select menu option: "Group Work->All Alerts" to call screen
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
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click AML Key Action button with label: "<action>"
    And I click button with label: "Save"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click AML Key Action button with label: "Link To New Case"
    And I store value in field: "CASE_NAME"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Save"
    And I link Case to New Customer as Main Subject with customerName: "HASSAN STAREJJI"
    And I enter value: "HASSAN STAREJJI" to filter field: "Name"
    And I wait for end of the processing
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I create Altinn Report with caseReasons: "Annet"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Entity Links"
    And I click icon button with hint: "Add Entity Link"
    Then I do not see value: "13001050000 - , HASSAN STAREJJI" in list with name: "PO_SELECTED_NUMBER_A"
    And I do not see value: "13001050000 - , HASSAN STAREJJI" in list with name: "PO_SELECTED_NUMBER_B"
    When I click button with label: "Cancel"
    And I logout from application

    Examples:
      | domain                    | status | customer     | action   |
      | AML - Suspicious Activity | Triage | SAMI ELSSEID | Reassign |
      | AML - Manual              | Triage | SAMI ELSSEID | Reassign |
      | AML - Employee            | Triage | SAMI ELSSEID | Reassign |

  @DNBPLATMIG-3174
  Scenario Outline: AML Case - removed before Create Altinn Report - <domain>
    When I select menu option: "Group Work->All Alerts" to call screen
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
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    # first it's needed to unlink alert before Reassign
    And I click AML Key Action button with label: "Unlink"
    And I click button with label: "Save"
    And I click AML Key Action button with label: "Reassign"
    # Reassign
    And I select first value from dropdown list with name: "REASON_CODE"
    And I click button with label: "Save"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click AML Key Action button with label: "Link To New Case"
    And I store value in field: "CASE_NAME"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I click button with label: "Save"
    And I link Case to New Customer as Main Subject with customerName: "HASSAN STAREJJI"
    And I enter value: "HASSAN STAREJJI" to filter field: "Name"
    And I wait for end of the processing
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I create Altinn Report with caseReasons: "Annet"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Entity Links"
    And I click icon button with hint: "Add Entity Link"
    Then I do not see value: "13001050000 - , HASSAN STAREJJI" in list with name: "PO_SELECTED_NUMBER_A"
    And I do not see value: "13001050000 - , HASSAN STAREJJI" in list with name: "PO_SELECTED_NUMBER_B"
    When I click button with label: "Cancel"
    And I logout from application

    Examples:
      | domain         | status | customer     |
      | AML - External | Linked | SAMI ELSSEID |

  @DNBPLATMIG-3174
  Scenario Outline: AML Case - removed before Create Altinn Report - Linking <type> Alert to <customer>
    When I go to any active alert with type: "<type>" and status: "Under Investigation"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I assign to me the current Alert if it is not already assigned to me
    And I link Alert to New Customer with customerName: "<customer>"
    # workaround for navigating to the alert
    And I run DB update: "UPDATE ALERT_HEADER SET CUSTOMER_NAME = '<customer>' WHERE ALERT_IDENTIFIER = '[ALERT_IDENTIFIER]'"
    And I logout from application

    Examples:
      | type                      | customer       |
      | CDD - Customer Acceptance | CHARLES TAYLOR |

  @DNBPLATMIG-3174
  Scenario Outline: CDD Case - removed before Create Altinn Report
    When I select menu option: "Group Work->All Alerts" to call screen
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
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click Key Action button with label: "Assign"
    And I enter value: "userek test" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I click Key Action button with label: "Link To New Case"
    And I store value in field: "CASE_NAME"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I link Case to New Customer as Main Subject with customerName: "JOSEPH MADE"
    And I enter value: "JOSEPH MADE" to filter field: "Name"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I create Altinn Report with caseReasons: "Annet"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Entity Links"
    And I click icon button with hint: "Add Entity Link"
    Then I do not see value: "88010500000 - MADE JOSEPH, JOSEPH" in list with name: "PO_SELECTED_NUMBER_A"
    And I do not see value: "88010500000 - MADE JOSEPH, JOSEPH" in list with name: "PO_SELECTED_NUMBER_B"
    When I click button with label: "Cancel"
    And I logout from application

    Examples:
      | domain                    | status              | customer         |
      | CDD - Customer Acceptance | Under Investigation | CHARLES TAYLOR   |
      | CDD - Employee            | New                 | Jens Stoltenberg |

  @DNBPLATMIG-3174
  Scenario Outline: WLM Case - removed before Create Altinn Report
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "<customer>" to text field: "CUSTOMER_NAME"
    And I wait here for several seconds
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click WLM Key Action button with label: "Link To New Case"
    And I store value in field: "CASE_NAME"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I link Case to New Customer as Main Subject with customerName: "IRIS SHORT"
    And I enter value: "IRIS SHORT" to filter field: "Name"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I create Altinn Report with caseReasons: "Annet"
    And I select Altinn Information tab in Assemble and View Case Information menu and go to: "Entity Links"
    And I click icon button with hint: "Add Entity Link"
    Then I do not see value: "16001050000 - SHORT, IRIS" in list with name: "PO_SELECTED_NUMBER_A"
    And I do not see value: "16001050000 - SHORT, IRIS" in list with name: "PO_SELECTED_NUMBER_B"
    When I click button with label: "Cancel"
    And I logout from application

    Examples:
      | domain                | customer         |
      | WLM - Sanctions & PEP | HENRY CAVILL     |
      | WLM - Employee        | Jens Stoltenberg |