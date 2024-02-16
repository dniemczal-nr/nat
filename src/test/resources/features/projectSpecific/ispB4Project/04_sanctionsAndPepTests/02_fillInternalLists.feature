#clean verify -Dcucumber.filter.tags=@02WLMSP -Dbrowser=chrome -Dapplication.environment=QA4 -Dapplication.hostname=ui-lb.qa4.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspWlmSP
@02WLMSP

Feature: 02 WLM Import Internal lists

  Scenario Outline: WLM S&P 03 - I upload internal watchlists
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I check the number of full screening signals today and store it
    When I copy file "<ListFile>" into remote directory "<RemoteDirectory>"
    And I copy file "<FlagFile>" into remote directory "<RemoteDirectory>"

    Examples:
      | ListFile                                       | RemoteDirectory                                            | FlagFile                                            |
      | ./testFiles/isp/wlmsp/internalLists/frozen.txt | /opt/netreveal_batch/conf/wlm/listImport/EU Frozen@default | ./testFiles/isp/wlmsp/internalLists/frozen.txt.flag |

  Scenario Outline: I wait for the import state to change and assert there were no errors
    When I wait to have "<ListName>" imported within last two hours for "900" seconds at maximum
    Then I assert that "<ListName>" has correct import state
    And I assert that "<ListName>" has more than one record imported

    Examples:
      | ListName  |
      | EU Frozen |