#mvn clean verify -Dcucumber.filter.tags="@wlm_regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3266
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3266] VM WLM Adhoc Lookup Screening

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Perform Ad Hoc Lookup using 'Subjects VM FF' datasource for VMUK
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    Then I assert that the title of the page contains: "Ad hoc Lookup"
    And I change Data Source to "<data source>" on Ad Hoc Lookup Page
    And I enter following values to datasource fields on Ad Hoc Lookup Page: "<fields:values>"
    And I process values "without" storing alerts on Ad Hoc Lookup Page
    Then I assert that at least one alert was created on Ad Hoc Lookup Page
    And I assert that check name "<expected-check>" is visible on Ad Hoc Lookup Page
    And I assert that score "<expected-score>" is visible on Ad Hoc Lookup Page
    And I assert that value "<value>" is visible in Ad Hoc Lookup results

    Examples:
      | user                 | data source    | fields:values                                                                                                                       | expected-check                                 | expected-score | value        |
      | test_live_risksysmgr | Subjects VM FF | delta_record_flag:N,organization:Virgin Money UK,run_adhoc:Y,run_hmt:Y,run_hrpep:Y,run_owl:Y,run_paper:Y,run_san:Y,run_srpep:Y,subject_name:BANK ROSYA | Full VMUK Subject against Full WC Sanctions   | 100%           | BANK ROSSIYA |

  Scenario Outline: Perform Ad Hoc Lookup using 'Subjects VM FF' datasource for VMAMLA
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    Then I assert that the title of the page contains: "Ad hoc Lookup"
    And I change Data Source to "<data source>" on Ad Hoc Lookup Page
    And I enter following values to datasource fields on Ad Hoc Lookup Page: "<fields:values>"
    And I process values "without" storing alerts on Ad Hoc Lookup Page
    Then I assert that no alerts were created on Ad Hoc Lookup Page

    Examples:
      | user                 | data source    | fields:values                                                                                                                       |
      | test_live_risksysmgr | Subjects VM FF | delta_record_flag:N,organization:Virgin Money AMLA,run_adhoc:Y,run_hmt:Y,run_hrpep:Y,run_owl:Y,run_paper:Y,run_san:Y,run_srpep:Y,subject_name:BANK ROSYA |

  Scenario Outline: Perform Ad Hoc Lookup using 'Subjects VM' datasource for VMBO delta run
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    Then I assert that the title of the page contains: "Ad hoc Lookup"
    And I change Data Source to "<data source>" on Ad Hoc Lookup Page
    And I enter following values to datasource fields on Ad Hoc Lookup Page: "<fields:values>"
    And I process values "with" storing alerts on Ad Hoc Lookup Page
    Then I assert that at least one alert was created on Ad Hoc Lookup Page
    And I assert that check name "<expected-check>" is visible on Ad Hoc Lookup Page
    And I assert that score "<expected-score>" is visible on Ad Hoc Lookup Page
    And I assert that value "<value>" is visible in Ad Hoc Lookup results
    When I click first Alert Icon in result table on Ad Hoc Lookup Page
    Then I assert that I see the Alert link on List Of Alerts on Ad Hoc Lookup Page

    Examples:
      | user                 | data source | fields:values                                           | expected-check                                  | expected-score | value        |
      | test_live_risksysmgr | Subjects VM | delta_record_flag:Y,organization:Virgin Money Beneficial Owners,subject_name:BANK ROSYA | Delta VMBO Subject against Full WC Sanctions   | 100%           | BANK ROSSIYA |

  Scenario Outline: Perform Ad Hoc Lookup using 'Subjects VM RT' datasource for VMBO delta run
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    Then I assert that the title of the page contains: "Ad hoc Lookup"
    And I change Data Source to "<data source>" on Ad Hoc Lookup Page
    And I enter following values to datasource fields on Ad Hoc Lookup Page: "<fields:values>"
    And I process values "with" storing alerts on Ad Hoc Lookup Page
    Then I assert that no alerts were created on Ad Hoc Lookup Page
    And I ensure that element with Xpath: "//*[contains(text(),'WLM-100200')]" is not present

    Examples:
      | user                 | data source    | fields:values                                           |
      | test_live_risksysmgr | Subjects VM RT | delta_record_flag:Y,organization:Virgin Money Beneficial Owners,subject_name:BANK ROSYA |
