#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@VisaRBAC @VisaRTMMenuVisibility @Visa_B2BC_RBAC @Visa_Regression_Small @Visa_Regression

Feature: Test of accessibility of NetReveal menu items for B2BC RTM users

  Background:
    Given I open NetReveal Environment

  @MenuItems_B2bcAmlAnalyst
  Scenario: VSAML-4140 A test for asserting the menu item access for B2BC AML Analyst
    When I log into NetReveal as "test_b2bc_aml_a_01"
    Then I assert the following menu items are accessible
      | page                                        | title                 | isItemAvailable | isStepActive |
      | My Work->Home                               | Home Page             | is              | is           |
      | My Work->My Alerts->My Active Alerts        | My Alerts             | is              | is           |
      | My Work->My Cases->My Active Cases          | My Cases              | is              | is           |
      | Group Work->All Alerts                      | Search Alerts         | is              | is           |
      | Group Work->All Cases                       | Search All Cases      | is              | is           |
      | Back Office->Subjects->Customers            | Search Subjects       | is              | is           |
      | Back Office->Subjects->Associated Parties   | Search Subjects       | is              | is           |
      | Back Office->Transactions                   | Search Transactions   | is              | is           |
      | Back Office->Reports->List of Alerts Report | List of Alerts Report | is              | is           |
      | Dashboards->Detection Dashboard             | Detection Dashboard   | is              | is           |
      | My Work->My Alerts->Create Alert            | Create Alert          | is              | is           |
      | My Work->My Cases->Create Case              | Create Case           | is              | is           |


  @MenuItems_B2bcAmlManager
  Scenario: VSAML-4143 A test for asserting the menu item access for B2BC AML Manager
    When I log into NetReveal as "test_b2bc_aml_m_01"
    Then I assert the following menu items are accessible
      | page                                                    | title                   | isItemAvailable | isStepActive |
      | My Work->Home                                           | Home Page               | is              | is           |
      | My Work->My Alerts->My Active Alerts                    | My Alerts               | is              | is           |
      | My Work->My Cases->My Active Cases                      | My Cases                | is              | is           |
      | Group Work->All Alerts                                  | Search Alerts           | is              | is           |
      | Group Work->All Cases                                   | Search All Cases        | is              | is           |
      | Back Office->Subjects->Customers                        | Search Subjects         | is              | is           |
      | Back Office->Subjects->Associated Parties               | Search Subjects         | is              | is           |
      | Back Office->Transactions                               | Search Transactions     | is              | is           |
      | Back Office->Reports->List of Alerts Report             | List of Alerts Report   | is              | is           |
      | Back Office->Reports->Model Monitoring Report           | Model Monitoring Report | is              | is           |
      | Back Office->Reports->Reconciliation Report             | Reconciliation Report   | is              | is           |
      | Dashboards->Detection Dashboard                         | Detection Dashboard     | is              | is           |
      | Dashboards->Alerts Dashboard                            | Alerts Dashboard        | is              | is           |
      | Dashboards->Cases Dashboard                             | Cases Dashboard         | is              | is           |
      | Dashboards->Visa Callback Dashboard                     | Visa Callback Dashboard | is              | is           |
      | Administration->Queuing and Routing->Manage Queues      | Manage Queues           | is              | is           |
      | Administration->Queuing and Routing->Manage Subscribers | Manage Subscribers      | is              | is           |
      | Command And Control->Report Builder                     | Report Builder          | is              | is           |
      | My Work->My Alerts->Create Alert                        | Create Alert            | is              | is           |
      | My Work->My Cases->Create Case                          | Create Case             | is              | is           |


  @MenuItems_B2bcAmlQualityAssurance
  Scenario: VSAML-4144 A test for asserting the menu item access for B2BC AML Quality Assurance
    When I log into NetReveal as "test_b2bc_aml_qa_01"
    Then I assert the following menu items are accessible
      | page                                          | title                   | isItemAvailable | isStepActive |
      | Group Work->All Alerts                        | Search Alerts           | is              | is           |
      | Group Work->All Cases                         | Search All Cases        | is              | is           |
      | Back Office->Subjects->Customers              | Search Subjects         | is              | is           |
      | Back Office->Subjects->Associated Parties     | Search Subjects         | is              | is           |
      | Back Office->Transactions                     | Search Transactions     | is              | is           |
      | Back Office->Reports->List of Alerts Report   | List of Alerts Report   | is              | is           |
      | Back Office->Reports->Model Monitoring Report | Model Monitoring Report | is              | is           |
      | Back Office->Reports->Reconciliation Report   | Reconciliation Report   | is              | is           |
      | Dashboards->Alerts Dashboard                  | Alerts Dashboard        | is              | is           |
      | Dashboards->Cases Dashboard                   | Cases Dashboard         | is              | is           |
      | Command And Control->Report Builder           | Report Builder          | is              | is           |


  @MenuItems_B2bcAmlComplianceOfficer
  Scenario: VSAML-4146 A test for asserting the menu item access for B2BC AML Compliance Officer
    When I log into NetReveal as "test_b2bc_aml_co_02"
    Then I assert the following menu items are accessible
      | page                                                                   | title                                    | isItemAvailable | isStepActive |
      | My Work->Home                                                          | Home Page                                | is              | is           |
      | My Work->My Alerts->My Active Alerts                                   | My Alerts                                | is              | is           |
      | My Work->My Cases->My Active Cases                                     | My Cases                                 | is              | is           |
      | Group Work->All Alerts                                                 | Search Alerts                            | is              | is           |
      | Group Work->All Cases                                                  | Search All Cases                         | is              | is           |
      | Back Office->Subjects->Customers                                       | Search Subjects                          | is              | is           |
      | Back Office->Subjects->Associated Parties                              | Search Subjects                          | is              | is           |
      | Back Office->Transactions                                              | Search Transactions                      | is              | is           |
      | Back Office->Reports->List of Alerts Report                            | List of Alerts Report                    | is              | is           |
      | Back Office->Reports->Model Monitoring Report                          | Model Monitoring Report                  | is              | is           |
      | Back Office->Reports->Reconciliation Report                            | Reconciliation Report                    | is              | is           |
      | Dashboards->Detection Dashboard                                        | Detection Dashboard                      | is              | is           |
      | Dashboards->Alerts Dashboard                                           | Alerts Dashboard                         | is              | is           |
      | Dashboards->Cases Dashboard                                            | Cases Dashboard                          | is              | is           |
      | Dashboards->Visa Callback Dashboard                                    | Visa Callback Dashboard                  | is              | is           |
      | Administration->Authentication->Users                                  | Users                                    | is              | is           |
      | Administration->Authentication->Groups                                 | Groups                                   | is              | is           |
      | Administration->Operations->Lock Manager                               | Lock Manager                             | is              | is           |
      | Administration->Queuing and Routing->Manage Queues                     | Manage Queues                            | is              | is           |
      | Administration->Queuing and Routing->Manage Subscribers                | Manage Subscribers                       | is              | is           |
      | Scenario Manager - TM Suspicious Activity B2BC->Scenario Manager       | Configurations                           | is              | is           |
      | Scenario Manager - TM Suspicious Activity B2BC->Shared List Management | AML - Suspicious Activity Configurations | is              | is           |
      | Scenario Manager - TM Suspicious Activity B2BC->Refresh                | Refresh AML Configuration                | is              | is           |
      | Command And Control->Report Builder                                    | Report Builder                           | is              | is           |
      | Administration->Authentication->Create User                            | Create User                              | is              | is           |
      | Administration->Authentication->Create Group                           | Create Group                             | is              | is           |
      | My Work->My Alerts->Create Alert                                       | Create Alert                             | is              | is           |
      | My Work->My Cases->Create Case                                         | Create Case                              | is              | is           |
