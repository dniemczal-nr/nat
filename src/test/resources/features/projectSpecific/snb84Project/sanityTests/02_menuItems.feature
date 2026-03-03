#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=
#snb_qa1 -Dcucumber.filter.tags=@SNBv8_NetRevealLoginWithSanity

@SNBv8_MenuItems

Feature: Test of accessibility of NetReveal menu items for users

  Background:
    Given I open NetReveal Environment

  @MenuItemsAreAvailableAsExpected
  Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active

    @MenuItems_Admin
    @OOTB_Permissions
    Examples:
      | user  | page                                                                     | title                                    | isItemAvailable | isStepActive |
  #My Work
      | admin | My Work->Home                                                            | Home Page                                | is              | is not       |
                  # My Alerts
      | admin | My Work->My Alerts                                                       |                                          | is              | is not       |
      #| admin | My Work->My Alerts->My Active Alerts                                     | My Alerts                                | is              | is           |
      #| admin | My Work->My Alerts->Create Alert                                         | Create Alert                             | is              | is           |
                  # Get Next SP Alert
      #| admin | My Work->Get Next SP Alert                                               |                                          | is              | is           |
                  # Get Next TF Alert
      #| admin | My Work->Get Next TF Alert                                               |                                          | is              | is           |
                  # My Cases
      | admin | My Work->My Cases                                                        |                                          | is              | is not       |
      #| admin | My Work->My Cases->My Active Cases                                       | My Cases                                 | is              | is           |
      #| admin | My Work->My Cases->Create Case                                           | Create Case                              | is              | is           |
                  # My Minor Groups
      #| admin | My Work->My Minor Groups                                                 |                                          | is              | is not       |
      #| admin | My Work->My Minor Groups->My Minor Groups                                | My Minor Groups                          | is              | is           |
      #| admin | My Work->My Minor Groups->Create Minor Group                             | Create Minor Group                       | is              | is           |
                  # My Tasks
      | admin | My Work->My Tasks                                                        |                                          | is              | is not       |
      #| admin | My Work->My Tasks->Daily View                                            | My Tasks                                 | is              | is           |
      #| admin | My Work->My Tasks->Weekly View                                           | My Tasks                                 | is              | is           |
      #| admin | My Work->My Tasks->Overdue                                               | My Tasks                                 | is              | is           |
                  # My Delegated Tasks
      #| admin | My Work->My Delegated Tasks                                              |                                          | is              | is not       |
      #| admin | My Work->My Delegated Tasks->Daily View                                  | My Delegated Tasks                       | is              | is           |
      #| admin | My Work->My Delegated Tasks->Weekly View                                 | My Delegated Tasks                       | is              | is           |
      #| admin | My Work->My Delegated Tasks->Overdue                                     | My Delegated Tasks                       | is              | is           |
                  # My Notifications
      #| admin | My Work->My Notifications                                                |                                          | is              | is not       |
#      | admin | My Work->My Notifications->Inbox                                         | Notifications                            | is not          | is not       |
      #| admin | My Work->My Notifications->Sent Items                                    | Notifications                            | is              | is           |
      #| admin | My Work->My Notifications->Deleted Items                                 | Notifications                            | is              | is           |
    #Group Work
      #| admin | Group Work                                                               |                                          | is              | is not       |
      #| admin | Group Work->All Alerts                                                   | Search Alerts                            | is              | is           |
      #| admin | Group Work->Alerting Subjects                                            | Alerting Subjects                        | is              | is           |
      #| admin | Group Work->All Screening Batches                                        | All Screening Batches                    | is              | is           |
#      | admin | Group Work->Acquisition Progress                                         | Acquisition Progress                     | no              | is not       |
      #| admin | Group Work->All Minor Groups                                             | Search Minor Groups                      | is              | is           |
      #| admin | Group Work->All Cases                                                    | Search All Cases                         | is              | is           |
      #| admin | Group Work->Transaction Worklist                                         | Transaction Worklist                     | is              | is           |
    #Back Office
                  # Subjects
      #| admin | Back Office                                                              |                                          | is              | is not       |
      #| admin | Back Office->Subjects->Customers                                         | Search Subjects                          | is              | is           |
      #| admin | Back Office->Subjects->Associated Parties                                | Search Subjects                          | is              | is           |
      #| admin | Back Office->Subjects->Counterparties                                    | Search Subjects                          | is              | is           |
      #| admin | Back Office->Transactions                                                | Search Transactions                      | is              | is           |
      #| admin | Back Office->Cards                                                       | Search Cards                             | is              | is           |
      #| admin | Back Office->Events                                                      | Search Events                            | is not          | is not       |
      #| admin | Back Office->Accounts                                                    | Search Accounts                          | is              | is           |
    #Dashboards
      | admin | Dashboards                                                               |                                          | is              | is not       |
      | admin | Dashboards->Alerts Dashboard                                             | Alerts Dashboard                         | is              | is           |
      #| admin | Dashboards->Sanction & PEP MIS Alerts                                    | Sanction & PEP MIS                       | is              | is           |
#      | admin | Dashboards->Customer Risk Dashboard                                      | Customer Risk Dashboard                  | is              | is           |
