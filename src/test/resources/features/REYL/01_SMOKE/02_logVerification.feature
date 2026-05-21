#mvn clean verify -Dcucumber.filter.tags=@REYL_SMOKE_02 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_SMOKE
@REYL_SMOKE_02
@TC-002

Feature: 01 Smoke - 02 - Application logs check for errors

  Scenario Outline: Checking logs on "<host>"
    When I open connection with the "<host>" and send the "<command>"
    Then I assert that the response is empty

    Examples:
      | host | command                                   |
      | UI1  | grep ERROR $UI_HOME/logs/importexport.log |
      | UI2  | grep ERROR $UI_HOME/logs/importexport.log |
      | RT1  | grep ERROR $RT_HOME/logs/importexport.log |
      | RT2  | grep ERROR $RT_HOME/logs/importexport.log |
      | RTDE | trb \| grep ERROR                         |
      | RTDE | trd \| grep ERROR                         |

  Scenario Outline: Checking logs on "<host>" with command loaded from file
    When I open connection with the "<host>" and send the command from file "<filePath>"
    Then I assert that the response is empty

    Examples:
      | host | filePath                                                            |
      | UI1  | ./testFiles/ispt3/sanity/application_checks/jboss_serverlog         |
      | UI1  | ./testFiles/ispt3/sanity/application_checks/ui_applicationlog       |
      | UI1  | ./testFiles/ispt3/sanity/application_checks/ui_applicationacq       |
      | UI2  | ./testFiles/ispt3/sanity/application_checks/jboss_serverlog         |
      | UI2  | ./testFiles/ispt3/sanity/application_checks/ui_applicationlog       |
      | UI2  | ./testFiles/ispt3/sanity/application_checks/ui_applicationacq       |
      | RT1  | ./testFiles/ispt3/sanity/application_checks/jboss_serverlog         |
      | RT1  | ./testFiles/ispt3/sanity/application_checks/rt_applicationacq_check |
      | RT2  | ./testFiles/ispt3/sanity/application_checks/jboss_serverlog         |
      | RT2  | ./testFiles/ispt3/sanity/application_checks/rt_applicationacq_check |
