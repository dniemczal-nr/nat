#mvn clean verify -Dcucumber.filter.tags=@T3_00_08 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Sanity
@T3_00_08

Feature: 00 Sanity - 08 - Application logs check for errors

  Scenario Outline: Checking the status of "<applicationHost>"
    When I open connection with the "<applicationHost>" and send the "<command>"
    Then I assert that the response "<contains>" the expected result

    Examples:
      | applicationHost | contains                 | command                                                          |
      | UI              | Active: active (running) | grep " ERROR " "$JBOSS_HOME"/standalone/log/server.log           |
      | UI              | Active: active (running) | grep " ERROR " "$UI_HOME"/logs/application.log                   |
      | UI              | Active: active (running) | grep " ERROR " "$UI_HOME"/logs/importexport.log                  |
      | UI              | Active: active (running) | grep " ERROR " "$UI_HOME"/logs/acquisition/applicationACQ.log    |
      | UI              | Active: active (running) | grep " ERROR " "$UI_HOME"/logs/wlm/applicationWLM.log            |
      | UI2             | Active: active (running) | grep " ERROR " "$JBOSS_HOME"/standalone/log/server.log           |
      | UI2             | Active: active (running) | grep " ERROR " "$UI_HOME"/logs/application.log                   |
      | UI2             | Active: active (running) | grep " ERROR " "$UI_HOME"/logs/importexport.log                  |
      | UI2             | Active: active (running) | grep " ERROR " "$UI_HOME"/logs/acquisition/applicationACQ.log    |
      | UI2             | Active: active (running) | grep " ERROR " "$UI_HOME"/logs/wlm/applicationWLM.log            |
      | RT              | Active: active (running) | grep " ERROR " "$JBOSS_HOME"/standalone/log/server.log           |
      | RT              | Active: active (running) | grep " ERROR " "$PROC_HOME"/logs/acquisition/applicationACQ.log  |
      | RT              | Active: active (running) | grep " ERROR " "$RT_HOME"/logs/acquisition/applicationACQ.log    |
      | RT              | Active: active (running) | grep " ERROR " "$RT_HOME"/logs/application.log                   |
      | RT              | Active: active (running) | grep " ERROR " "$RT_HOME"/logs/importexport.log                  |
      | RT              | Active: active (running) | grep " ERROR " "$RT_HOME"/logs/acquisition/applicationACQ.log    |
      | RT              | Active: active (running) | grep " ERROR " "$RT_HOME"/logs/wlm/applicationWLM.log            |
      | RT2             | Active: active (running) | grep " ERROR " "$JBOSS_HOME"/standalone/log/server.log           |
      | RT2             | Active: active (running) | grep " ERROR " "$PROC_HOME"/logs/acquisition/applicationACQ.log  |
      | RT2             | Active: active (running) | grep " ERROR " "$RT_HOME"/logs/acquisition/applicationACQ.log    |
      | RT2             | Active: active (running) | grep " ERROR " "$RT_HOME"/logs/application.log                   |
      | RT2             | Active: active (running) | grep " ERROR " "$RT_HOME"/logs/importexport.log                  |
      | RT2             | Active: active (running) | grep " ERROR " "$RT_HOME"/logs/acquisition/applicationACQ.log    |
      | RT2             | Active: active (running) | grep " ERROR " "$RT_HOME"/logs/wlm/applicationWLM.log            |
      | BATCH           | Active: active (running) | grep " ERROR " "$AGS_HOME"/logs/application.log                  |
      | BATCH           | Active: active (running) | grep " ERROR " "$AGS_HOME"/logs/importexport.log                 |
      | BATCH           | Active: active (running) | grep " ERROR " "$AGS_HOME"/logs/acquisition/applicationACQ.log   |
      | BATCH           | Active: active (running) | grep " ERROR " "$AGS_HOME"/logs/wlm/applicationWLM.log           |
      | BATCH           | Active: active (running) | grep " ERROR " "$BATCH_HOME"/logs/application.log                |
      | BATCH           | Active: active (running) | grep " ERROR " "$BATCH_HOME"/logs/importexport.log               |
      | BATCH           | Active: active (running) | grep " ERROR " "$BATCH_HOME"/logs/acquisition/applicationACQ.log |
      | BATCH           | Active: active (running) | grep " ERROR " "$BATCH_HOME"/logs/wlm/applicationWLM.log         |
      | BATCH           | Active: active (running) | grep " ERROR " "$IGS_HOME"/logs/application.log                  |
      | BATCH           | Active: active (running) | grep " ERROR " "$IGS_HOME"/logs/importexport.log                 |
      | BATCH           | Active: active (running) | grep " ERROR " "$IGS_HOME"/logs/acquisition/applicationACQ.log   |
      | BATCH           | Active: active (running) | grep " ERROR " "$IGS_HOME"/logs/wlm/applicationWLM.log           |
