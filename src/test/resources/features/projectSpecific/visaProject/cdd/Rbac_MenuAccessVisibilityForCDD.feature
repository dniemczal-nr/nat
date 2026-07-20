#mvn clean verify -Dtags="@VisaNetRevealMenuItemsRBAC" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_CDD_RBAC @VisaNetRevealMenuItemsForCDDRBAC @VisaB2bcMenuVisibilityCDD @Visa_Regression

Feature: Test of accessibility of NetReveal menu items for B2BC users which covers testcase : VSAML-4550

  Background:
    Given I open NetReveal Environment
 @CDD_RBAC_analyst
  Scenario Outline: VSAML-6283A Validate all system access permissions for the B2BC CDD Analyst role.
    When I log into NetReveal as "test_b2bc_cdd_a_01"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active

    Examples:
      | page                                 | title         | isItemAvailable | isStepActive |
      | My Work->Home                        | Home Page     | is              | is           |
      | My Work->My Alerts->My Active Alerts | My Alerts     | is              | is           |
      | My Work->My Alerts->Create Alert     | Create Alert  | is              | is           |
      | Group Work->All Alerts               | Search Alerts | is              | is           |
      | Back Office->Subjects->Customers     | Search Subjects  | is            | is           |
      | Command And Control                 |                | is              | is not       |
      | Command And Control->Report Builder | Report Builder | is              | is           |

  @CDD_RBAC_manager
  Scenario Outline: VSAML-6284 Validate all system access permissions for the B2BC CDD Manager role.
    When I log into NetReveal as "test_b2bc_cdd_m_01"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active

    Examples:
      | page                                 | title         | isItemAvailable | isStepActive |
      | My Work->Home                        | Home Page     | is              | is           |
      | My Work->My Alerts->My Active Alerts | My Alerts     | is              | is           |
      | My Work->My Alerts->Create Alert     | Create Alert  | is              | is           |
      | Group Work->All Alerts               | Search Alerts | is              | is           |
      | Back Office->Subjects->Customers     | Search Subjects  | is            | is           |
      | Dashboards->CDD Alerts Dashboard     | CDD Alerts Dashboard | is            | is           |
      | Command And Control                 |                | is              | is not       |
      | Command And Control->Report Builder | Report Builder | is              | is           |

  @CDD_RBAC_readonly
  Scenario Outline: VSAML-6286 Validate all system access permissions for the B2BC CDD Read-Only role.
    When I log into NetReveal as "test_b2bc_cdd_ro_01"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active

    Examples:
      | page                                | title          | isItemAvailable | isStepActive |
      | Command And Control                 |                | is              | is not       |
      | Command And Control->Report Builder | Report Builder | is              | is           |
      | Back Office->Subjects->Customers    | Search Subjects  | is              | is           |
      | Scenario Manager - CDD    |                    | is not             | is not       |

  @CDD_RBAC_maker
  Scenario Outline: VSAML-6287 Validate all system access permissions for the B2BC CDD Compliance Business Administrator Maker role.
    When I log into NetReveal as "test_b2bc_cdd_cbam_01"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active
    Examples:
      | page                                                                      | title              | isItemAvailable | isStepActive |
      | Scenario Manager - CDD->Risk Model Administration                         |                    | is              | is not       |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD | Risk Model Manager | is              | is           |
      | Back Office->Subjects->Customers                           | Search Subjects                          | is not           | is not          |
      | Dashboards->CDD Alerts Dashboard                           |                                          | is not           | is not          |
      | Command And Control                 |                | is              | is not       |
      | Command And Control->Report Builder | Report Builder | is              | is           |


  @CDD_RBAC_checker
  Scenario Outline: VSAML-6288 Validate all system access permissions for the B2BC CDD Compliance Business Administrator Checker role.
    When I log into NetReveal as "test_b2bc_cdd_cbac_01"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active
    Examples:
      | page                                                                      | title              | isItemAvailable | isStepActive |
      | Scenario Manager - CDD->Risk Model Administration                         |                    | is              | is not       |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD | Risk Model Manager | is              | is           |
      | Back Office->Subjects->Customers                           | Search Subjects                          | is not           | is not          |
      | Dashboards->CDD Alerts Dashboard                           |                                          | is not           | is not          |
      | Command And Control                 |                | is              | is not       |
      | Command And Control->Report Builder | Report Builder | is              | is           |

  @Visa_RBAC_QA
  Scenario Outline: VSAML-6285 Validate all system access permissions for the B2BC CDD QA role.
    When I log into NetReveal as "test_b2bc_cdd_qa_01"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active
    Examples:
      | page                   | title         | isItemAvailable | isStepActive |
      | My Work->Home          | Home Page     | is              | is           |
      | Group Work->All Alerts | Search Alerts | is              | is           |
      | Back Office->Subjects->Customers |          | is not           | is not          |
      | My Work->My Alerts->Create Alert     | Create Alert  | is              | is           |
      | Dashboards->CDD Alerts Dashboard     | CDD Alerts Dashboard | is            | is           |
      | Command And Control                 |                | is              | is not       |
      | Command And Control->Report Builder | Report Builder | is              | is           |


  @CDD_RBAC_Admin
  Scenario Outline: VSAML-6290 Validate all new CDD groups are present in the application
    When I log into NetReveal as "admin"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active
    And I assert the group names preset in the system for user: admin
      | B2BC CDD Compliance Business Administrator Maker     |
      | B2BC CDD Compliance Business Administrator Checker   |
      | B2BC CDD Analyst   |
      | B2BC CDD Manager   |
      | B2BC CDD Quality Assurance   |
      | B2BC CDD Read Only   |
    Examples:
      | page                                   | title              | isItemAvailable | isStepActive |
      | Administration->Authentication->Groups | Groups | is              | is           |