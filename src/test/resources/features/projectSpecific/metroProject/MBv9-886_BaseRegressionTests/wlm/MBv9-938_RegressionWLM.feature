#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_WLM" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_WLM
  # Grouping tickets
@MBv9-886
@MBv9-1144
@MBv9-1366
  # Regression WLM tickets
@MBv9-938
@MBv9-1147
@MBv9-1370
  # Zephyr
@MBV9-1364

Feature: Regression testing WLM

  Background:
    Given I open NetReveal Environment

  @Metro_Background
    @MetroWLM_AddingValuesToStandardLists
    #@MetroBaseRegression_WLM_Action
  Scenario Outline: Adding values to standard lists if the list is empty
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists-><listItem>"
    And I filter results by "List Name" column with "<listName>" value
    And I click on filtered list link on List Page
    And I enter following values to list table on List Page: "<fields:values>"
    # TODO: Add assertion that values are added to the list

    Examples:
      | user  | listItem       | listName                     | fields:values                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
      | admin | Standard Lists | SWIFTInternalList            | ENTITY_NAME:Test Auto,ENTITY_DOBDOE:12/12/1998,ENTITY_PASSPORT_NUMBER:ABC123,LIST_NAME:Test,COMMENT:Test                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
      | admin | Standard Lists | Blocked Payment List         | ID:1,DATA_SOURCE_NAME:SourceA,MESSAGE_ID:MSG12345,AMOUNT:1000,CURRENCY:USD,TRAN_REF:TR123456,RELATED_TRAN_REF:RT123456,ORDERING_ACCOUNT:ACC123456789,ORDERING_BIC:BICUS33XXX,ORDERING_CNTRY:US,ORDERING_NAME:John Doe,ORDERING_NA:NA1,BENEFICIARY_ACCOUNT:ACC987654321,BENEFICIARY_BIC:BICGB22XXX,BENEFICIARY_CNTRY:GB,BENEFICIARY_NA:NA1,BENEFICIARY_NAME:Jane Smith,BLOCK_ACTION_COMMENT:Comment 1,TRANSACTION_ID:TX12345,ORDERING_PID:PID123456,ORDERING_NA_L1:Jeremiah Doe 789 Oak Drive Dallas,BENEFICIARY_NA_L1:Jezebel Doe 5 High Street Edinburgh,ORDERING_NA_L2:L2 info,BENEFICIARY_NA_L2:L2 info |
      | admin | Standard Lists | Vessel Associated Words List | ENTRY_ID:0001,VESSEL_ASSOCIATED_WORD:Test                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | admin | Standard Lists | SubjectInternalList          | ENTITY_NAME:Test Auto,ENTITY_DOBDOE:12/12/1998,ENTITY_PASSPORT_NUMBER:ABC123,LIST_NAME:Test,COMMENT:Test                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
      | admin | Standard Lists | DisqualifiedPersonsList      | INTERNALAUTOID:TA0001,PID:0001,UID:0001,FIRST_NAME:TA,LAST_NAME:DisqPers,DATE_OF_BIRTH:03/10/1995,POSTCODES:24680,FULL_NAME:TA DisqPers,ADDRESS:UKRAINE                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
    # Add manually: SWIFT Country List - ENTITY_ID:0001,COUNTRY_NAME:Afghanistan,COUNTRY_ISO_CODE:AF,COUNTRY_CITY_NAMES:Kabul,Remarks:Test

  @Metro_Background
    @MetroWLM_RebuildingIndexes
    #@MetroBaseRegression_WLM_Action
  Scenario Outline: Rebuild indexes
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists-><listItem>"
    And I filter results by "List Name" column with "<listName>" value
    And I click on filtered list link on List Page
    And I click on Rebuild Indexes button on List Page
    And I confirm rebuilding indexes on List Page

    Examples:
      | user  | listItem       | listName                      |
      | admin | Standard Lists | SWIFTInternalList             |
      | admin | Standard Lists | SubjectInternalList           |
      | admin | Standard Lists | SWIFT Country List            |
      | admin | Standard Lists | Blocked Payment List          |
      | admin | Standard Lists | Vessel Associated Words List  |
      | admin | Worldcheck     | WORLDCHECK                    |
      | admin | Worldcheck     | WC APPLICABLE SOCA GROUP      |
      | admin | Worldcheck     | WC APPLICABLE SANCTIONS GROUP |

  #@MetroBaseRegression_WLM_Action
    #@MetroBaseRegression_WLM_CheckValidation
  Scenario Outline: Confirmation that WLM configuration is loaded correctly - checks
    Then I assert that data source check "<checkName>" is active

    Examples:
      | checkName                                                 |
      | Receiver or Sender BIC                                    |
      | Intermediary BIC                                          |
      | 50_IL_na                                                  |
      | 51_SWIFT_Country_iso                                      |
      | 51_SWIFT_Country                                          |
      | 52_SWIFT_Country_iso                                      |
      | 70_WC_text                                                |
      | 59_WC_na_Vessel                                           |
      | ASOP_benname_am_59_na_32_amount                           |
      | ASOP_remname_benname_50_na_59_na                          |
      | ASOP_benacc_remname_59_bic_50_na                          |
      | Delta Subject Name and Country against WC SIE             |
      | Delta Subject Name and Country against WC SOE             |
  #MBV9-396
      | Delta Subject Name and DOB against SubjectInternalList    |
      | Delta Subject Name and DOBS against WC Appl Sanctions     |
      | Delta Subject Name and DOBS and CTRY against WC Appl SOCA |
      | Delta Subject Name and DOBS and CTRY against WC PEPs      |
      | Full Subject Name and DOBS against WC Appl Sanctions      |
      | Full Subject Name and DOBS and CTRY against WC Appl SOCA  |
      | Full Subject Name and DOBS and CTRY against WC PEPs       |

#  @MetroBaseRegression_WLM_Action
#    @MetroBaseRegression_WLM_CheckValidation
#  Scenario Outline: Confirmation that WLM configuration is loaded correctly - checks
#    Then I assert that data source check "<checkName>" is inactive
#
#    Examples:
#      | checkName                                                 |
#      | Delta Subject Name and Country against WC SIE             |
#      | Delta Subject Name and Country against WC SOE             |
#      | Delta Subject Name and DOB against SubjectInternalList    |
#      | Delta Subject Name and DOBS against WC Appl Sanctions     |
#      | Delta Subject Name and DOBS and CTRY against WC Appl SOCA |
#      | Delta Subject Name and DOBS and CTRY against WC PEPs      |
#      | Full Subject Name and DOBS against WC Appl Sanctions      |
#      | Full Subject Name and DOBS and CTRY against WC Appl SOCA  |
#      | Full Subject Name and DOBS and CTRY against WC PEPs       |

  @MetroBaseRegression_WLM_Action
  Scenario Outline: Batchwatch
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Processing->Batch Processing"
    And I select value: "<dataSource>" from dropdown list with name: "DATA_SOURCE_NAME"
    And I select value: "<dataSourceTransformer>" from dropdown list with name: "TRANSFORMER"
    And I select value: "<fieldSepChar>" from dropdown list with name: "FIELD_SEPARATOR"
    And I attach batchwatch file with name "MBv9-938/<batchFileName>" on Batch Processing First Page
    And I click button with label: "Next"
    Then I assert that batchwatch data is loaded correctly using datatable on Batch Processing Second Page
      | field                                               | value                   |
      | Processing Group                                    | DEFAULT                 |
      | Data sources                                        | <dataSource>            |
      | Data Source Transformer                             | <dataSourceTransformer> |
      | Encoding                                            | UTF-8                   |
      | Field separator character                           | <fieldSepChar>          |
      | Ignore instances of separator character enclosed by | Double Quotes           |
      | Multi Field separator                               | #                       |
      | Entire File Path                                    | <batchFileName>         |
      | Enrichment Required (Y/N)                           | N                       |
      | Server Name                                         | Standalone              |
    When I click button with label: "Process!"
    And I logout

    Examples:
      | user  | dataSource | batchFileName         | dataSourceTransformer                | fieldSepChar |
      # Delta Subject Name and Country against WC SOE
      | admin | Subject    | SubjectBWMBv9-938.txt | Generic Separated Values Transformer | Pipe         |
      # 52_SWIFT_Country_iso
      # The same file as for DEV2
      | admin | SWIFT      | SWIFTBWMBv9-938.txt   | Generic Separated Values Transformer | Pipe         |

  @MetroBaseRegression_WLM_Action
  Scenario Outline: Batch Rescore
    # Prerequirements
    When I rename all files in "<directory>" local batch directory by removing incremented endofday
    And I remove envelope file from "<directory>" local batch directory
    And I remove envelope flag file from "<directory>" local batch directory
    And I check if there are no undeleted calendar signals to proceed batch processing
    And I am changing ids in batch files for incrementing one in directory "<directory>"
    # Test
    And I check & store CURRENTDAY date in NetReveal DB
    And I set connection with 1 BATCH server
    And I set SFTP Channel connection with connected REMOTE server
    And I increment the latest endofday from Acquisition Progress page by one
    And I change timestamp in "CUSTOMERS" file in "<directory>" local batch directory for endofday plus one
    And I rename all files in "<directory>" local batch directory by adding incremented endofday
    And I pack all files in "<directory>" local batch directory into Envelope Zip File
    And I put test file from directory "<directory>" into a waiting folder
    Then I assert that envelope_.zip.log file is created on waiting folder
    When I create flag test file in directory "<directory>"
    And I put flag test file from directory "<directory>" into a waiting folder
    Then I assert that envelope_.zip.flag.log file is created on waiting folder

    Examples:
      | directory |
      | MBv9-938  |

  @MetroBaseRegression_WLM_Action
  Scenario Outline: Generating alerts using Ad hoc lookup
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    And I change Processing Group to "Default" on Ad Hoc Lookup Page
    And I change Data Source to "<data source>" on Ad Hoc Lookup Page
    And I enter following values to datasource fields on Ad Hoc Lookup Page: "<fields:values>"
    And I process values "with" storing alerts on Ad Hoc Lookup Page
    Then I assert that at least one alert was created on Ad Hoc Lookup Page
    When I click first Alert Icon in result table on Ad Hoc Lookup Page
    Then I assert that I see the Alert link on List Of Alerts on Ad Hoc Lookup Page

    Examples:
      | data source | fields:values                                                                               |
      # ASOP_remname_benname_50_na_59_na
      #| SWIFT       | 50_na_l1:Jeremiah Doe 789 Oak Drive Dallas,59_na:something,59_na_l1:Jezebel Doe 5 High Street Edinburgh,50_na:test,mti:103 |
      # 50_Il_na
      | SWIFT       | 50_na:Test Auto                                                                             |
      #  51_SWIFT_Country_iso
      | SWIFT       | 51_iso2:AF                                                                                  |
      # ASOP_benname_am_59_na_32_amount
      #| SWIFT       | 32_amount:1000,59_na_l1:Jezebel Doe 5 High Street Edinburgh,mti:103,59_na:something         |
      # Delta Subject Name and Country against WC SIE
      | Subject     | delta_record_flag:Y,subject_country:RUSSIAN FEDERATION,subject_name:OOO ITERANET            |
      # Delta Subject Name and DOBS and CTRY against WC Appl SOCA
      # Data for DEV2
      | Subject     | delta_record_flag:Y,subject_country:CHINA,subject_name:Jicheng ZHANG,subject_dob:12/11/1973 |

#  @MetroBaseRegression_WLM_Action
#  Scenario Outline: Generating alerts using Ad hoc lookup
#    When I log into NetReveal as "admin"
#    And I am on Main Menu
#    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
#    And I change Processing Group to "Default" on Ad Hoc Lookup Page
#    And I change Data Source to "<data source>" on Ad Hoc Lookup Page
#    And I enter following values to datasource fields on Ad Hoc Lookup Page: "<fields:values>"
#    And I process values "with" storing alerts on Ad Hoc Lookup Page
#    Then I assert that no alerts were created on Ad Hoc Lookup Page
#    When I click first Alert Icon in result table on Ad Hoc Lookup Page
#    Then I assert that I do not see the Alert link on List Of Alerts on Ad Hoc Lookup Page
#
#    Examples:
#      | data source | fields:values                                                                               |
#      # Delta Subject Name and Country against WC SIE
#      | Subject     | delta_record_flag:Y,subject_country:RUSSIAN FEDERATION,subject_name:OOO ITERANET            |
#      # Delta Subject Name and DOBS and CTRY against WC Appl SOCA
#      # Data for DEV2
#      | Subject     | delta_record_flag:Y,subject_country:CHINA,subject_name:Jicheng ZHANG,subject_dob:12/11/1973 |

    # TO DO

  @MetroBaseRegression_WLM_Action
  Scenario Outline: Sending SWIFT messages
    When I send xml RT messages via REST API from file "<fileName>" and store Response Info
    Then I assert that there is a hit or not hit "<response>" in response after sending WLM message

    Examples:
      | fileName        | response |
      # Works correctly
      # 50_SWIFT_Country, 51_SWIFT_Country, 52_SWIFT_Country, 53_SWIFT_Country, 54_SWIFT_Country, 55_SWIFT_Country,
      # 56_SWIFT_Country, 57_SWIFT_Country, 59_SWIFT_Country, 70_SWIFT_Country, 72_SWIFT_Country
      # QA HIT DEV HIT DEV2 NOHIT
     | SWIFT_COUNTRY.txt      | HIT      |
#      # QA NOHIT DEV NOHIT DEV2 NOHIT
#      | ASOP_1.txt             | HIT      |
#      # QA NOHIT DEV NOHIT DEV2 NOHIT
#      | ASOP_2.txt             | HIT      |
#      # QA NOHIT DEV NOHIT DEV2 NOHIT
#      | ASOP_3.txt             | HIT      |
#      # QA NOHIT DEV NOHIT DEV2 NOHIT
#      | ASOP_4.txt             | HIT      |
#      # QA HIT DEV HIT DEV2 NOHIT
      | SWIFT_77CountryIso.txt | HIT      |
#      # QA NOHIT DEV NOHIT DEV2 NOHIT
#      | SWIFT_BIC1.txt         | HIT      |
#      # QA HIT DEV NOHIT DEV2 HIT
#      | SWIFT_BIC2.txt         | HIT      |
#      # QA NOHIT DEV HIT DEV2 NOHIT
      | SWIFT_COUNTRY_ISO.txt  | HIT      |
#      # QA HIT DEV NOHIT DEV2 NOHIT
#      | SWIFT_na.txt           | HIT      |
#      # QA NOHIT DEV NOHIT DEV2 NOHIT
#      | SWIFT_Vessel_na.txt    | HIT      |
      # QA NOHIT DEV NOHIT DEV2 NOHIT
     # | WLM_MBv9-2157.txt      | HIT      |
#      | GenAI_2.txt            | HIT      |
#      | GenAI_3.txt            | HIT      |
#      | GenAI_4.txt            | HIT      |
#      | GenAI_5.txt            | HIT      |
#      | GenAI_2_1.txt          | HIT      |
#      | GenAI_3_1.txt          | HIT      |
#      | GenAI_4_1.txt          | HIT      |
#      | GenAI_5_1.txt          | HIT      |
   #   | mesFromAlan.txt | HIT      |

  # MBv9-2005 - defect, come back to ASOP checks, when it's solved
#      | ASOP_1.txt            | HIT |
#      | ASOP_2.txt            | HIT |
#      | ASOP_3.txt            | HIT |
#      | ASOP_4.txt            | HIT |

      # To check
      # Test: MBV9-1897, MBV9-628, but should hit for different check
#      #| SWIFT_COUNTRY_ISO.txt | HIT |
#      | SWIFT_BIC1.txt        | HIT |
#      | SWIFT_na.txt          | HIT |
#     | SWIFT_Vessel_na.txt   | HIT |

  @MetroBaseRegression_WLM_PreValidation_Batch
  Scenario: Check if batch data were load properly (check flags on Aquisition/Feedback directory)
    When I check & store CURRENTDAY date in NetReveal DB
    And I set connection with 1 BATCH server
    And I set SFTP Channel connection with connected REMOTE server
    Then I assert that file with name "envelope_success" and format "zip.flag" is present on Feedback Batch Directory
    When I check if there are no undeleted calendar signals to proceed batch processing
    Then I assert that file with name "acq_success" and format "flag" is present on Feedback Batch Directory
    And I assert that file with name "wlm_success" and format "flag" is present on Feedback Batch Directory
    And I assert that file with name "cdd_success" and format "flag" is present on Feedback Batch Directory
    And I assert that file with name "aml_success" and format "flag" is present on Feedback Batch Directory
    But I assert that file with name "acq_bad" and format "zip" is not present on Feedback Batch Directory

  @MetroBaseRegression_WLM_PreValidation_Batch
  Scenario: Check if proper signals were started in Calendar signal table
    When I check & store CURRENTDAY date in NetReveal DB
    And I assert that calendar_signal with name "WLM Full" has started for the currentday
    And I assert that calendar_signal with name "AMLDET_SmbdProcessing" has started for the currentday
    But I assert that calendar_signal with name "SUSPICIOUS_ACTIVITY_AGS_READY" has not started for the currentday
    And I assert that calendar_signal with name "AMLIET_SmbdProcessing" has not started for the currentday
    And I assert that calendar_signal with name "AMLIET_AGS" has not started for the currentday

  @MetroBaseRegression_WLM_Validation
  Scenario Outline: Unlocking customer when needed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Administration->Operations->Lock Manager"
    And I search for locked customerId from row <row> from CUSTOMERS file in the batch directory "MBV9-938" and unlock it if it is needed on Lock Manager Page
    And I logout

    Examples:
      | user  | row |
       # Delta Subject Name and DOBS and CTRY against WC Special Interest
      | admin | 1   |
      # Delta Subject Name and DOBS against WC Appl Sanctions
      | admin | 2   |
      | admin | 3   |
      # Delta Subject Name and DOBS and CTRY against WC PEPs
      | admin | 4   |
      # Delta Subject Name and DOB against InternalList
      | admin | 5   |

  @MetroBaseRegression_WLM_Validation
  Scenario Outline: Checking batch alerts generation
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for customer from CUSTOMERS file in the directory "MBV9-938" in row <row> on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "Open WLM Alerts" tab in Alerts tab on Customer Details Page
    And I wait here for: "5" seconds
    Then I assert that in Open WLM Alerts Tab has at least one record on Customer Page
    #Then I assert that in Open WLM Alerts Tab there are not records on Customer Page
    And I logout

    Examples:
      | user  | row |
      # Delta Subject Name and DOBS and CTRY against WC Special Interest
      | admin | 1   |
      # Delta Subject Name and DOBS against WC Appl Sanctions
      | admin | 2   |
      | admin | 3   |
      # Delta Subject Name and DOBS and CTRY against WC PEPs
      | admin | 4   |
      # Delta Subject Name and DOB against InternalList
      | admin | 5   |


  @MetroBaseRegression_WLM_Validation
  Scenario Outline: Batchwatch - validation
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Screening Batches"
    And I select value: "<dataSource>" from tokenized list with name: "WLM_batch_DataSource_EimInt_tokenised_dropdown_WLM_ActiveWLMBatchesFilter_EimInt"
    And I am sending today's date in Start From Date field on All Screening Batches Page
    And I click button with label: "Submit"
    And I filter results by "Batch name" column with "WLM_<batchFileName>" value
    And I click first available batch on All Screening Batches Page
    Then I assert that there is at least one record for datasource "<dataSource>" in All Batches Alerts tab on All Screening Batches Page

    Examples:
      | user  | dataSource | batchFileName       |
      # Delta Subject Name and Country against WC SOE
      | admin | Subject    | SubjectBWMBv9-938.txt |
      # 52_SWIFT_Country_iso
      # The same file as for DEV2
      | admin | SWIFT      | SWIFTBWMBv9-938.txt |

#  @MetroBaseRegression_WLM_Validation
#  Scenario Outline: Batchwatch - validation
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Screening Batches"
#    And I select value: "<dataSource>" from tokenized list with name: "WLM_batch_DataSource_EimInt_tokenised_dropdown_WLM_ActiveWLMBatchesFilter_EimInt"
#    And I am sending today's date in Start From Date field on All Screening Batches Page
#    And I click button with label: "Submit"
#    And I filter results by "Batch name" column with "WLM_<batchFileName>" value
#    And I click first available batch on All Screening Batches Page
#    Then I assert that there are no records for datasource "<dataSource>" in All Batches Alerts tab on All Screening Batches Page
#
#    Examples:
#      | user  | dataSource | batchFileName         |
#      # Delta Subject Name and Country against WC SOE
#      | admin | Subject    | SubjectBWMBv9-938.txt |
#      # 52_SWIFT_Country_iso
#      # The same file as for DEV2
#      #| admin | SWIFT      | SWIFTBWMBv9-938.txt   |

