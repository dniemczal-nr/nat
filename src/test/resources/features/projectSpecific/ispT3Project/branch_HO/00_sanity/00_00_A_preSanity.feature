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
      | ListFile                                                                                     | RemoteDirectory                           | FlagFile                                                                                          |
      | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Amsterdam.txt                                | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Amsterdam.txt.flag                                |
      | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Dublin.txt                                   | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Dublin.txt.flag                                   |
      | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Frankfurt.txt                                | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Frankfurt.txt.flag                                |
      | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_London.txt                                   | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_London.txt.flag                                   |
      | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Luxembourg.txt                               | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Luxembourg.txt.flag                               |
      | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Madrid.txt                                   | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Madrid.txt.flag                                   |
      | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Paris.txt                                    | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Paris.txt.flag                                    |
      | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Warsaw.txt                                   | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_Warsaw.txt.flag                                   |
      | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_all_IntesaSanpaolo.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_all_IntesaSanpaolo.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_custom_IntesaSanPaolo.txt                    | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Bad_Guys_custom_IntesaSanPaolo.txt.flag                    |
      | ./testFiles/ispt3/sanity/watchlists_HO/EU_Frozen.txt                                         | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/EU_Frozen.txt.flag                                         |
      | ./testFiles/ispt3/sanity/watchlists_HO/ISF_BL_Intesa_Sanpaolo_Paris.txt                      | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/ISF_BL_Intesa_Sanpaolo_Paris.txt.flag                      |
      | ./testFiles/ispt3/sanity/watchlists_HO/ISP NY MSD.txt                                        | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/ISP NY MSD.txt.flag                                        |
      | ./testFiles/ispt3/sanity/watchlists_HO/ISP WC sanctions keywords list-W1W2NY.txt             | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/ISP WC sanctions keywords list-W1W2NY.txt.flag             |
      | ./testFiles/ispt3/sanity/watchlists_HO/ISP org unit codes.txt                                | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/ISP org unit codes.txt.flag                                |
      | ./testFiles/ispt3/sanity/watchlists_HO/Internal List CFT.txt                                 | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Internal List CFT.txt.flag                                 |
      | ./testFiles/ispt3/sanity/watchlists_HO/Lettres de la CSSF.txt                                | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Lettres de la CSSF.txt.flag                                |
      | ./testFiles/ispt3/sanity/watchlists_HO/List_of_subjects_with_Note_18.txt                     | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/List_of_subjects_with_Note_18.txt.flag                     |
      | ./testFiles/ispt3/sanity/watchlists_HO/Manchester_Terrorists.txt                             | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Manchester_Terrorists.txt.flag                             |
      | ./testFiles/ispt3/sanity/watchlists_HO/Moodys Watchlist.txt                                  | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Moodys Watchlist.txt.flag                                  |
      | ./testFiles/ispt3/sanity/watchlists_HO/NL_Terrorists.txt                                     | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/NL_Terrorists.txt.flag                                     |
      | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2017 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2017 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2018 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2018 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2019 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2019 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2020 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2020 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2021 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2021 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2022 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2022 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2023 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2023 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2024 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-2024 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-up to 2016 Detections.txt                 | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Ordonnances-up to 2016 Detections.txt.flag                 |
      | ./testFiles/ispt3/sanity/watchlists_HO/Parquet Personne morale.txt                           | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Parquet Personne morale.txt.flag                           |
      | ./testFiles/ispt3/sanity/watchlists_HO/Parquet Russian List.txt                              | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Parquet Russian List.txt.flag                              |
      | ./testFiles/ispt3/sanity/watchlists_HO/Sanction Management Rules Luxembourg Pays A and B.txt | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/Sanction Management Rules Luxembourg Pays A and B.txt.flag |
      | ./testFiles/ispt3/sanity/watchlists_HO/definition.properties                                 | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/definition.properties.flag                                 |
      | ./testFiles/ispt3/sanity/watchlists_HO/keywords.txt                                          | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/keywords.txt.flag                                          |
      | ./testFiles/ispt3/sanity/watchlists_HO/orgunits.txt                                          | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_HO/orgunits.txt.flag                                          |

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
      | filename                       | filepath                             | orgunit    |
      | ACCOUNT_STATUS_YYYYMMDD.txt    | ./testFiles/ispt3/background/common/ | 0306900000 |
      | BRANCH_YYYYMMDD.txt            | ./testFiles/ispt3/background/common/ | 0306900000 |
      | COUNTRY_YYYYMMDD.txt           | ./testFiles/ispt3/background/common/ | 0306900000 |
      | CURRENCY_YYYYMMDD.txt          | ./testFiles/ispt3/background/common/ | 0306900000 |
      | CUSTOMER_CATEGORY_YYYYMMDD.txt | ./testFiles/ispt3/background/common/ | 0306900000 |
      | CUSTOMER_STATUS_YYYYMMDD.txt   | ./testFiles/ispt3/background/common/ | 0306900000 |
      | CUSTOMER_TYPE_YYYYMMDD.txt     | ./testFiles/ispt3/background/common/ | 0306900000 |
