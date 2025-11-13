#clean verify -Dcucumber.filter.tags=@02WLMSP -Dbrowser=chrome -Dapplication.environment=QA4 -Dapplication.hostname=ui-lb.qa4.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AbCDDBatchRegression
@00ListImport

Feature: 00 WLM Import Internal lists

  Scenario Outline: CDD WLM S&P  - I upload internal watchlists
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I copy file "<ListFile>" into remote directory "<RemoteDirectory>"
    And I copy file "<FlagFile>" into remote directory "<RemoteDirectory>"

    Examples:
      | ListFile                                                  | RemoteDirectory                                                          | FlagFile                                                       |
      | .testFiles/alexbank/cdd/listImport/BOA Egypt PEP List.txt | /opt/netreveal_batch/conf/wlm/listImport/BOA Egypt Bad Guys list@default | .testFiles/alexbank/cdd/listImport/BOA Egypt PEP List.txt.flag |

  Scenario Outline: I wait for the import state to change and assert there were no errors
    When I wait to have "<ListName>" imported within last two hours for "900" seconds at maximum

    Examples:
      | ListName                |
      | BOA Egypt Bad Guys list |
