#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_00_sanity_00_A -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ISPT3_branch_HO_00_sanity
@ISPT3_branch_HO_00_sanity_00_A


Feature: 00 A WLM Import Internal lists

  @wlm_list_uploads
  Scenario Outline: Internal lists upload - necessary to build indexes
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I copy file "<ListFile>" into remote directory "<RemoteDirectory>"
    And I copy file "./testFiles/ispt3/sanity/watchlists_HO/definition.properties" into remote directory "<RemoteDirectory>"
    And I copy file "<FlagFile>" into remote directory "<RemoteDirectory>"

    Examples:
      | ListFile                                                                  | RemoteDirectory                                                                 | FlagFile                                                                       |
      | ./testFiles/ispt3/sanity/watchlists_HO/keywords.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ISP WC sanctions keywords list@default | ./testFiles/ispt3/sanity/watchlists_HO/keywords.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_HO/orgunits.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ISP org unit codes@default             | ./testFiles/ispt3/sanity/watchlists_HO/orgunits.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_All_IntesaSanPaolo.txt    | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_all_IntesaSanpaolo@default    | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_All_IntesaSanPaolo.txt.flag    |
      | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Madrid.txt                | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_Madrid@default                | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Madrid.txt.flag                |
      | ./testFiles/ispt3/sanity/watchlists_HO/EU_Frozen.txt                      | /opt/netreveal_batch/conf/wlm/listImport/EU_Frozen@default                      | ./testFiles/ispt3/sanity/watchlists_HO/EU_Frozen.txt.flag                      |
      | ./testFiles/ispt3/sanity/watchlists_HO/Internal List CFT.txt              | /opt/netreveal_batch/conf/wlm/listImport/Internal List CFT@default              | ./testFiles/ispt3/sanity/watchlists_HO/Internal List CFT.txt.flag              |
      | ./testFiles/ispt3/sanity/watchlists_HO/List_of_subjects_with_note_18.txt  | /opt/netreveal_batch/conf/wlm/listImport/List_of_subjects_with_Note_18@default  | ./testFiles/ispt3/sanity/watchlists_HO/List_of_subjects_with_note_18.txt.flag  |
      # | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_custom_IntesaSanPaolo.txt | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_custom_IntesaSanPaolo@default | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_custom_IntesaSanPaolo.txt.flag |
      # | ./testFiles/ispt3/sanity/watchlists_HO/Moodys Watchlist.txt               | /opt/netreveal_batch/conf/wlm/listImport/Moodys Watchlist@default               | ./testFiles/ispt3/sanity/watchlists_HO/Moodys Watchlist.txt.flag               |


  Scenario Outline: I wait for the import state to change and assert there were no errors
    When I wait to have "<ListName>" imported within last two hours for "1800" seconds at maximum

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


    @ignore
    @customer_prerequisites
  Scenario Outline: I put all of the batch files needed for processing into the acquisition directory
    Given I increment endofday by one for orgUnit code: "0306900000"
    And I open NetReveal Environment
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I read and store date from endofday file from BATCH server for orgUnit code: "<orgunit>"
    And I insert file "<filename>" from "<filepath>" with correct end of day into "<orgunit>" orgunit directory

    Examples:
      | filename                       | filepath                                  | orgunit    |
      | ACCOUNT_STATUS_YYYYMMDD.txt    | ./testFiles/ispt3/background/common/ | 0306900000 |
      | BRANCH_YYYYMMDD.txt            | ./testFiles/ispt3/background/common/ | 0306900000 |
      | COUNTRY_YYYYMMDD.txt           | ./testFiles/ispt3/background/common/ | 0306900000 |
      | CURRENCY_YYYYMMDD.txt          | ./testFiles/ispt3/background/common/ | 0306900000 |
      | CUSTOMER_CATEGORY_YYYYMMDD.txt | ./testFiles/ispt3/background/common/ | 0306900000 |
      | CUSTOMER_STATUS_YYYYMMDD.txt   | ./testFiles/ispt3/background/common/ | 0306900000 |
      | CUSTOMER_TYPE_YYYYMMDD.txt     | ./testFiles/ispt3/background/common/ | 0306900000 |
