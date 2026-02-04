#clean verify -Dcucumber.filter.tags=@SNBFeature614 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -Dapplication.hostname=snb93nds.qa.ui.1.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background

@snb_apps_93
@snb_apps_93_1.2.0
@SSSMP1VUIO-614
@hutapoligon
@snb_apps_93_001

Feature: Front-end Sanity Checks & Unit Testing

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify login and logout functionality for user "<user>"
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    When I am logging out
    Then I assert that I am on the NetReveal LoginPage
    
    Examples:
      | user                       |
      | export_lc_investigator     |
      | outgoing_coll_supervisor   |
      | outgoing_coll_investigator |
      | legal_supervisor           |
      | legal_investigator         |
      | ssu_record_manager         |
      | snb_it_admin               |
      | non_ssu_admin              |
      | non_ssu_record_manager     |
      | ssu_admin                  |
      | query_user                 |
      | compliance_supervisor      |
      | ssu_supervisor             |
      | compliance_investigator    |
      | payment_ops_supervisor     |
      | payment_ops_investigator   |
      | aml_supervisor             |
      | aml_investigator           |
      | ssu_investigator           |
      | inward_lg_investigator     |
      | outward_lg_investigator    |
      | import_lc_investigator     |
      | incoming_coll_supervisor   |
      | outward_lg_supervisor      |
      | incoming_coll_investigator |
      | inward_lg_supervisor       |
      | import_lc_supervisor       |
