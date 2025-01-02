#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_00_A -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ISPT3_branch_FR_IMI_CIB_00_sanity
@ISPT3_branch_FR_IMI_CIB_00_sanity_00_A


Feature: 00 A WLM Import Internal lists

  Scenario Outline: Internal lists upload - necessary to build indexes
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I copy file "<ListFile>" into remote directory "<RemoteDirectory>"
    And I copy file "./testFiles/ispt3/sanity/watchlists_IMICIB/definition.properties" into remote directory "<RemoteDirectory>"
    And I copy file "<FlagFile>" into remote directory "<RemoteDirectory>"

    Examples:
      | ListFile                                                                      | RemoteDirectory                                                                 | FlagFile                                                                           |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/keywords.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ISP WC sanctions keywords list@default | ./testFiles/ispt3/sanity/watchlists_IMICIB/keywords.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/orgunits.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ISP org unit codes@default             | ./testFiles/ispt3/sanity/watchlists_IMICIB/orgunits.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Madrid.txt                | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_Madrid@default                | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Madrid.txt.flag                |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/EU_Frozen.txt                      | /opt/netreveal_batch/conf/wlm/listImport/EU_Frozen@default                      | ./testFiles/ispt3/sanity/watchlists_IMICIB/EU_Frozen.txt.flag                      |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Internal List CFT.txt              | /opt/netreveal_batch/conf/wlm/listImport/Internal List CFT@default              | ./testFiles/ispt3/sanity/watchlists_IMICIB/Internal List CFT.txt.flag              |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/List_of_subjects_with_note_18.txt  | /opt/netreveal_batch/conf/wlm/listImport/List_of_subjects_with_Note_18@default  | ./testFiles/ispt3/sanity/watchlists_IMICIB/List_of_subjects_with_note_18.txt.flag  |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_All_IntesaSanPaolo.txt    | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_all_IntesaSanpaolo@default    | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_All_IntesaSanPaolo.txt.flag    |
      # | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_custom_IntesaSanPaolo.txt | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_custom_IntesaSanPaolo@default | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_custom_IntesaSanPaolo.txt.flag |
      # | ./testFiles/ispt3/sanity/watchlists_IMICIB/Moodys Watchlist.txt               | /opt/netreveal_batch/conf/wlm/listImport/Moodys Watchlist@default               | ./testFiles/ispt3/sanity/watchlists_IMICIB/Moodys Watchlist.txt.flag               |

  @ignore
  Scenario Outline: I wait for the import state to change and assert there were no errors
    When I wait to have "<ListName>" imported within last two hours for "600" seconds at maximum

    Examples:
      | ListName                       |
      | ISP org unit codes             |
      | ISP WC sanctions keywords list |
#      | Bad_Guys_all_IntesaSanpaolo    |
#      | Bad_Guys_custom_IntesaSanPaolo |
#      | Bad_Guys_Madrid                |
#      | EU_Frozen                      |
#      | Internal List CFT              |
#      | List_of_subjects_with_Note_18  |
#      | Moodys Watchlist               |
