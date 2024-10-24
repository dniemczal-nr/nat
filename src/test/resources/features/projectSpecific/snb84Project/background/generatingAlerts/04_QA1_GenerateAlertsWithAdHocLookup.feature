#mvn clean verify -Dtags="@SNBv8_GenerateAlertsWithAdHocLookup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@SNBv8_QA1_GenerateAlertsWithAdHocLookup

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
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
      | Subject     | delta_record_flag:Y,company_registration:12125252        |
      | Subject     | delta_record_flag:Y,subject_name:George Adamson        Y |
      # SAMA
      # No alerts - TO DO
      | Subject     | delta_record_flag:Y,company_registration:123456          |
      | Subject     | delta_record_flag:Y,subject_name:Arthur Stewardson     Y |
      # SSU
      | Subject     | delta_record_flag:Y,company_registration:1               |
      | Subject     | delta_record_flag:Y,company_registration:1               |
      | Subject     | delta_record_flag:Y,company_registration:1               |
      | Subject     | delta_record_flag:Y,company_registration:1               |
      | Subject     | delta_record_flag:Y,company_registration:1               |
      | Subject     | delta_record_flag:Y,company_registration:23535745        |
      | Subject     | delta_record_flag:Y,subject_name:Mary White            Y |
      # Sanctions - first Operations WLM, but replaced as Escalated to Sanctions
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
      | Subject     | delta_record_flag:Y,subject_name:EUZKADI TA ASKATASUNA Y |
