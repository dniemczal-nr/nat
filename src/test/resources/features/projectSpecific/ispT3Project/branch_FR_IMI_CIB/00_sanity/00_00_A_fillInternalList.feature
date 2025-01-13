#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_00_A -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ISPT3_branch_FR_IMI_CIB_00_sanity
@ISPT3_branch_FR_IMI_CIB_00_sanity_00_A


Feature: 00 A WLM Import Internal lists

  Scenario Outline: Internal lists upload - necessary to build indexes
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I copy file "<ListFile>" into remote directory "<RemoteDirectory>"
    And I copy file "./testFiles/ispt3/sanity/watchlists_HO/definition.properties" into remote directory "<RemoteDirectory>"
    And I copy file "<FlagFile>" into remote directory "<RemoteDirectory>"

    Examples:
      | ListFile                                                                                         | RemoteDirectory                           | FlagFile                                                                                              |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Amsterdam.txt                                | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Amsterdam.txt.flag                                |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Dublin.txt                                   | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Dublin.txt.flag                                   |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Frankfurt.txt                                | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Frankfurt.txt.flag                                |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_London.txt                                   | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_London.txt.flag                                   |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Luxembourg.txt                               | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Luxembourg.txt.flag                               |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Madrid.txt                                   | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Madrid.txt.flag                                   |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Paris.txt                                    | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Paris.txt.flag                                    |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Warsaw.txt                                   | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Warsaw.txt.flag                                   |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_all_IntesaSanpaolo.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_all_IntesaSanpaolo.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_custom_IntesaSanPaolo.txt                    | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_custom_IntesaSanPaolo.txt.flag                    |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/EU_Frozen.txt                                         | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/EU_Frozen.txt.flag                                         |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISF_BL_Intesa_Sanpaolo_Paris.txt                      | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISF_BL_Intesa_Sanpaolo_Paris.txt.flag                      |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISP NY MSD.txt                                        | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISP NY MSD.txt.flag                                        |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISP WC sanctions keywords list-W1W2NY.txt             | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISP WC sanctions keywords list-W1W2NY.txt.flag             |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISP org unit codes.txt                                | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISP org unit codes.txt.flag                                |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Internal List CFT.txt                                 | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Internal List CFT.txt.flag                                 |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Lettres de la CSSF.txt                                | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Lettres de la CSSF.txt.flag                                |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/List_of_subjects_with_Note_18.txt                     | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/List_of_subjects_with_Note_18.txt.flag                     |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Manchester_Terrorists.txt                             | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Manchester_Terrorists.txt.flag                             |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Moodys Watchlist.txt                                  | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Moodys Watchlist.txt.flag                                  |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/NL_Terrorists.txt                                     | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/NL_Terrorists.txt.flag                                     |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2017 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2017 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2018 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2018 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2019 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2019 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2020 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2020 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2021 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2021 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2022 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2022 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2023 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2023 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2024 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2024 Detections.txt.flag                       |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-up to 2016 Detections.txt                 | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-up to 2016 Detections.txt.flag                 |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Parquet Personne morale.txt                           | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Parquet Personne morale.txt.flag                           |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Parquet Russian List.txt                              | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Parquet Russian List.txt.flag                              |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Sanction Management Rules Luxembourg Pays A and B.txt | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/Sanction Management Rules Luxembourg Pays A and B.txt.flag |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/definition.properties                                 | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/definition.properties.flag                                 |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/keywords.txt                                          | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/keywords.txt.flag                                          |
      | ./testFiles/ispt3/sanity/watchlists_IMICIB/orgunits.txt                                          | /opt/netreveal_batch/conf/wlm/listImport/ | ./testFiles/ispt3/sanity/watchlists_IMICIB/orgunits.txt.flag                                          |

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
