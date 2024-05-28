@removeEarFiles

Feature: Remove EAR files

  # Feature file created, because basic script for removing Ear files doesn't work properly (it doesn't remove old ear files
  # and they are staying in the QAAT environment and takes up its memory. Sometimes there are failures because of that).

  Scenario: A test for NetReveal Login
    When I send ssh command: "rm -r /opt/IBM/WebSphere/AppServer-9.0.0.10/profiles/AppSrv01/installedApps/localhostNode01Cell/NetReveal*"
    When I send ssh command: "rm -r /opt/IBM/WebSphere/AppServer-9.0.0.10/profiles/AppSrv01/config/cells/localhostNode01Cell/applications/NetReveal*"
    When I send ssh command: "rm -r /opt/IBM/WebSphere/AppServer-9.0.0.10/profiles/AppSrv01/config/cells/localhostNode01Cell/blas/NetReveal*"
    When I send ssh command: "rm -r /opt/IBM/WebSphere/AppServer-9.0.0.10/profiles/AppSrv01/config/cells/localhostNode01Cell/cus/NetReveal*"
    When I send ssh command: "rm -r /opt/IBM/WebSphere/AppServer-9.0.0.10/profiles/AppSrv01/config/temp/download/cells/localhostNode01Cell/applications/NetReveal*"
    When I send ssh command: "rm -r /opt/IBM/WebSphere/AppServer-9.0.0.10/profiles/AppSrv01/config/temp/download/cells/localhostNode01Cell/blas/NetReveal*"
    When I send ssh command: "rm -r /opt/IBM/WebSphere/AppServer-9.0.0.10/profiles/AppSrv01/config/temp/download/cells/localhostNode01Cell/cus/NetReveal*"
