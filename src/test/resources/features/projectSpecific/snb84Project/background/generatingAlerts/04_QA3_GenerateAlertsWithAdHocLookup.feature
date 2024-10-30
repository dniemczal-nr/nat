#mvn clean verify -Dtags="@SNBv8_GenerateAlertsWithAdHocLookup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@SNBv8_QA3_GenerateAlertsWithAdHocLookup

Feature: Check if Ad Hoc Lookup works properly

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify that Ad Hoc Lookup returns matches with storing Alert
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
      | data source | fields:values                                            |
      # Operations WLM
      | Subject     | delta_record_flag:Y,subject_name:Silvana Mühle MBA.      |
      | Subject     | delta_record_flag:Y,subject_name:Marie Jones-Bull      Y |
      | Subject     | delta_record_flag:Y,subject_name:Artur Ditschlerin B.Eng. |
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
      | Subject     | delta_record_flag:Y,subject_national_id:02921353655920 |
      | Subject     | delta_record_flag:Y,subject_national_id:18984849451035   |
      # SAMA
      | Subject     | delta_record_flag:Y,subject_name:Bethan Kent-Byrne       |
      | Subject     | delta_record_flag:Y,subject_name:Mandy Davies-Shaw       |
      | Subject     | delta_record_flag:Y,subject_name:Terence Saunders	       |
      | Subject     | delta_record_flag:Y,subject_national_id:56435            |
      | Subject     | delta_record_flag:Y,subject_national_id:56446            |
      # SSU
      | Subject     | delta_record_flag:Y,subject_name:Dr. Derek West          |
      | Subject     | delta_record_flag:Y,subject_name:Eric Kambs-Tröst        |
      | Subject     | delta_record_flag:Y,subject_name:pani Nela Pachla        |
      | Subject     | delta_record_flag:Y,subject_national_id:09752484788943   |
      | Subject     | delta_record_flag:Y,subject_national_id:57243559678517   |
      # Sanctions - first Operations WLM, but replaced as Escalated to Sanctions
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
