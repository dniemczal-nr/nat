#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@PaymentFraud_LMDetectionStatic @Visa_Regression
Feature: Verify B2BC LM Detection Static UI Info Lists Functionality

  Background:
    Given I open NetReveal Environment

  @ValidateDetectionSharedListExist @Positive_Scenario @Visa_Smoke
  Scenario Outline: Validate Info List in Fraud Payment B2BC Shared Lists for jira id "<jiraId>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - PF B2BC->Shared List Manager"
    Then I assert that the title of the page contains: "Fraud - Payment B2BC Configurations"
    When I click on link with text: "Production"
    And I click on link with text: "Configuration Id"
    And I click on first production configuration to see shared list on Configuration Detail Page
    And I see link with text: "Shared Lists"
    And I see link with text: "Info Lists in Fraud - Payment B2BC"
    When I click element by id: "fInfoListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    Then I assert that I can see any element with text "<ListDisplayName>"

    Examples:
      | ListDisplayName               | jiraId     |
      | B2BC_Blocked_Entity_list      | VSAML-2454 |
      | B2BC_High_Focus_list          | VSAML-2456 |
      | B2BC_Highvalue_Threshold_list | VSAML-2453 |
      | B2BC_Prohibited_Industry_list | VSAML-2457 |
      | B2BC_Rejected_Entity_list     | VSAML-2455 |
      | B2BC_SanctionedCountriesList  | VSAML-2452 |


  @ValidateColumnDetailForEachectionSharedList @Positive_Scenario @Visa_Smoke
  Scenario Outline: Validate Shared Lists Dispaly a Following Columns for B2BC_Blocked_Entity_list,B2BC_High_Focus_list,B2BC_Rejected_Entity_list for jira id "<jiraId>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - PF B2BC->Shared List Manager"
    Then I assert that the title of the page contains: "Fraud - Payment B2BC Configurations"
    When I click on link with text: "Production"
    And I click on link with text: "Configuration Id"
    And I click on first production configuration to see shared list on Configuration Detail Page
    Then I see link with text: "Shared Lists"
    And I see link with text: "Info Lists in Fraud - Payment B2BC"
    When I click element by id: "fInfoListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    Then I assert that I can see any element with text "<ListDisplayName>"
    And I see following values in table
      | VALUE                                                                                                                  | FIELD NAME                     | ROW NUMBER | SECTION NAME |
      | ORGUNIT_CODE                                                                                                           | shared_list_column_name        | 1          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 1          | Columns      |
      | Will contain the OrgUnit defined for B2BC. This is part of the primary key, uniquely identifying a country in the list | shared_list_column_description | 1          | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 1          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 1          | Columns      |
      | Yes                                                                                                                    | shared_list_column_key_column  | 1          | Columns      |
      | BANK_BIC                                                                                                               | shared_list_column_name        | 2          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 2          | Columns      |
      | Bank BIC                                                                                                               | shared_list_column_description | 2          | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 2          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 2          | Columns      |
      | Yes                                                                                                                    | shared_list_column_key_column  | 2          | Columns      |
      | ENTITY_ID                                                                                                              | shared_list_column_name        | 3          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 3          | Columns      |
      | Entity ID                                                                                                              | shared_list_column_description | 3          | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 3          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 3          | Columns      |
      | Yes                                                                                                                    | shared_list_column_key_column  | 3          | Columns      |
      | EFFECTIVE_DATE_FROM                                                                                                    | shared_list_column_name        | 4          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 4          | Columns      |
      | Date added                                                                                                             | shared_list_column_description | 4          | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 4          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 4          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 4          | Columns      |
      | EFFECTIVE_DATE_TO                                                                                                      | shared_list_column_name        | 5          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 5          | Columns      |
      | Date of Expiry. Add 01-01-2200 if there is no expiry date                                                              | shared_list_column_description | 5          | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 5          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 5          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 5          | Columns      |
      | NOTES                                                                                                                  | shared_list_column_name        | 6          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 6          | Columns      |
      | Free form notes                                                                                                        | shared_list_column_description | 6          | Columns      |
      | Yes                                                                                                                    | shared_list_column_allow_null  | 6          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 6          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 6          | Columns      |
    Examples:
      | ListDisplayName           | jiraid     |
      | B2BC_Blocked_Entity_list  | VSAML-2454 |
      | B2BC_High_Focus_list      | VSAML-2456 |
      | B2BC_Rejected_Entity_list | VSAML-2455 |

  @ValidateColumnDetailForEachectionSharedList @Positive_Scenario @Visa_Smoke 
  Scenario Outline: Validate Shared Lists Dispaly a Following Columns for B2BC_Highvalue_Threshold_list for jira id "<jiraId>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - PF B2BC->Shared List Manager"
    Then I assert that the title of the page contains: "Fraud - Payment B2BC Configurations"
    When I click on link with text: "Production"
    And I click on link with text: "Configuration Id"
    When I click on first production configuration to see shared list on Configuration Detail Page
    Then I see link with text: "Shared Lists"
    And I see link with text: "Info Lists in Fraud - Payment B2BC"
    And I click element by id: "fInfoListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    Then I assert that I can see any element with text "<ListDisplayName>"
    And I see following values in table
      | VALUE                                                                                                                  | FIELD NAME                     | ROW NUMBER | SECTION NAME |
      | ORGUNIT_CODE                                                                                                           | shared_list_column_name        | 1          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 1          | Columns      |
      | Will contain the OrgUnit defined for B2BC. This is part of the primary key, uniquely identifying a country in the list | shared_list_column_description | 1          | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 1          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 1          | Columns      |
      | Yes                                                                                                                    | shared_list_column_key_column  | 1          | Columns      |
      | BANK_BIC                                                                                                               | shared_list_column_name        | 2          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 2          | Columns      |
      | Bank BIC                                                                                                               | shared_list_column_description | 2          | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 2          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 2          | Columns      |
      | Yes                                                                                                                    | shared_list_column_key_column  | 2          | Columns      |
      | EFFECTIVE_DATE_FROM                                                                                                    | shared_list_column_name        | 3          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 3          | Columns      |
      | Date added                                                                                                             | shared_list_column_description | 3          | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 3          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 3          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 3          | Columns      |
      | EFFECTIVE_DATE_TO                                                                                                      | shared_list_column_name        | 4          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 4          | Columns      |
      | Date of Expiry. Add 01-01-2200 if there is no expiry date                                                              | shared_list_column_description | 4          | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 4          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 4          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 4          | Columns      |
      | NOTES                                                                                                                  | shared_list_column_name        | 5          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 5          | Columns      |
      | Free form notes                                                                                                        | shared_list_column_description | 5          | Columns      |
      | Yes                                                                                                                    | shared_list_column_allow_null  | 5          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 5          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 5          | Columns      |
    Examples:
      | ListDisplayName               | jiraId |
      | B2BC_Highvalue_Threshold_list | VSAML-2453 |

  @ValidateColumnDetailForEachectionSharedList @Positive_Scenario @Visa_Smoke
  Scenario Outline: Validate Shared Lists Dispaly a Following Columns for B2BC_Prohibited_Industry_list for jira id "<jiraId>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - PF B2BC->Shared List Manager"
    Then I assert that the title of the page contains: "Fraud - Payment B2BC Configurations"
    When I click on link with text: "Production"
    And I click on link with text: "Configuration Id"
    When I click on first production configuration to see shared list on Configuration Detail Page
    Then I see link with text: "Shared Lists"
    And I see link with text: "Info Lists in Fraud - Payment B2BC"
    And I click element by id: "fInfoListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    Then I assert that I can see any element with text "<ListDisplayName>"
    And I see following values in table
      | VALUE                                                                                                                  | FIELD NAME                     | ROW NUMBER | SECTION NAME |
      | ORGUNIT_CODE                                                                                                           | shared_list_column_name        | 1          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 1          | Columns      |
      | Will contain the OrgUnit defined for B2BC. This is part of the primary key, uniquely identifying a country in the list | shared_list_column_description | 1          | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 1          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 1          | Columns      |
      | Yes                                                                                                                    | shared_list_column_key_column  | 1          | Columns      |
      | ENTITY_NAICS_CD                                                                                                        | shared_list_column_name        | 2          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 2          | Columns      |
      | NAICS codes for prohibited industry. Data will be matched with PaymentEntity.prmyIndustryClsfnCd.                      | shared_list_column_description | 2          | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 2          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 2          | Columns      |
      | Yes                                                                                                                    | shared_list_column_key_column  | 2          | Columns      |
      | EFFECTIVE_DATE_FROM                                                                                                    | shared_list_column_name        | 3          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 3          | Columns      |
      | Date added                                                                                                             | shared_list_column_description | 3          | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 3          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 3          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 3          | Columns      |
      | EFFECTIVE_DATE_TO                                                                                                      | shared_list_column_name        | 4          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 4          | Columns      |
      | Date of Expiry. Add 01-01-2200 if there is no expiry date                                                              | shared_list_column_description | 4          | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 4          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 4          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 4          | Columns      |
      | NOTES                                                                                                                  | shared_list_column_name        | 5          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 5          | Columns      |
      | Free form notes                                                                                                        | shared_list_column_description | 5          | Columns      |
      | Yes                                                                                                                    | shared_list_column_allow_null  | 5          | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 5          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 5          | Columns      |
    Examples:
      | ListDisplayName               | jiraId |
      | B2BC_Prohibited_Industry_list | VSAML-2457 |

  @ValidateColumnDetailForEachectionSharedList @Positive_Scenario @Visa_Smoke
  Scenario Outline: Validate Shared Lists Dispaly a Following Columns for B2BC_SanctionedCountriesList for jira id "<jiraId>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - PF B2BC->Shared List Manager"
    Then I assert that the title of the page contains: "Fraud - Payment B2BC Configurations"
    When I click on link with text: "Production"
    And I click on link with text: "Configuration Id"
    When I click on first production configuration to see shared list on Configuration Detail Page
    Then I see link with text: "Shared Lists"
    And I see link with text: "Info Lists in Fraud - Payment B2BC"
    And I click element by id: "fInfoListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    Then I assert that I can see any element with text "<ListDisplayName>"
    And I see following values in table
      | VALUE                                                                                                                  | FIELD NAME                     | ROW NUMBER | SECTION NAME |
      | COUNTRY_CODE                                                                                                           | shared_list_column_name        | 1          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 1          | Columns      |
      | 2 digits ISO                                                                                                           | shared_list_column_description | 1          | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 1          | Columns      |
      | Yes                                                                                                                    | shared_list_column_read_only   | 1          | Columns      |
      | Yes                                                                                                                    | shared_list_column_key_column  | 1          | Columns      |
      | ORGUNIT_CODE                                                                                                           | shared_list_column_name        | 2          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 2          | Columns      |
      | Will contain the OrgUnit defined for B2BC. This is part of the primary key, uniquely identifying a country in the list | shared_list_column_description | 2          | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 2          | Columns      |
      | Yes                                                                                                                    | shared_list_column_read_only   | 2          | Columns      |
      | Yes                                                                                                                    | shared_list_column_key_column  | 2          | Columns      |
      | CROOK_COUNTRY_FLAG                                                                                                     | shared_list_column_name        | 3          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 3          | Columns      |
      | Crook Country Flag                                                                                                     | shared_list_column_description | 3          | Columns      |
      | Yes                                                                                                                    | shared_list_column_allow_null  | 3          | Columns      |
      | Yes                                                                                                                    | shared_list_column_read_only   | 3          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 3          | Columns      |
      | TAX_HAVEN_FLAG                                                                                                         | shared_list_column_name        | 4          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 4          | Columns      |
      | Country flagged as Tax Haven                                                                                           | shared_list_column_description | 4          | Columns      |
      | Yes                                                                                                                    | shared_list_column_allow_null  | 4          | Columns      |
      | Yes                                                                                                                    | shared_list_column_read_only   | 4          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 4          | Columns      |
      | HIGHRISK_FLAG                                                                                                          | shared_list_column_name        | 5          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 5          | Columns      |
      | High risk Country                                                                                                      | shared_list_column_description | 5          | Columns      |
      | Yes                                                                                                                    | shared_list_column_allow_null  | 5          | Columns      |
      | Yes                                                                                                                    | shared_list_column_read_only   | 5          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 5          | Columns      |
      | FATF_FLAG                                                                                                              | shared_list_column_name        | 6          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 6          | Columns      |
      | Country in FAFT grey or black list                                                                                     | shared_list_column_description | 6          | Columns      |
      | Yes                                                                                                                    | shared_list_column_allow_null  | 6          | Columns      |
      | Yes                                                                                                                    | shared_list_column_read_only   | 6          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 6          | Columns      |
      | NARCOTIC_FLAG                                                                                                          | shared_list_column_name        | 7          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 7          | Columns      |
      | Country flagged a promoter of Narco trafficking                                                                        | shared_list_column_description | 7          | Columns      |
      | Yes                                                                                                                    | shared_list_column_allow_null  | 7          | Columns      |
      | Yes                                                                                                                    | shared_list_column_read_only   | 7          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 7          | Columns      |
      | OFAC_FLAG                                                                                                              | shared_list_column_name        | 8          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 8          | Columns      |
      | Country flagged as OFAC Sanctioned country                                                                             | shared_list_column_description | 8          | Columns      |
      | Yes                                                                                                                    | shared_list_column_allow_null  | 8          | Columns      |
      | Yes                                                                                                                    | shared_list_column_read_only   | 8          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 8          | Columns      |
      | SUSPICIOUS_FLAG                                                                                                        | shared_list_column_name        | 9          | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 9          | Columns      |
      | Country marked as suspicious                                                                                           | shared_list_column_description | 9          | Columns      |
      | Yes                                                                                                                    | shared_list_column_allow_null  | 9          | Columns      |
      | Yes                                                                                                                    | shared_list_column_read_only   | 9          | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 9          | Columns      |
      | EUROPE_FLAG                                                                                                            | shared_list_column_name        | 10         | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 10         | Columns      |
      | If the country is in Europe                                                                                            | shared_list_column_description | 10         | Columns      |
      | Yes                                                                                                                    | shared_list_column_allow_null  | 10         | Columns      |
      | Yes                                                                                                                    | shared_list_column_read_only   | 10         | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 10         | Columns      |
      | TERRORISTHAVEN_FLAG                                                                                                    | shared_list_column_name        | 11         | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 11         | Columns      |
      | Country flagged as Terrorist Haven                                                                                     | shared_list_column_description | 11         | Columns      |
      | Yes                                                                                                                    | shared_list_column_allow_null  | 11         | Columns      |
      | Yes                                                                                                                    | shared_list_column_read_only   | 11         | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 11         | Columns      |
      | AMLCB_RISK_FLAG                                                                                                        | shared_list_column_name        | 12         | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 12         | Columns      |
      | Countries flagged for AMLCB                                                                                            | shared_list_column_description | 12         | Columns      |
      | Yes                                                                                                                    | shared_list_column_allow_null  | 12         | Columns      |
      | Yes                                                                                                                    | shared_list_column_read_only   | 12         | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 12         | Columns      |
      | HUMANTRAFFIC_FLAG                                                                                                      | shared_list_column_name        | 13         | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 13         | Columns      |
      | Country flagged a promoter of Human trafficking                                                                        | shared_list_column_description | 13         | Columns      |
      | Yes                                                                                                                    | shared_list_column_allow_null  | 13         | Columns      |
      | Yes                                                                                                                    | shared_list_column_read_only   | 13         | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 13         | Columns      |
      | WILDLIFE_FLAG                                                                                                          | shared_list_column_name        | 14         | Columns      |
      | TEXT                                                                                                                   | shared_list_column_type        | 14         | Columns      |
      | Country flagged a promoter of Wildlife trafficking                                                                     | shared_list_column_description | 14         | Columns      |
      | Yes                                                                                                                    | shared_list_column_allow_null  | 14         | Columns      |
      | Yes                                                                                                                    | shared_list_column_read_only   | 14         | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 14         | Columns      |
      | RISK_WEIGHT                                                                                                            | shared_list_column_name        | 15         | Columns      |
      | NUMBER                                                                                                                 | shared_list_column_type        | 15         | Columns      |
      | Risk weight for multi value scoring                                                                                    | shared_list_column_description | 15         | Columns      |
      | No                                                                                                                     | shared_list_column_allow_null  | 15         | Columns      |
      | No                                                                                                                     | shared_list_column_read_only   | 15         | Columns      |
      | No                                                                                                                     | shared_list_column_key_column  | 15         | Columns      |

    Examples:
      | ListDisplayName              | jiraId |
      | B2BC_SanctionedCountriesList | VSAML-2452 |

  @ValidateDetectionSharedListImport @Positive_Scenario
  Scenario Outline: Verify that the Info List data can be imported for jira id "<jiraId>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - PF B2BC->Shared List Manager"
    Then I assert that the title of the page contains: "Fraud - Payment B2BC Configurations"
    When I click on link with text: "Production"
    And I click on link with text: "Configuration Id"
    When I click on first production configuration to see shared list on Configuration Detail Page
    Then I see link with text: "Shared Lists"
    And I see link with text: "Info Lists in Fraud - Payment B2BC"
    And I click element by id: "fInfoListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    And I click button with label: "Manage Data"
    And I click element by id: "SharedListDataSection_NS_2494_1677_SharedListDataSectionDiv_import"
    And I click browse button with id: "sharedListFileNameInput" and upload file: "<fileSourcePath>"
    And I click radio button with label: "Comma"
    Then I click button with label: "Import"
    Examples:
      | ListDisplayName               | fileSourcePath                                                  | jiraId     |
      | B2BC_Blocked_Entity_list      | testFiles/detectionDataImport/B2BC_Blocked_Entity_list.txt      | VSAML-2454 |
      | B2BC_High_Focus_list          | testFiles/detectionDataImport/B2BC_High_Focus_list.txt          | VSAML-2456 |
      | B2BC_Highvalue_Threshold_list | testFiles/detectionDataImport/B2BC_Highvalue_Threshold_list.txt | VSAML-2453 |
      | B2BC_Prohibited_Industry_list | testFiles/detectionDataImport/B2BC_Prohibited_Industry_list.txt | VSAML-2457 |
      | B2BC_Rejected_Entity_list     | testFiles/detectionDataImport/B2BC_Rejected_Entity_list.txt     | VSAML-2455 |
      | B2BC_SanctionedCountriesList  | testFiles/detectionDataImport/B2BC_SanctionedCountriesList.txt  | VSAML-2452 |

  @ValidateDetectionSharedListExport @Positive_Scenario @Visa_Smoke
  Scenario Outline: Verify that the Info List data can be exported for jira id "<jiraId>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - PF B2BC->Shared List Manager"
    Then I assert that the title of the page contains: "Fraud - Payment B2BC Configurations"
    When I click on link with text: "Production"
    And I click on link with text: "Configuration Id"
    When I click on first production configuration to see shared list on Configuration Detail Page
    Then I see link with text: "Shared Lists"
    And I see link with text: "Info Lists in Fraud - Payment B2BC"
    And I click element by id: "fInfoListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    And I click button with label: "Manage Data"
    And I click element by id: "SharedListDataSection_NS_2494_1677_SharedListDataSectionDiv_export"
    And I click radio button with label: "Comma"
    Then I click button with label: "Export"
    Examples:

      | ListDisplayName               | jiraId     |
      | B2BC_Blocked_Entity_list      | VSAML-2454 |
      | B2BC_High_Focus_list          | VSAML-2456 |
      | B2BC_Highvalue_Threshold_list | VSAML-2453 |
      | B2BC_Prohibited_Industry_list | VSAML-2457 |
      | B2BC_Rejected_Entity_list     | VSAML-2455 |
      | B2BC_SanctionedCountriesList  | VSAML-2452 |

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
    And I see link with text: "Info Lists in Fraud - Payment B2BC"
    And I click element by id: "fInfoListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    And I click button with label: "Manage Data"
    And I click element by id: "SharedListDataSection_NS_2494_1677_SharedListDataSectionDiv_addrow"
    And I click icon button with hint: "OK"
    Then I see warning containing message: "<ExpectedMessage>"
    Examples:
      | ListDisplayName               | ExpectedMessage                                                                                                                                                                                                                                                       | jiraId     |
      | B2BC_Blocked_Entity_list      | SCM-40004 - The following columns must be given values before the row can be saved: ORGUNIT_CODE, BANK_BIC, ENTITY_ID, EFFECTIVE_DATE_FROM, EFFECTIVE_DATE_TO                                                                                                         | VSAML-2454 |
      | B2BC_High_Focus_list          | SCM-40004 - The following columns must be given values before the row can be saved: ORGUNIT_CODE, BANK_BIC, ENTITY_ID, EFFECTIVE_DATE_FROM, EFFECTIVE_DATE_TO                                                                                                         | VSAML-2456 |
      | B2BC_Highvalue_Threshold_list | SCM-40004 - The following columns must be given values before the row can be saved: ORGUNIT_CODE, BANK_BIC, EFFECTIVE_DATE_FROM, EFFECTIVE_DATE_TO                                                                                                                    | VSAML-2453 |
      | B2BC_Prohibited_Industry_list | SCM-40004 - The following columns must be given values before the row can be saved: ORGUNIT_CODE, ENTITY_NAICS_CD, EFFECTIVE_DATE_FROM, EFFECTIVE_DATE_TO                                                                                                             | VSAML-2457 |
      | B2BC_Rejected_Entity_list     | SCM-40004 - The following columns must be given values before the row can be saved: ORGUNIT_CODE, BANK_BIC, ENTITY_ID, EFFECTIVE_DATE_FROM, EFFECTIVE_DATE_TO                                                                                                         | VSAML-2455 |
      | B2BC_SanctionedCountriesList  | SCM-40004 - The following columns must be given values before the row can be saved: CROOK_COUNTRY_FLAG, TAX_HAVEN_FLAG, HIGHRISK_FLAG, FATF_FLAG, NARCOTIC_FLAG, SUSPICIOUS_FLAG, EUROPE_FLAG, TERRORISTHAVEN_FLAG, AMLCB_RISK_FLAG, HUMANTRAFFIC_FLAG, WILDLIFE_FLAG | VSAML-2452 |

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
    And I see link with text: "Info Lists in Fraud - Payment B2BC"
    And I click element by id: "fInfoListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    And I click button with label: "Manage Data"
    When I click icon button with hint: "Click to edit"
    And I double click element by id: "SharedListDataSection_NS_2494_1677_SharedListDataSectionDiv_editing_cell_0"
    And I double click element by id: "SharedListDataSection_NS_2494_1677_SharedListDataSectionDiv_editing_cell_1"
    And I double click element by id: "SharedListDataSection_NS_2494_1677_SharedListDataSectionDiv_editing_cell_2"
    And I double click element by id: "SharedListDataSection_NS_2494_1677_SharedListDataSectionDiv_editing_cell_3"
    And I double click element by id: "SharedListDataSection_NS_2494_1677_SharedListDataSectionDiv_editing_cell_4"
    And I click icon button with hint: "OK"
    Then I see warning containing message: "<ExpectedMessage>"
    Examples:
      | ListDisplayName               | ExpectedMessage        | jiraId     |
      | B2BC_Blocked_Entity_list      | Row saved successfully | VSAML-2454 |
      | B2BC_High_Focus_list          | Row saved successfully | VSAML-2456 |
      | B2BC_Highvalue_Threshold_list | Row saved successfully | VSAML-2453 |
      | B2BC_Prohibited_Industry_list | Row saved successfully | VSAML-2457 |
      | B2BC_Rejected_Entity_list     | Row saved successfully | VSAML-2455 |

  @ValidateEditSaveForColumnReadOnlyNOForSactioned @Positive_Scenario @Visa_Smoke
  Scenario Outline: Verify Sanctioned Countries List that Read Only = No - Such columns can be edited and saved for jira id "<jiraId>"
    Given I log into NetReveal as "test_b2bc_cba_01"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - PF B2BC->Shared List Manager"
    Then I assert that the title of the page contains: "Fraud - Payment B2BC Configurations"
    When I click on link with text: "Production"
    And I click on link with text: "Configuration Id"
    When I click on first production configuration to see shared list on Configuration Detail Page
    Then I see link with text: "Shared Lists"
    And I see link with text: "Info Lists in Fraud - Payment B2BC"
    And I click element by id: "fInfoListsParentNode"
    Then I see link with text: "<ListDisplayName>"
    When I click on link with text: "<ListDisplayName>"
    And I click button with label: "Manage Data"
    When I click icon button with hint: "Click to edit"
    And I double click element by id: "SharedListDataSection_NS_2494_1677_SharedListDataSectionDiv_editing_cell_14"
    And I click icon button with hint: "OK"
    Then I see warning containing message: "<ExpectedMessage>"
    Examples:
      | ListDisplayName              | ExpectedMessage        | jiraId     |
      | B2BC_SanctionedCountriesList | Row saved successfully | VSAML-2452 |