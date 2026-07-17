#mvn clean verify -Dtags="@VisaNetRevealMenuItemsRBAC" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_CDD_RBAC @VisaNetRevealMenuItemsForCDDRBAC @VisaB2bcMenuVisibilityCDD @Visa_Regression

Feature: Test of accessibility of NetReveal menu items for B2BC users which covers testcase : VSAML-4550

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "test_b2bc_cdd_a_01"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active

    Examples:
      | page                                 | title        | isItemAvailable | isStepActive |
      | My Work->Home                        | Home Page    | is              | is           |
      | My Work->My Alerts->My Active Alerts | My Alerts    | is              | is           |
      | My Work->My Alerts->Create Alert     | Create Alert | is              | is           |
      |Group Work->All Alerts                | Search Alerts | is              | is           |

  Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "test_b2bc_cdd_m_01"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active


    Examples:
      | page                                 | title        | isItemAvailable | isStepActive |
      | My Work->Home                        | Home Page    | is              | is           |
      | My Work->My Alerts->My Active Alerts | My Alerts    | is              | is           |
      | My Work->My Alerts->Create Alert     | Create Alert | is              | is           |
      |Group Work->All Alerts                | Search Alerts | is              | is           |

  Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "test_b2bc_cdd_ro_01"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active

    Examples:
      | page                                | title          | isItemAvailable | isStepActive |
      | Command And Control                 |                | is              | is not       |
      | Command And Control->Report Builder | Report Builder | is              | is           |


  Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "test_b2bc_cdd_cbam_01"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active
    Examples:
      | page                                                                      | title              | isItemAvailable | isStepActive |
      | Scenario Manager - CDD->Risk Model Administration                         |                    | is              | is not       |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD | Risk Model Manager | is              | is           |

  Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "test_b2bc_cdd_cbac_01"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active
    Examples:
      | page                                                                      | title              | isItemAvailable | isStepActive |
      | Scenario Manager - CDD->Risk Model Administration                         |                    | is              | is not       |
      | Scenario Manager - CDD->Risk Model Administration->Risk Model Manager CDD | Risk Model Manager | is              | is           |

  @Visa_CDD_RBAC
  Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "test_b2bc_cdd_qa_01"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active
    Examples:
      | page                                 | title        | isItemAvailable | isStepActive |
      | My Work->Home                        | Home Page    | is              | is           |
      | Group Work->All Alerts               | Search Alerts | is              | is           |