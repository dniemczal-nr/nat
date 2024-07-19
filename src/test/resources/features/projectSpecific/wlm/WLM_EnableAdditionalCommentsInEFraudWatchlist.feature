@all
@wlm
@P2
@WLM_EnableCommentsInEFraudWatchlist

Feature: [DNBPLATMIG-5397][POC] Enable additional comments (fields) in eFraud Watchlist

  #This feature file contains 3 tickets:
  # - DNBPLATMIG-5397 - validation of eFraud files in general
  # - DNBPLATMIG-6126 - this ticket assumes that indexes should rebuild automatically without pressing the button
  # responsible for that
  # - DNBPLATMIG-6148 - filtering
  # There is an exception from general approach (one feature file = one ticket) to avoid loading eFraud files multiple
  # times

  @DNBPLATMIG-5397
  Scenario: Checking if eFraudWatchlistAML is added and add it if not
    When I run DB update from file: "DNBPLATMIG-5397.sql"

  @DNBPLATMIG-5397
  Scenario Outline: Checking if eFraudWatchlistAML is added and performing adding, editing and deleting entry on the list - GUI
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
    And I enter value: "<listName>" to filter field: "List Name"
    Then I see link with field: "" and text: "<listName>"
    When I click on link with text: "<listName>"
    Then I see value: "<type>" in field: "pairRight fieldspan_sys_wlm_field_StdList_ListType"
    When I click button with label: "Edit List Data"
    # Adding new entry
    And I click button with label: "Add New Entry"
    And I enter value: "<id>" to text field: "NEW_ID"
    And I enter value: "<iban>" to text field: "BIC_IBAN"
    And I enter value: "<accountNum>" to text field: "ACCOUNT_NUMBER"
    And I enter value: "<comment>" to text field: "COMMENTS"
    And I click button with label: "Save"
    And I enter value: "<id>" to filter field: "EFRAUD_ID"
    Then I see value: "<iban>" in field: "BIC_IBAN" in the table
    And I see value: "<accountNum>" in field: "ACCOUNT_NUMBER" in the table
    And I see value: "<comment>" in field: "COMMENTS" in the table
    And I see value: "Active" in field: "STATUS" in the table
    And I see value: "I" in field: "FLAG" in the table
    # Edit
    When I click element by id: "imgWLM_section_ListData_StdList_eFraudAML__WLM_section_ListData_StdList_eFraudAML_Edit__WLM_section_ListData_StdList_eFraudAMLrow0"
    And I clear text field: "COMMENTS"
    And I enter value: "<commentEdit>" to text field: "COMMENTS"
    And I select value: "U - Updated Record" from dropdown list with name: "FLAG"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I see value: "Active" in field: "STATUS" in the table
    And I see value: "U" in field: "FLAG" in the table
    # Delete
    When I click element by id: "imgWLM_section_ListData_StdList_eFraudAML__WLM_section_ListData_StdList_eFraudAML_Delete__WLM_section_ListData_StdList_eFraudAMLrow0"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I see value: "Inactive" in field: "STATUS" in the table
    And I see value: "D" in field: "FLAG" in the table

    Examples:
      | listName           | type       | id   | iban    | accountNum | comment             | commentEdit              |
      | eFraudWatchlistAML | Table List | 5397 | NOXXXXX | 123456789  | DNBPLATMIG-5397 GUI | DNBPLATMIG-5397 GUI EDIT |

  @DNBPLATMIG-5397
  Scenario Outline: Checking if it's not possible to edit list data for generic list - GUI
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
    And I enter value: "<listName>" to filter field: "List Name"
    Then I see link with field: "" and text: "<listName>"
    When I click on link with text: "<listName>"
    Then I see value: "<type>" in field: "pairRight fieldspan_sys_wlm_field_StdList_ListType"
    But I do not see button with label: "Edit List Data"

    Examples:
      | listName      | type         |
      | PSS Watchlist | Generic List |

  @DNBPLATMIG-5397
  Scenario Outline: Loading eFraud files and validation through db - <type>
    When I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    And I put file "DNB_EFRAUD_WATCHLIST_AML_20230101115958_<typeForFileName>.txt" into "/opt/netreveal/dnb_qa_batch_1/InBox/CAT" remote server folder
    And I disconnect SFTP Channel from BATCH server
    And I send ssh command: "sh ./LOAD-EFRAUDWATCHLIST.sh 20230101115958 EFRAUD_<type>"
    Then I assert that watchlist file was loaded correctly using following parameters
      | FILENAME                                                      | DB COLUMN NAME | DB TABLE NAME            | DB CONDITION  | DELIMITER | COLUMN NAMES | FILE COLUMN NAME |
      | DNB_EFRAUD_WATCHLIST_AML_20230101115958_<typeForFileName>.txt | EFRAUD_ID      | DNB_EFRAUD_WATCHLIST_AML | <dbCondition> | \t        | {}           | ID               |
      | DNB_EFRAUD_WATCHLIST_AML_20230101115958_<typeForFileName>.txt | BIC_IBAN       | DNB_EFRAUD_WATCHLIST_AML | <dbCondition> | \t        | {}           | BIC/IBAN         |
      | DNB_EFRAUD_WATCHLIST_AML_20230101115958_<typeForFileName>.txt | ACCOUNT_NUMBER | DNB_EFRAUD_WATCHLIST_AML | <dbCondition> | \t        | {}           | ACCOUNT_NUMBER   |
      | DNB_EFRAUD_WATCHLIST_AML_20230101115958_<typeForFileName>.txt | COMMENTS       | DNB_EFRAUD_WATCHLIST_AML | <dbCondition> | \t        | {}           | COMMENTS         |
      | DNB_EFRAUD_WATCHLIST_AML_20230101115958_<typeForFileName>.txt | FLAG           | DNB_EFRAUD_WATCHLIST_AML | <dbCondition> | \t        | {}           | FLAG             |
      | DNB_EFRAUD_WATCHLIST_AML_20230101115958_<typeForFileName>.txt | STATUS         | DNB_EFRAUD_WATCHLIST_AML | <dbCondition> | \t        | {}           | STATUS           |
    When I disconnect EXEC Channel from BATCH server
    And I disconnect from BATCH server

    Examples:
      | typeForFileName | type  | dbCondition                                                                 |
      | full            | FULL  | STATUS='Active'                                                             |
      | delta           | DELTA | NR_ID=(SELECT MAX(NR_ID) FROM DNB_EFRAUD_WATCHLIST_AML) AND STATUS='Active' |

  @DNBPLATMIG-6126
  Scenario Outline: Checking rebuilding indexes - GUI
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select value: "TO_CHAR(CURRENT_DATE,'DD/MM/YYYY')" from "DUAL" where "1=1"
    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
    And I enter value: "<listName>" to filter field: "List Name"
    And I click on link with text: "<listName>"
    Then I see value: "[TO_CHAR(CURRENT_DATE,'DD/MM/YYYY')]" in field: "cell_sys_wlm_field_LastBuildTime" in the table

    Examples:
      | listName           |
      | eFraudWatchlistAML |

  @DNBPLATMIG-6148
  Scenario Outline: Filtering - GUI
    When I open environment
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Watchlist Manager->Lists->Standard Lists" to call screen
    And I enter value: "<listName>" to filter field: "List Name"
    And I click on link with text: "<listName>"
    And I select value: "<dropdownFieldName>" from dropdown list with name: "COLUMN_NAME"
    And I enter value: "<dropdownValue>" to text field: "COLUMN_VALUE"
    And I click button with label: "OK"
    Then I see "1" rows in table with ID: "sys_wlm_section_ListData_StdList_listTable"
    And I see value: "<dropdownValue>" in field: "cell_" in the table

    Examples:
      | listName           | dropdownFieldName | dropdownValue |
      | eFraudWatchlistAML | ACCOUNT_NUMBER    | 123456789     |