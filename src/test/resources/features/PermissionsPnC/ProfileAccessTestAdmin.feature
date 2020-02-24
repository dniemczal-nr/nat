#mvn clean verify -Dtags="@TC_ADMIN_IT_PNC_01" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeHeadlessImpl -Dmaximise=true


@Sanity_PNC
@Permission_PNC
@TC_ADMIN_IT_PNC
Feature: Profile access

  Background:
    Given I open NetReveal Environment


  @TC_ADMIN_IT_PNC_01
  Scenario: TC_ADMIN_FIRST_PART
    When I log into NetReveal as "admin"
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

      | Administration->Authentication->Users                      | visible |
      | Administration->Authentication->Create User                | visible |
      | Administration->Authentication->Groups                     | visible |
      | Administration->Authentication->Create Group               | visible |
      | Administration->Authentication->Home Page Editor           | visible |
      | Administration->Authentication->LDAP Servers               | visible |

      | Administration->Maintenance                                | visible |

      | Administration->User Monitoring->User Trace Results        | visible |

      | Administration->Authorisation->Roles                       | visible |
      | Administration->Authorisation->Permission Editor           | visible |
      | Administration->Authorisation->Domains                     | visible |
      | Administration->Authorisation->Organizational Units        | visible |

      | Administration->Auditing->Audit Log Search                 | visible |
      | Administration->Auditing->Audit Configuration              | visible |
      | Administration->Auditing->User Summary                     | visible |
      | Administration->Auditing->Permission Analysis              | visible |
      | Administration->Auditing->Role Analysis                    | visible |

      | Administration->Security->Security Classifications         | visible |
      | Administration->Security->Authentication Control           | visible |

      | Administration->Session Management->Active Sessions        | visible |
      | Administration->Session Management->Session Parameters     | visible |

      | Administration->Scheduler->Job Schedules                   | visible |

      | Administration->Connectivity->Dynamic DataSources          | visible |
      | Administration->Connectivity->DataSource Parameters        | visible |
      | Administration->Connectivity->External Connectors          | visible |

      | Administration->System->Installed Modules                  | visible |
      | Administration->System->System Parameters                  | visible |
      | Administration->System->Licencing                          | visible |

      | Administration->Config Management->Menu Editor             | visible |
      | Administration->Config Management->Import Configuration    | visible |
      | Administration->Config Management->Export Configuration    | visible |

      | Administration->Operations->Lock Manager                   | visible |
      | Administration->Operations->System Metrics                 | visible |
      | Administration->Operations->Server States                  | visible |
      | Administration->Operations->User Activity Traces           | visible |
      | Administration->Operations->Tracing Parameters             | visible |
      | Administration->Operations->Database Release History       | visible |
      | Administration->Operations->Login Notices                  | visible |

      | Administration->Batch Process Monitor                      | visible |
      | Administration->Queuing and Routing->Manage Queues         | visible |
      | Administration->Queuing and Routing->Manage Subscribers    | visible |
      | Administration->Queuing and Routing->Manage Workflow Rules | visible |
      | Administration->Queuing and Routing->Manage Expressions    | visible |
      | Administration->Queuing and Routing->Import Configuration  | visible |
      | Administration->Queuing and Routing->Export Configuration  | visible |
      | Administration->Queuing and Routing->Reload Configuration  | visible |
    And I am logging out

  @TC_ADMIN_IT_PNC_02
  Scenario: TC_ADMIN_SECOND_PART
    When I log into NetReveal as "admin"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                   | status  |
      | Workflow Configurator->Workflows                           | visible |
      | Workflow Configurator->Import Workflows                    | visible |
      | Workflow Configurator->Export Workflows                    | visible |
      | Workflow Configurator->Merge Workflows                     | visible |
      | Workflow Configurator->Reload Workflows                    | visible |
      | Workflow Configurator->Consistency Checking Tools          | visible |

      | Services Manager->Services Configuration                   | visible |
      | Services Manager->Import Configuration                     | visible |
      | Services Manager->Export Configuration                     | visible |
      | Services Manager->Reload Configuration                     | visible |
      | Services Manager->Send Test Message                        | visible |
      | Services Manager->Error Log                                | visible |

      | Services Manager->Operations->Monitoring Configuration     | visible |
      | Services Manager->Operations->Monitoring                   | visible |

      | Command And Control->Configuration                         | visible |
      | Command And Control->Export Configuration                  | visible |
      | Command And Control->Import Configuration                  | visible |
      | Command And Control->Reload Configuration                  | visible |
      | Command And Control->Report Builder                        | visible |
      | Command And Control->Metric Jobs                           | visible |

      | Scorecard Manager                                          | visible |

      | Help->Services Manager User Guide                          | visible |
      | Help->Command And Control Report Builder User Guide        | visible |
      | Help->About                                                | visible |
    And I am logging out
