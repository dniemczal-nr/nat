#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_00_A -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ISPT3_branch_FR_IMI_CIB_00_sanity
@ISPT3_branch_FR_IMI_CIB_00_sanity_00_A


Feature: 00 A WLM Import Internal lists

  Scenario Outline: Internal lists upload - necessary to build indexes
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I copy file "<ListFile>" into remote directory "<RemoteDirectory>"
    And I copy file "<FlagFile>" into remote directory "<RemoteDirectory>"

    Examples:
      | ListFile                                         | RemoteDirectory                                                                 | FlagFile                                              |
      | ./testFiles/ispt3/sanity/watchlists/keywords.txt | /opt/netreveal_batch/conf/wlm/listImport/ISP WC sanctions keywords list@default | ./testFiles/ispt3/sanity/watchlists/keywords.txt.flag |
      | ./testFiles/ispt3/sanity/watchlists/orgunits.txt | /opt/netreveal_batch/conf/wlm/listImport/ISP org unit codes@default             | ./testFiles/ispt3/sanity/watchlists/orgunits.txt.flag |

  Scenario Outline: I wait for the import state to change and assert there were no errors
    When I wait to have "<ListName>" imported within last two hours for "1800" seconds at maximum

    Examples:
      | ListName                       |
      | ISP org unit codes             |
      | ISP WC sanctions keywords list |
