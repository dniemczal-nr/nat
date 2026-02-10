#mvn clean verify -Dtags="@Visa_Smoke" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@PaymentFraud_LMDetectionMonitoring @Visa_Regression
Feature: Verify Monitoring Lists in Fraud Payment Lists

  Background:
    Given I open NetReveal Environment

  @ValidateMonitoringListsExist @Positive_Scenario @Visa_Smoke
  Scenario Outline: Validate Monitoring Lists in Fraud Payment for jira id "<jiraId>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - PF B2BC->Shared List Manager"
    Then I assert that the title of the page contains: "Fraud - Payment B2BC Configurations"
    When I click on link with text: "Production"
    And I click on link with text: "Configuration Id"
    When I click on first production configuration to see shared list on Configuration Detail Page
    Then I see link with text: "Shared Lists"
    And I see link with text: "Monitoring Lists in Fraud - Payment"
    And I click element by id: "fMonitoringListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    Then I assert that I can see any element with text "<ListDisplayName>"

    Examples:
      | ListDisplayName        | jiraId     |
      | CustomerMonitoringList | VSAML-2458 |
      | AccountMonitoringList  | VSAML-2459 |

  @ValidateColumnDetailForEachMonitoringList @Positive_Scenario @Visa_Smoke
  Scenario Outline: Validate Shared Lists Dispaly a Following Columns for Customer Monitoring List for jira id "<jiraId>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - PF B2BC->Shared List Manager"
    Then I assert that the title of the page contains: "Fraud - Payment B2BC Configurations"
    When I click on link with text: "Production"
    And I click on link with text: "Configuration Id"
    When I click on first production configuration to see shared list on Configuration Detail Page
    Then I see link with text: "Shared Lists"
    And I see link with text: "Monitoring Lists in Fraud - Payment"
    And I click element by id: "fMonitoringListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    Then I assert that I can see any element with text "<ListDisplayName>"
    And I see following values in table
      | VALUE                | FIELD NAME                   | ROW NUMBER | SECTION NAME       |
      | CUSTOMER_ID          | shared_list_column_name      | 1          | Columns            |
      | TEXT                 | shared_list_column_type      | 1          | Columns            |
      | Customer ID          | shared_list_column_description| 1         | Columns            |
      | No                   | shared_list_column_allow_null| 1          | Columns            |
      | No                   | shared_list_column_read_only | 1          | Columns            |
      | No                   | shared_list_column_key_column| 1          | Columns            |

      | EXPIRY_DATE          | shared_list_column_name      | 2          | Columns            |
      | EXPIRYDATE           | shared_list_column_type      | 2          | Columns            |
      | Date of expiration.  | shared_list_column_description| 2         | Columns            |
      | Yes                  | shared_list_column_allow_null| 2          | Columns            |
      | No                   | shared_list_column_read_only | 2          | Columns            |
      | No                   | shared_list_column_key_column| 2          | Columns            |

      | CREATION_TIMESTAMP   | shared_list_column_name      | 3          | Columns            |
      | DATE                 | shared_list_column_type      | 3          | Columns            |
      | Timestamp of creation.| shared_list_column_description| 3        | Columns            |
      | No                   | shared_list_column_allow_null| 3          | Columns            |
      | No                   | shared_list_column_read_only | 3          | Columns            |
      | No                   | shared_list_column_key_column| 3          | Columns            |

      | COMMENTS             | shared_list_column_name      | 4          | Columns            |
      | INFOTEXT             | shared_list_column_type      | 4          | Columns            |
      | Comments             | shared_list_column_description| 4         | Columns            |
      | Yes                  | shared_list_column_allow_null| 4          | Columns            |
      | No                   | shared_list_column_read_only | 4          | Columns            |
      | No                   | shared_list_column_key_column| 4          | Columns            |

      | ORGANISATIONAL_UNIT  | shared_list_column_name      | 5          | Columns            |
      | ORGANISATIONAL_UNIT  | shared_list_column_type      | 5          | Columns            |
      | Organisational Unit  | shared_list_column_description| 5         | Columns            |
      | No                   | shared_list_column_allow_null| 5          | Columns            |
      | No                   | shared_list_column_read_only | 5          | Columns            |
      | No                   | shared_list_column_key_column| 5          | Columns            |

    Examples:
      | ListDisplayName        | jiraId     |
      | CustomerMonitoringList | VSAML-2458 |

  @ValidateColumnDetailForEachMonitoringList @Positive_Scenario @Visa_Smoke
  Scenario Outline: Validate Shared Lists Dispaly a Following Columns for Customer Monitoring List for jira id "<jiraId>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - PF B2BC->Shared List Manager"
    Then I assert that the title of the page contains: "Fraud - Payment B2BC Configurations"
    When I click on link with text: "Production"
    And I click on link with text: "Configuration Id"
    When I click on first production configuration to see shared list on Configuration Detail Page
    Then I see link with text: "Shared Lists"
    And I see link with text: "Monitoring Lists in Fraud - Payment"
    And I click element by id: "fMonitoringListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    Then I assert that I can see any element with text "<ListDisplayName>"
    And I see following values in table
      | VALUE                | FIELD NAME                   | ROW NUMBER | SECTION NAME       |
      | ACCOUNT_ID           | shared_list_column_name      | 1          | Columns            |
      | TEXT                 | shared_list_column_type      | 1          | Columns            |
      | Account ID           | shared_list_column_description| 1         | Columns            |
      | No                   | shared_list_column_allow_null| 1          | Columns            |
      | No                   | shared_list_column_read_only | 1          | Columns            |
      | No                   | shared_list_column_key_column| 1          | Columns            |

      | EXPIRY_DATE          | shared_list_column_name      | 2          | Columns            |
      | EXPIRYDATE           | shared_list_column_type      | 2          | Columns            |
      | Date of expiration.  | shared_list_column_description| 2         | Columns            |
      | Yes                  | shared_list_column_allow_null| 2          | Columns            |
      | No                   | shared_list_column_read_only | 2          | Columns            |
      | No                   | shared_list_column_key_column| 2          | Columns            |

      | CREATION_TIMESTAMP   | shared_list_column_name      | 3          | Columns            |
      | DATE                 | shared_list_column_type      | 3          | Columns            |
      | Timestamp of creation.| shared_list_column_description| 3        | Columns            |
      | No                   | shared_list_column_allow_null| 3          | Columns            |
      | No                   | shared_list_column_read_only | 3          | Columns            |
      | No                   | shared_list_column_key_column| 3          | Columns            |

      | COMMENTS             | shared_list_column_name      | 4          | Columns            |
      | INFOTEXT             | shared_list_column_type      | 4          | Columns            |
      | Comments             | shared_list_column_description| 4         | Columns            |
      | Yes                  | shared_list_column_allow_null| 4          | Columns            |
      | No                   | shared_list_column_read_only | 4          | Columns            |
      | No                   | shared_list_column_key_column| 4          | Columns            |

      | ORGANISATIONAL_UNIT  | shared_list_column_name      | 5          | Columns            |
      | ORGANISATIONAL_UNIT  | shared_list_column_type      | 5          | Columns            |
      | Organisational Unit  | shared_list_column_description| 5         | Columns            |
      | No                   | shared_list_column_allow_null| 5          | Columns            |
      | No                   | shared_list_column_read_only | 5          | Columns            |
      | No                   | shared_list_column_key_column| 5          | Columns            |


    Examples:
      | ListDisplayName       | jiraId |
      | AccountMonitoringList | VSAML-2459 |

  @ValidateMonitoringListImport @Positive_Scenario
  Scenario Outline: Verify that the Info List data can be imported for jira id "<jiraId>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - PF B2BC->Shared List Manager"
    Then I assert that the title of the page contains: "Fraud - Payment B2BC Configurations"
    When I click on link with text: "Production"
    And I click on link with text: "Configuration Id"
    When I click on first production configuration to see shared list on Configuration Detail Page
    Then I see link with text: "Shared Lists"
    And I see link with text: "Monitoring Lists in Fraud - Payment"
    And I click element by id: "fMonitoringListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    And I click button with label: "Manage Data"
    And I click element by id: "SharedListDataSection_NS_2493_1677_SharedListDataSectionDiv_import"
    And I click browse button with id: "sharedListFileNameInput" and upload file: "<fileSourcePath>"
    And I click radio button with label: "Comma"
    Then I click button with label: "Import"
    Examples:
      | ListDisplayName        | fileSourcePath                                           | jiraId     |
      | CustomerMonitoringList | testFiles/detectionDataImport/CustomerMonitoringList.txt | VSAML-2458 |
      | AccountMonitoringList  | testFiles/detectionDataImport/AccountMonitoringList.txt  | VSAML-2459 |

  @ValidateMonitoringListExport @Positive_Scenario @Visa_Smoke
  Scenario Outline: Verify that the Info List data can be exported for jira id "<jiraId>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - PF B2BC->Shared List Manager"
    Then I assert that the title of the page contains: "Fraud - Payment B2BC Configurations"
    When I click on link with text: "Production"
    And I click on link with text: "Configuration Id"
    When I click on first production configuration to see shared list on Configuration Detail Page
    Then I see link with text: "Shared Lists"
    And I see link with text: "Monitoring Lists in Fraud - Payment"
    And I click element by id: "fMonitoringListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    And I click button with label: "Manage Data"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    And I click button with label: "Manage Data"
    And I click element by id: "SharedListDataSection_NS_2493_1677_SharedListDataSectionDiv_export"
    And I click radio button with label: "Comma"
    Then I click button with label: "Export"
    Examples:

      | ListDisplayName        | jiraId |
      | CustomerMonitoringList | VSAML-2458 |
      | AccountMonitoringList  | VSAML-2459 |

  @ValidateColumnValueWithNull @Negative_Scenario @Visa_Smoke
  Scenario Outline: Verify message for Nullable = No columns for jira id "<jiraId>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - PF B2BC->Shared List Manager"
    Then I assert that the title of the page contains: "Fraud - Payment B2BC Configurations"
    When I click on link with text: "Production"
    And I click on link with text: "Configuration Id"
    When I click on first production configuration to see shared list on Configuration Detail Page
    Then I see link with text: "Shared Lists"
    And I see link with text: "Monitoring Lists in Fraud - Payment"
    And I click element by id: "fMonitoringListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    And I click button with label: "Manage Data"
    And I click element by id: "SharedListDataSection_NS_2493_1677_SharedListDataSectionDiv_addrow"
    And I click icon button with hint: "OK"
    Then I see warning containing message: "<ExpectedMessage>"
    Examples:
      | ListDisplayName        | ExpectedMessage                                                                                                                                               | jiraId |
      | CustomerMonitoringList | SCM-40004 - The following columns must be given values before the row can be saved: ORGUNIT_CODE, BANK_BIC, ENTITY_ID, EFFECTIVE_DATE_FROM, EFFECTIVE_DATE_TO | VSAML-2458 |
      | AccountMonitoringList  | SCM-40004 - The following columns must be given values before the row can be saved: ORGUNIT_CODE, BANK_BIC, ENTITY_ID, EFFECTIVE_DATE_FROM, EFFECTIVE_DATE_TO | VSAML-2459 |


  @ValidateEditSaveForColumnReadOnlyNO @Positive_Scenario @Visa_Smoke
  Scenario Outline: Verify that Read Only = No - Such columns can be edited and saved for jira id "<jiraId>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - PF B2BC->Shared List Manager"
    Then I assert that the title of the page contains: "Fraud - Payment B2BC Configurations"
    When I click on link with text: "Production"
    And I click on link with text: "Configuration Id"
    When I click on first production configuration to see shared list on Configuration Detail Page
    Then I see link with text: "Shared Lists"
    And I see link with text: "Monitoring Lists in Fraud - Payment"
    And I click element by id: "fMonitoringListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    And I click button with label: "Manage Data"
    When I click icon button with hint: "Click to edit"
    And I double click element by id: "SharedListDataSection_NS_2493_1677_SharedListDataSectionDiv_editing_cell_0"
    And I double click element by id: "SharedListDataSection_NS_2493_1677_SharedListDataSectionDiv_editing_cell_1"
    And I double click element by id: "SharedListDataSection_NS_2493_1677_SharedListDataSectionDiv_editing_cell_2"
    And I click icon button with hint: "OK"
    Then I see warning containing message: "<ExpectedMessage>"
    Examples:
      | ListDisplayName        | ExpectedMessage        | jiraId |
      | CustomerMonitoringList | Row saved successfully | VSAML-2458 |
      | AccountMonitoringList  | Row saved successfully | VSAML-2459 |