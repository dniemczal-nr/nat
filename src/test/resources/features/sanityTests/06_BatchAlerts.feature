#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity

Feature: Check if Batch alerts were generated as expected

  Background:
    Given I open NetReveal Environment

  @NetRevealAlertFromBatch_CustomerFileCheck
  Scenario Outline: A test to check if Batch alerts have the same parameters in both the source file and the DB
    When I get from DB and store list of alerts that have been generated on "2023-03-16" from CUSTOMERS file "01_CUSTOMERS_$CountryCode$_YYYYMMDD.txt"
    Then I assert that selected data for generated Batch alert in the DB is the same as that in the XML CUSTOMER file "01_CUSTOMERS_$CountryCode$_YYYYMMDD.txt"

    Examples:
      | user  |
      | admin |

  @NetRevealAlertFromBatch_DbCheck
  Scenario Outline: A test to check if Batch alerts have expected parameters in DB
    When I get from DB and store list of alerts that have been generated on "2023-03-16" from CUSTOMERS file "01_CUSTOMERS_$CountryCode$_YYYYMMDD.txt"
    Then I assert that data for generated Batch alert in DB is consistent with values below:
      | field          | value            |
      | Match Score    | <match_score>    |
      | Subject Name   | <subject_name>   |
      | Subject Id     | <subject_id>     |
      | List Name      | <list_name>      |
      | Check Name     | <check_name>     |
      | All Match Data | <all_match_data> |
      | Source System  | <source_system>  |

    Examples:
      | match_score | source_system | subject_name  | subject_id                      | list_name  | check_name                                                 | all_match_data                                                                                                                                                                                                        |
      | 1           | WLM BATCH     | Titus Amiotte | UT151_C_ADVMS_NAMDOBRES_6933994 | WORLDCHECK | Delta Individual Customer against Global Adverse Media SIC | subject_country_of_residence = <cm>USA</cm> Exact Match Evaluate Last USA<BR/>subject_dob = <cm>2001/03/08</cm> Same Year Match 2001-03-08<BR/>subject_name = <cm>Titus Amiotte</cm> Fuzzy Match >= 85% AMIOTTE Titus |
