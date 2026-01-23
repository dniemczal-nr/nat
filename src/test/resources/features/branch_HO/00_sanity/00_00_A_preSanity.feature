#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_00_sanity_00_A -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@ISPT3_branch_HO_00_sanity @ISPT3_branch_HO_00_sanity_00_A
Feature: 00 A WLM Import Internal lists

  Scenario Outline: Internal lists upload - necessary to build indexes
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    When I copy file "./testFiles/ispt3/sanity/watchlists_HO/<ListFile>" into remote directory "/opt/netreveal_batch/conf/wlm/listImport/<RemoteDirectory>"
    And I copy file "./testFiles/ispt3/sanity/watchlists_HO/definition.properties" into remote directory "/opt/netreveal_batch/conf/wlm/listImport/<RemoteDirectory>"
    And I copy file "./testFiles/ispt3/sanity/watchlists_HO/<ListFile>.flag" into remote directory "/opt/netreveal_batch/conf/wlm/listImport/<RemoteDirectory>"

    Examples:
      | ListFile                                              | RemoteDirectory                                           |
      | 847 Expressions list.txt                              | 847 Expressions list@default                              |
      | ArmementConstrolList.txt                              | Armament Control list@default                             |
      | Bad_Guys_Amsterdam.txt                                | Bad_Guys_Amsterdam@default                                |
      | Bad_Guys_Dublin.txt                                   | Bad_Guys_Dublin@default                                   |
      | Bad_Guys_Frankfurt.txt                                | Bad_Guys_Frankfurt@default                                |
      | Bad_Guys_London.txt                                   | Bad_Guys_London@default                                   |
      | Bad_Guys_Luxembourg.txt                               | Bad_Guys_Luxembourg@default                               |
      | Bad_Guys_Madrid.txt                                   | Bad_Guys_Madrid@default                                   |
      | Bad_Guys_Paris.txt                                    | Bad_Guys_Paris@default                                    |
      | Bad_Guys_Warsaw.txt                                   | Bad_Guys_Warsaw@default                                   |
      | Bad_Guys_all_Intesasanpaolo.txt                       | Bad_Guys_all_IntesaSanpaolo@default                       |
      | Bad_Guys_custom_IntesaSanPaolo.txt                    | Bad_Guys_custom_IntesaSanPaolo@default                    |
      | Cuba non USD Intesasanpaolo.txt                       | Cuba non USD Intesasanpaolo@default                       |
      | EEA Country.txt                                       | EEA Country@default                                       |
      | EU_Frozen.txt                                         | EU_Frozen@default                                         |
      | ISF_BL_Intesa_Sanpaolo_Paris.txt                      | ISF_BL_Intesa_Sanpaolo_Paris@default                      |
      | ISO EUEMBARGO Countries.txt                           | ISO EUEMBARGO COUNTRIES@default                           |
      | ISO USEMBARGO Countries.txt                           | ISO USEMBARGO COUNTRIES@default                           |
      | ISP NY MSD.txt                                        | ISP NY MSD@default                                        |
      | ISP WC sanctions keywords list-W1W2NY.txt             | ISP WC sanctions keywords list@default                    |
      | ISP org unit codes.txt                                | ISP org unit codes@default                                |
      | ISP Specific Words.txt                                | ISP Specific Words list@default                           |
      | Internal List CFT.txt                                 | Internal List CFT@default                                 |
      | Lettres de la CSSF.txt                                | Lettres de la CSSF@default                                |
      | List_of_subjetcs_with_note18.txt                      | List_of_subjects_with_Note_18@default                     |
      | Manchester_Terrorists.txt                             | Manchester_Terrorists@default                             |
      | Moodys Watchlist.txt                                  | Moodys Watchlist@default                                  |
      | NL_Terrorists.txt                                     | NL_Terrorists@default                                     |
      | Ordonnances-2017 Detections.txt                       | Ordonnances-2017@default                                  |
      | Ordonnances-2018 Detections.txt                       | Ordonnances-2018@default                                  |
      | Ordonnances-2019 Detections.txt                       | Ordonnances-2019@default                                  |
      | Ordonnances-2020 Detections.txt                       | Ordonnances-2020@default                                  |
      | Ordonnances-2021 Detections.txt                       | Ordonnances-2021@default                                  |
      | Ordonnances-2022 Detections.txt                       | Ordonnances-2022@default                                  |
      | Ordonnances-2023 Detections.txt                       | Ordonnances-2023@default                                  |
      | Ordonnances-2024 Detections.txt                       | Ordonnances-2024@default                                  |
      | Ordonnances-up to 2016 Detections.txt                 | Ordonnances-up-to-2016@default                            |
      | Parquet Personne morale.txt                           | Parquet Personne morale@default                           |
      | Parquet Personne physique.txt                         | Parquet Personne physique@default                         |
      | Parquet Russian List.txt                              | Parquet Russian List@default                              |
      | Sanction Management Rules Luxembourg Pays A and B.txt | Sanction Management Rules Luxembourg Pays A and B@default |
      | Stop Descriptor Crimea.txt                            | Stop Descriptor Crimea@default                            |
      | Stop Descriptor Donbass Republic.txt                  | Stop Descriptor Donbass Republic@default                  |
      | Stop descriptor USD IntesaSanpa.txt                   | Stop descriptor USD IntesaSanpaolo@default                |
      | Stop descriptor all IntesaSanpa.txt                   | Stop descriptor all IntesaSanpaolo@default                |
      | Town Cuba IntesaSanpaolo.txt                          | Town Cuba IntesaSanpaolo@default                          |
      | Town EU IntesaSanpaolo.txt                            | Town EU Intesasanpaolo@default                            |
      | Town Ofac Intesasanpaolo.txt                          | Town OFAC Intesasanpaolo@default                          |
      | White List.txt                                        | White List@default                                        |
      | White List Madrid.txt                                 | White List Madrid@default                                 |
      | dowjones.txt                                          | DowJones_NR@default                                       |
      | whitelist-bir.txt                                     | White_List_BIR@default                                    |
      # | NBU National Bank Ukraine.txt                         | NBU National Bank Ukraine@default                         |
      # | Stop descriptor Transnistria IntesaSanpolo.txt        | Stop descriptor Transnistria IntesaSanpaolo@default       |
#      | DowJones TF MT.txt                                    |   White List@default                                                       |
  #OLD
#      | orgunits.txt                              | ISP org unit codes@default             |
#      | keywords.txt                                          | ISP WC sanctions keywords list@default                    |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Amsterdam.txt                                | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_Amsterdam@default                                | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Amsterdam.txt.flag                                |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Dublin.txt                                   | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_Dublin@default                                   | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Dublin.txt.flag                                   |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Frankfurt.txt                                | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_Frankfurt@default                                | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Frankfurt.txt.flag                                |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_London.txt                                   | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_London@default                                   | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_London.txt.flag                                   |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Luxembourg.txt                               | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_Luxembourg@default                               | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Luxembourg.txt.flag                               |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Madrid.txt                                   | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_Madrid@default                                   | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Madrid.txt.flag                                   |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Paris.txt                                    | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_Paris@default                                    | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Paris.txt.flag                                    |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Warsaw.txt                                   | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_Warsaw@default                                   | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_Warsaw.txt.flag                                   |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/bg_all_isp.txt                                        | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_all_IntesaSanpaolo@default                       | ./testFiles/ispt3/sanity/watchlists_IMICIB/bg_all_isp.txt.flag                                        |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_custom_IntesaSanPaolo.txt                    | /opt/netreveal_batch/conf/wlm/listImport/Bad_Guys_custom_IntesaSanPaolo@default                    | ./testFiles/ispt3/sanity/watchlists_IMICIB/Bad_Guys_custom_IntesaSanPaolo.txt.flag                    |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/EU_Frozen.txt                                         | /opt/netreveal_batch/conf/wlm/listImport/EU_Frozen@default                                         | ./testFiles/ispt3/sanity/watchlists_IMICIB/EU_Frozen.txt.flag                                         |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISF_BL_Intesa_Sanpaolo_Paris.txt                      | /opt/netreveal_batch/conf/wlm/listImport/ISF_BL_Intesa_Sanpaolo_Paris@default                      | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISF_BL_Intesa_Sanpaolo_Paris.txt.flag                      |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISP NY MSD.txt                                        | /opt/netreveal_batch/conf/wlm/listImport/ISP NY MSD internal list@default                          | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISP NY MSD.txt.flag                                        |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISP WC sanctions keywords list-W1W2NY.txt             | /opt/netreveal_batch/conf/wlm/listImport/ISP WC sanctions keywords list@default                    | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISP WC sanctions keywords list-W1W2NY.txt.flag             |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISP org unit codes.txt                                | /opt/netreveal_batch/conf/wlm/listImport/ISP org unit codes@default                                | ./testFiles/ispt3/sanity/watchlists_IMICIB/ISP org unit codes.txt.flag                                |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Internal List CFT.txt                                 | /opt/netreveal_batch/conf/wlm/listImport/Internal List CFT@default                                 | ./testFiles/ispt3/sanity/watchlists_IMICIB/Internal List CFT.txt.flag                                 |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Lettres de la CSSF.txt                                | /opt/netreveal_batch/conf/wlm/listImport/Lettres de la CSSF@default                                | ./testFiles/ispt3/sanity/watchlists_IMICIB/Lettres de la CSSF.txt.flag                                |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/n18.txt                                               | /opt/netreveal_batch/conf/wlm/listImport/List_of_subjects_with_Note_18@default                     | ./testFiles/ispt3/sanity/watchlists_IMICIB/n18.txt.flag                                               |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Manchester_Terrorists.txt                             | /opt/netreveal_batch/conf/wlm/listImport/Manchester_Terrorists@default                             | ./testFiles/ispt3/sanity/watchlists_IMICIB/Manchester_Terrorists.txt.flag                             |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Moodys Watchlist.txt                                  | /opt/netreveal_batch/conf/wlm/listImport/Moodys Watchlist@default                                  | ./testFiles/ispt3/sanity/watchlists_IMICIB/Moodys Watchlist.txt.flag                                  |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/NL_Terrorists.txt                                     | /opt/netreveal_batch/conf/wlm/listImport/NL_Terrorists@default                                     | ./testFiles/ispt3/sanity/watchlists_IMICIB/NL_Terrorists.txt.flag                                     |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2017 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/Ordonnances-2017@default                                  | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2017 Detections.txt.flag                       |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2018 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/Ordonnances-2018@default                                  | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2018 Detections.txt.flag                       |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2019 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/Ordonnances-2019@default                                  | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2019 Detections.txt.flag                       |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2020 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/Ordonnances-2020@default                                  | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2020 Detections.txt.flag                       |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2021 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/Ordonnances-2021@default                                  | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2021 Detections.txt.flag                       |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2022 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/Ordonnances-2022@default                                  | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2022 Detections.txt.flag                       |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2023 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/Ordonnances-2023@default                                  | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2023 Detections.txt.flag                       |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2024 Detections.txt                       | /opt/netreveal_batch/conf/wlm/listImport/Ordonnances-2024@default                                  | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-2024 Detections.txt.flag                       |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-up to 2016 Detections.txt                 | /opt/netreveal_batch/conf/wlm/listImport/Ordonnances-up-to-2016@default                            | ./testFiles/ispt3/sanity/watchlists_IMICIB/Ordonnances-up to 2016 Detections.txt.flag                 |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Parquet Personne morale.txt                           | /opt/netreveal_batch/conf/wlm/listImport/Parquet Personne morale@default                           | ./testFiles/ispt3/sanity/watchlists_IMICIB/Parquet Personne morale.txt.flag                           |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Parquet Personne physique.txt                         | /opt/netreveal_batch/conf/wlm/listImport/Parquet Personne physique@default                         | ./testFiles/ispt3/sanity/watchlists_IMICIB/Parquet Personne physique.txt.flag                         |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Parquet Russian List.txt                              | /opt/netreveal_batch/conf/wlm/listImport/Parquet Russian List@default                              | ./testFiles/ispt3/sanity/watchlists_IMICIB/Parquet Russian List.txt.flag                              |
#      | ./testFiles/ispt3/sanity/watchlists_IMICIB/Sanction Management Rules Luxembourg Pays A and B.txt | /opt/netreveal_batch/conf/wlm/listImport/Sanction Management Rules Luxembourg Pays A and B@default | ./testFiles/ispt3/sanity/watchlists_IMICIB/Sanction Management Rules Luxembourg Pays A and B.txt.flag |

  @ignore
  Scenario Outline: I wait for the import state to change and assert there were no errors
    When I wait to have "<ListName>" imported within last two hours for "600" seconds at maximum

    Examples:
      | ListName                       |
      | ISP org unit codes             |
      | ISP WC sanctions keywords list |

  @prep_worldchek_HO
  Scenario: I insert the worldcheck list with the values for TF tests
    Given I set connection with BATCH server
    And I check the number of full screening signals today and store it
    When I set SFTP Channel connection with BATCH server
#    And I copy file "./testFiles/ispt3/sanity/watchlists_IMICIB/newWC" into remote directory "/opt/netreveal_batch/conf/wlm/worldcheck"
    And I copy file "./testFiles/ispt3/sanity/watchlists_IMICIB/WorldCheckTF_MX.txt" into remote directory "/opt/netreveal_batch/conf/wlm/worldcheck"
    And I copy file "./testFiles/ispt3/sanity/watchlists_IMICIB/flag.txt" into remote directory "/opt/netreveal_batch/conf/wlm/worldcheck"
    Then I wait to have increased number of deleted full screening signals than stored for "1800" seconds
