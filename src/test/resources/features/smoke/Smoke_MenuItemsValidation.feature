@all
@smoke
@P1
@Smoke_MenuItemsValidation
Feature: Smoke - Menu Items validation

  Background:
    Given I open environment

    # admin
  Scenario: Menu validation for admin - Home Page & Logout
    When I log into application by login: "admin" and password: "password"
    Then I see menu option: "Home Page"
    And I see menu option: "Logout"
    And I logout from application

  Scenario: Menu validation for admin - My Work
    When I log into application by login: "admin" and password: "password"
    Then I see menu option: "My Work->Home"
    And I see menu option: "My Work->My Alerts->My Active Alerts"
    And I see menu option: "My Work->My Alerts->Create Alert"
    And I see menu option: "My Work->My Cases->My Active Cases"
    And I see menu option: "My Work->My Cases->Create AML Case"
    And I see menu option: "My Work->Get Next Alert"
    And I see menu option: "My Work->Get Next TF Alert"
    And I see menu option: "My Work->My Minor Groups->My Minor Groups"
    And I see menu option: "My Work->My Minor Groups->Create Minor Group"
    And I see menu option: "My Work->My Tasks->Daily View"
    And I see menu option: "My Work->My Tasks->Weekly View"
    And I see menu option: "My Work->My Tasks->Overdue"
    And I see menu option: "My Work->My Delegated Tasks->Daily View"
    And I see menu option: "My Work->My Delegated Tasks->Weekly View"
    And I see menu option: "My Work->My Delegated Tasks->Overdue"
    And I see menu option: "My Work->My Notifications->Inbox"
    And I see menu option: "My Work->My Notifications->Sent Items"
    And I see menu option: "My Work->My Notifications->Deleted Items"
    And I logout from application

  Scenario: Menu validation for admin - Group Work
    When I log into application by login: "admin" and password: "password"
    Then I see menu option: "Group Work->All Alerts"
    And I see menu option: "Group Work->Alerting Subjects"
    And I see menu option: "Group Work->All Cases"
    And I see menu option: "Group Work->All Minor Groups"
    And I see menu option: "Group Work->AML Historical Alerts"
    And I see menu option: "Group Work->CDD/ODD Historical Alerts"
    And I see menu option: "Group Work->WLM Historical Alerts"
    And I see menu option: "Group Work->Transaction Worklist"
    And I see menu option: "Group Work->All Screening Batches"
    And I logout from application

  Scenario: Menu validation for admin - Back Office
    When I log into application by login: "admin" and password: "password"
    Then I see menu option: "Back Office->Subjects->Customers"
    And I see menu option: "Back Office->Subjects->Associated Parties"
    And I see menu option: "Back Office->Subjects->Counterparties"
    And I see menu option: "Back Office->Accounts"
    And I see menu option: "Back Office->Transactions"
    And I see menu option: "Back Office->Cards"
    And I see menu option: "Back Office->Events"
    And I see menu option: "Back Office->Search Customer Score"
    And I see menu option: "Back Office->Risk Evaluated Relationships"
    And I see menu option: "Back Office->Risk Non Evaluated Relationships"
    And I logout from application

    # Other users

  @DNBPLATMIG-2402
    @DNBPLATMIG-2011
  Scenario Outline: [DNBPLATMIG-2402][DNBPLATMIG-2011] Validation for user: <user> - Back Office
    When I log into application by login: "<user>" and password: "Password1"
    Then I see menu option: "Back Office->Subjects->Customers"
    And I see menu option: "Back Office->Subjects->Associated Parties"
    And I see menu option: "Back Office->Subjects->Counterparties"
    And I see menu option: "Back Office->Accounts"
    And I see menu option: "Back Office->Transactions"
    And I see menu option: "Back Office->Cards"
    And I see menu option: "Back Office->Events"
    And I logout from application

    Examples:
      | user                       |
      | user_case_all_dom          |
      | cdd_dnb                    |
      | testueseroddwriteaccess    |
      | test_user_case_cddreadonly |
      | testuser_casereadonly      |
      | testuser_oddreadonly       |
      | cdd_readonly               |
      | wlm_batch_invest           |
      | wlm_batch                  |

  @DNBPLATMIG-2402
    @DNBPLATMIG-2011
  Scenario Outline: [DNBPLATMIG-2402][DNBPLATMIG-2011] Validation for user: <user> - My Work
    When I log into application by login: "<user>" and password: "Password1"
    Then I see menu option: "My Work->Home"
    And I see menu option: "My Work->My Tasks->Daily View"
    And I see menu option: "My Work->My Tasks->Weekly View"
    And I see menu option: "My Work->My Tasks->Overdue"
    And I see menu option: "My Work->My Notifications->Inbox"
    And I see menu option: "My Work->My Notifications->Sent Items"
    And I see menu option: "My Work->My Notifications->Deleted Items"
    And I logout from application

    Examples:
      | user                    |
      | user_case_all_dom       |
      | cdd_dnb                 |
      | testueseroddwriteaccess |
      | wlm_batch_invest        |
      | wlm_batch               |

  @DNBPLATMIG-2402
    @DNBPLATMIG-2011
  Scenario Outline: [DNBPLATMIG-2402][DNBPLATMIG-2011] Validation for user: <user> - rest of common menu items
    When I log into application by login: "<user>" and password: "Password1"
    Then I see menu option: "My Work->My Cases->My Active Cases"
    Then I see menu option: "My Work->My Cases->Create AML Case"
    Then I see menu option: "My Work->My Minor Groups->My Minor Groups"
    Then I see menu option: "My Work->My Minor Groups->Create Minor Group"
    Then I see menu option: "Group Work->All Cases"
    Then I see menu option: "Group Work->All Minor Groups"
    Then I see menu option: "Back Office->Search Customer Score"
    And I logout from application

    Examples:
      | user                    |
      | user_case_all_dom       |
      | testueseroddwriteaccess |

  @DNBPLATMIG-1994
    @DNBPLATMIG-1995
    @DNBPLATMIG-2011
    @DNBPLATMIG-2038
    @DNBPLATMIG-2146
    @DNBPLATMIG-2367
    @DNBPLATMIG-2368
    @DNBPLATMIG-2369
    @DNBPLATMIG-2402
    @DNBPLATMIG-2403
    @DNBPLATMIG-2462
    @DNBPLATMIG-2672
    @DNBPLATMIG-2730
    @DNBPLATMIG-2769
    @DNBPLATMIG-2770
  Scenario Outline: [DNBPLATMIG-1994][DNBPLATMIG-1995][DNBPLATMIG-2011][DNBPLATMIG-2038][DNBPLATMIG-2146][DNBPLATMIG-2367][DNBPLATMIG-2368]
  [DNBPLATMIG-2369][DNBPLATMIG-2402][DNBPLATMIG-2403][DNBPLATMIG-2462][DNBPLATMIG-2672][DNBPLATMIG-2730][DNBPLATMIG-2769][DNBPLATMIG-2770] Validation for user: <user> and 3 various menu items
    When I log into application by login: "<user>" and password: "Password1"
    Then I see menu option: "<firstItem>"
    Then I see menu option: "<secondItem>"
    Then I see menu option: "<thirdItem>"
    And I logout from application

    Examples:
      | user                       | firstItem                                     | secondItem                                                                         | thirdItem                                                                                  |
      | cdd_dnb                    | Group Work->All Minor Groups                  | Group Work->CDD/ODD Historical Alerts                                              | Back Office->Search Customer Score                                                         |
      | testueseroddwriteaccess    | My Work->My Minor Groups->My Minor Groups     | My Work->My Minor Groups->Create Minor Group                                       | Group Work->All Minor Groups                                                               |
      | testueseroddwriteaccess    | Back Office->Search Customer Score            |                                                                                    |                                                                                            |
      | test_user_case_cddreadonly | Group Work->All Cases                         | Group Work->All Minor Groups                                                       | Back Office->Search Customer Score                                                         |
      | testuser_casereadonly      | Group Work->All Cases                         | Group Work->All Minor Groups                                                       | Back Office->Search Customer Score                                                         |
      | wlm_batch_invest           | Group Work->WLM Historical Alerts             | Group Work->All Cases                                                              | Group Work->All Minor Groups                                                               |
      | wlm_batch_invest           | Back Office->Risk Evaluated Relationships     | Back Office->Risk Non Evaluated Relationships                                      | Back Office->Search Customer Score                                                         |
      | wlm_batch                  | Group Work->WLM Historical Alerts             | Group Work->All Minor Groups                                                       | Back Office->Risk Evaluated Relationships                                                  |
      | wlm_batch                  | Back Office->Risk Non Evaluated Relationships |                                                                                    |                                                                                            |
      | testuser_oddreadonly       | Group Work->All Minor Groups                  | Back Office->Search Customer Score                                                 | Group Work->All Alerts                                                                     |
      | cdd_readonly               | Group Work->All Minor Groups                  | Back Office->Search Customer Score                                                 | Group Work->All Alerts                                                                     |
      | test_user_ccc_cdd          | Command And Control->Configuration            | Command And Control->Export Configuration                                          | Command And Control->Import Configuration                                                  |
      | test_user_ccc_cdd          | Command And Control->Reload Configuration     | Command And Control->Report Builder                                                | Command And Control->Metric Jobs                                                           |
      | user_case_all_dom          | Home Page                                     | Logout                                                                             | Help->About                                                                                |
      | cdd_dnb                    | Home Page                                     | Logout                                                                             | Help->About                                                                                |
      | testueseroddwriteaccess    | Home Page                                     | Logout                                                                             | Help->About                                                                                |
      | test_user_case_cddreadonly |                                               | Logout                                                                             | Help->About                                                                                |
      | testuser_casereadonly      |                                               | Logout                                                                             | Help->About                                                                                |
      | test_user_ccc_cdd          |                                               | Logout                                                                             | Help->About                                                                                |
      | testuser_oddreadonly       |                                               | Logout                                                                             | Help->About                                                                                |
      | cdd_readonly               |                                               | Logout                                                                             | Help->About                                                                                |
      | wlm_batch_invest           | Home Page                                     | Logout                                                                             | Help->About                                                                                |
      | wlm_batch                  | Home Page                                     | Logout                                                                             | Help->About                                                                                |
      | user_case_all_dom          | My Work->My Cases->My Active Cases            | My Work->My Cases->Create AML Case                                                 | Group Work->All Cases                                                                      |
      | testueseroddwriteaccess    | My Work->My Cases->My Active Cases            | My Work->My Cases->Create AML Case                                                 | Group Work->All Cases                                                                      |
      | cdd_dnb                    | My Work->My Alerts->My Active Alerts          | Group Work->All Alerts                                                             |                                                                                            |
      | wlm_batch_invest           | My Work->My Alerts->My Active Alerts          | Group Work->All Alerts                                                             |                                                                                            |
      | wlm_batch                  | My Work->My Alerts->My Active Alerts          | Group Work->All Alerts                                                             |                                                                                            |
      # DNBPLATMIG-5381
      | dnb_aml_analyst            | Dashboards->Alerts dashboards->SLA Dashboard  | Dashboards->Alerts dashboards->SLA Dashboards (Inactive)->AML Alerts SLA Dashboard | Dashboards->Alerts dashboards->SLA Dashboards (Inactive)->WLM/CDD PEP Alerts SLA Dashboard |

  @DNBPLATMIG-5505
    @@DNBPLATMIG-2968
  Scenario Outline: [DNBPLATMIG-5505][DNBPLATMIG-2968] Remove <menuOption> from the main menu.
    When I log into application by login: "<user>" and password: "<password>"
    Then I do not see menu option: "<menuOption>"
    And I logout from application

    Examples:
      | user             | password  | menuOption      |
      | wlm_batch_invest | Password1 | Change Password |
      | admin            | password  | Change Password |
      | cdd_dnb          | Password1 | Change Password |
      | employee         | Password1 | Dashboards      |