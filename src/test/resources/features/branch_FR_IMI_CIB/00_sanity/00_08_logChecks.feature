#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_08 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@ISPT3_branch_FR_IMI_CIB_00_sanity @ISPT3_branch_FR_IMI_CIB_00_sanity_08
Feature: 00 Sanity - 08 - Application logs check for errors

  Scenario Outline: Checking the status of "<applicationHost>"
    When I open connection with the "<applicationHost>" and send the "<command>"
    Then I assert that the response is empty

    Examples:
      | applicationHost | command                                                                                                                                                                                              |
      | UI              | grep ERROR $UI_HOME/logs/importexport.log                                                                                                                                                            |
      | UI2             | grep ERROR $UI_HOME/logs/importexport.log                                                                                                                                                            |
      | RT              | grep ERROR $PROC_HOME/logs/acquisition/applicationACQ.log \\\| grep -v -E 'correlated response timeout'                                                                                            |
      | RT              | grep ERROR $RT_HOME/logs/acquisition/applicationACQ.log \\\| grep -v -E 'correlated response timeout'                                                                                              |
      | RT              | grep ERROR $RT_HOME/logs/application.log \\\| grep -v -E 'correlated response timeout'                                                                                                             |
      | RT              | grep ERROR $RT_HOME/logs/importexport.log                                                                                                                                                            |
      | RT2             | grep ERROR $PROC_HOME/logs/acquisition/applicationACQ.log \\\| grep -v -E 'correlated response timeout'                                                                                            |
      | RT2             | grep ERROR $RT_HOME/logs/acquisition/applicationACQ.log \\\| grep -v -E 'correlated response timeout'                                                                                              |
      | RT2             | grep ERROR $RT_HOME/logs/application.log \\\| grep -v -E 'correlated response timeout'                                                                                                             |
      | RT2             | grep ERROR $RT_HOME/logs/importexport.log                                                                                                                                                            |
      | BATCH           | grep ERROR $AGS_HOME/logs/application.log \\\| grep -v -E 'CSVListImport:402\\\|ListLogicFacadeImpl:4055\\\|WLMImportListHelper:101\\\|ListLogicFacadeWrapper:1247\\\|ImportCustomListJob:256'   |
      | BATCH           | grep ERROR $AGS_HOME/logs/importexport.log                                                                                                                                                           |
      | BATCH           | grep ERROR $AGS_HOME/logs/acquisition/applicationACQ.log                                                                                                                                             |
      | BATCH           | grep ERROR $BATCH_HOME/logs/application.log \\\| grep -v -E 'CSVListImport:402\\\|ListLogicFacadeImpl:4055\\\|WLMImportListHelper:101\\\|ListLogicFacadeWrapper:1247\\\|ImportCustomListJob:256' |
      | BATCH           | grep ERROR $BATCH_HOME/logs/importexport.log                                                                                                                                                         |
      | BATCH           | grep ERROR $BATCH_HOME/logs/acquisition/applicationACQ.log                                                                                                                                           |
      | BATCH           | grep ERROR $IGS_HOME/logs/application.log \\\| grep -v -E 'CSVListImport:402\\\|ListLogicFacadeImpl:4055\\\|WLMImportListHelper:101\\\|ListLogicFacadeWrapper:1247\\\|ImportCustomListJob:256'   |
      | BATCH           | grep ERROR $IGS_HOME/logs/importexport.log                                                                                                                                                           |
      | BATCH           | grep ERROR $IGS_HOME/logs/acquisition/applicationACQ.log                                                                                                                                             |

  Scenario Outline: Checking the status of "<applicationHost>"
    When I open connection with the "<applicationHost>" and send the command from file "<filePath>"
    Then I assert that the response is empty

    Examples:
      | applicationHost | filePath                                                      |
      | UI              | ./testFiles/ispt3/sanity/application_checks/jboss_serverlog   |
      | UI              | ./testFiles/ispt3/sanity/application_checks/ui_applicationlog |
      | UI              | ./testFiles/ispt3/sanity/application_checks/ui_applicationacq |
      | UI2             | ./testFiles/ispt3/sanity/application_checks/jboss_serverlog   |
      | UI2             | ./testFiles/ispt3/sanity/application_checks/ui_applicationlog |
      | UI2             | ./testFiles/ispt3/sanity/application_checks/ui_applicationacq |
      | RT              | ./testFiles/ispt3/sanity/application_checks/jboss_serverlog   |
      | RT2             | ./testFiles/ispt3/sanity/application_checks/jboss_serverlog   |
