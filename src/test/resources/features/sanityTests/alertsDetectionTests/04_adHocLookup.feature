#mvn clean verify -Dtags="@ZurichNetRevealAdHocLookup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@NetReveal
@NetRevealSanity
@ZurichNetRevealAdHocLookup

Feature: Check if Ad Hoc Lookup works properly

  Background:
    Given I open NetReveal Environment

  @AdHocLookupWithoutStoring
  Scenario Outline: Verify that Ad Hoc Lookup returns matches without storing Alert
    When I log into NetReveal as "test_fcrs_superadmin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    And I change Processing Group to "WLM Processing Group" on Ad Hoc Lookup Page
    And I change Data Source to "<data source>" on Ad Hoc Lookup Page
    And I enter following values to datasource fields on Ad Hoc Lookup Page: "<fields:values>"
    And I process values "without" storing alerts on Ad Hoc Lookup Page
    Then I assert that at least one alert was created on Ad Hoc Lookup Page
    And I assert that value "<value>" is contained in Matches column on Ad Hoc Lookup Page

    Examples:
      | data source | fields:values                                                                                                                                                                                                                                                                                                                   | value            |
      | Subject     | delta_record_flag:Y,subject_advm_screen:N,subject_name:Arkady Svistunov,organization:IT_COLLETR,subject_pep_screen:N,subject_sanc_screen:Y,subject_type:X,subject_id:329M10_I_SANCT_NAMXXXXXX_0813798,subject_country_of_residence:BELARUS,subject_country_of_origin:BELARUS,subject_dob:24/08/1964,subject_nationality:BELARUS | Arkady Svistunov |

  @AdHocLookupWithStoring
  Scenario Outline: Verify that Ad Hoc Lookup returns matches with storing Alert
    When I log into NetReveal as "test_fcrs_superadmin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    And I change Processing Group to "WLM Processing Group" on Ad Hoc Lookup Page
    And I change Data Source to "<data source>" on Ad Hoc Lookup Page
    And I enter following values to datasource fields on Ad Hoc Lookup Page: "<fields:values>"
    And I process values "with" storing alerts on Ad Hoc Lookup Page
    Then I assert that at least one alert was created on Ad Hoc Lookup Page
    And I assert that value "<value>" is contained in Matches column on Ad Hoc Lookup Page
    When I click first Alert Icon in result table on Ad Hoc Lookup Page
    Then I assert that I see the Alert link on List Of Alerts on Ad Hoc Lookup Page

    Examples:
      | data source | fields:values                                                                                                                                                                                                                                                                                                                   | value            |
      | Subject     | delta_record_flag:Y,subject_advm_screen:N,subject_name:Arkady Svistunov,organization:IT_COLLETR,subject_pep_screen:N,subject_sanc_screen:Y,subject_type:X,subject_id:329M10_I_SANCT_NAMXXXXXX_0813798,subject_country_of_residence:BELARUS,subject_country_of_origin:BELARUS,subject_dob:24/08/1964,subject_nationality:BELARUS | Arkady Svistunov |