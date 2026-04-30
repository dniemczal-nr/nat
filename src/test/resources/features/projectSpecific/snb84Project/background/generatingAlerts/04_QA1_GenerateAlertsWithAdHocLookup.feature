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
      | Subject     | delta_record_flag:Y,subject_name:Silvana Mühle MBA.,subject_role:Customer      |
      | Subject     | delta_record_flag:Y,subject_name:Lynda Pickering       Y,subject_role:Customer |
      | Subject     | delta_record_flag:Y,subject_name:Nikola GRUEVSKI,subject_role:Customer         |
      | Subject     | delta_record_flag:Y,company_registration:02921353655920,subject_role:Customer  |
      # SAMA
      | Subject     | delta_record_flag:Y,subject_name:Iwo Pituła,subject_role:Customer              |
      | Subject     | delta_record_flag:Y,company_registration:37543976973166,subject_role:Customer  |
      | Subject     | delta_record_flag:Y,subject_name:John White,subject_role:Customer              |
      | Subject     | delta_record_flag:Y,subject_name:Grace MUGABE,subject_role:Customer            |
      | Subject     | delta_record_flag:Y,subject_name:السيدة جيلان آل رفيع,subject_role:Customer     |
      # SSU
      | Subject     | delta_record_flag:Y,subject_name:Dr. Derek West,subject_role:Customer          |
      | Subject     | delta_record_flag:Y,company_registration:43115083304749,subject_role:Customer  |
      | Subject     | delta_record_flag:Y,company_registration:58830815660320,subject_role:Customer  |
      | Subject     | delta_record_flag:Y,subject_name:Brooke Holland,subject_role:Customer          |
      | Subject     | delta_record_flag:Y,subject_name:David Alexson         Y,subject_role:Customer |
      # Sanctions - first Operations WLM, but replaced as Escalated to Sanctions
      | Subject     | delta_record_flag:Y,subject_name:Aurelia Karpiak,subject_role:Customer          |
      | Subject     | delta_record_flag:Y,subject_name:Clémence Gomes,subject_role:Customer           |
      | Subject     | delta_record_flag:Y,company_registration:79365917093126,subject_role:Customer   |
      | Subject     | delta_record_flag:Y,subject_name:Custcpqa Invalidlinktype,subject_role:Customer |
      | Subject     | delta_record_flag:Y,subject_name:Jack Davidson,subject_role:Customer            |
      | Subject     | delta_record_flag:Y,subject_name:Ioan MURESAN        Y,subject_role:Customer    |
