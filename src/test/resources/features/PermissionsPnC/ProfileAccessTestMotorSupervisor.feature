#mvn clean verify -Dtags="@TC_ADMIN_IT_PNC_01" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeHeadlessImpl -Dmaximise=true

@Sanity_PNC
@Permission_PNC


Feature: Profile access

  Background:
    Given I open NetReveal Environment


  @TC_MSUPERVISOR_PNC_01
  @TC_MSUPERVISOR_PNC
  Scenario: TC_ADMIN_FIRST_PART
    When I log into NetReveal as "motorsupervisor"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                   | status  |
      | My Work->My Alerts->My Active Alerts                       | visible |
      | My Work->My Cases->My Active Cases                         | visible |
      | My Work->My Cases->Create Case                             | visible |
      | My Work->My Case Groups->My Case Groups                    | visible |
      | My Work->My Case Groups->Create Case Group                 | visible |
      | My Work->My Tasks->Daily View                              | visible |
      | My Work->My Tasks->Weekly View                             | visible |
      | My Work->My Tasks->Overdue                                 | visible |

      | My Work->My Delegated Tasks->Daily View                    | visible |
      | My Work->My Delegated Tasks->Weekly View                   | visible |
      | My Work->My Delegated Tasks->Overdue                       | visible |

      | My Work->My Notifications->Inbox                           | visible |
      | My Work->My Notifications->Sent Items                      | visible |
      | My Work->My Notifications->Deleted Items                   | visible |

      | Group Work->All Alerts                                     | visible |
      | Group Work->All Cases                                      | visible |
      | Group Work->All Case Groups                                | visible |

      | Source Data->Subjects                                      | visible |
      | Source Data->Intelligence                                  | visible |

      | Command And Control->Report Builder                        | visible |

      | Help->Command And Control Report Builder User Guide        | visible |
      | Help->About                                                | visible |
    And I am logging out
