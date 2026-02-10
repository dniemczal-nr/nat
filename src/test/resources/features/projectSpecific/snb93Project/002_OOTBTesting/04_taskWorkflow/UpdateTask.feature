#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-263 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@Permission-OOTB
@snb_apps_93_1.3.0
@snb_apps_93_002

Feature:  Permissions - 178 - Tasks - Update

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update a Daily Task
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Tasks->Daily View"
    And I create a new Daily Task if there is no Daily Task assigned to "<actionUser>" added on Daily Tasks Page
    And I access first Task assigned to "<actionUser>" by clicking Task description on Daily Tasks Page
    And I update Task description on Daily Tasks Page
    Then I assert that task description contains text entered during updating on Daily Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Weekly View"
    And I create a new Weekly Task on Weekly Tasks Page
    And I access remembered Weekly Task by clicking Task description on Weekly Tasks Page
    And I update Weekly Task description on Weekly Tasks Page
    Then I assert that first Weekly task description contains text entered during updating on Weekly Tasks Page
    When I am on Main Menu
    And I open menu item: "My Work->My Tasks->Overdue"
    And I create a new Overdue Task if there is no Overdue Task assigned to "<actionUser>" added on Overdue Tasks Page
    And I access first Overdue Task assigned to "<actionUser>" by clicking Task description on Overdue Tasks Page
    And I update Overdue Task description on Overdue Tasks Page
    Then I assert that first Overdue task description contains text entered during updating on Overdue Tasks Page
    Then I am logging out

    Examples:
      | user                       | actionUser                                   |
      | aml_investigator           | SNB AML Investigator Test                    |
      | aml_supervisor             | SNB AML Supervisor Test                      |
      | payment_ops_investigator   | SNB Payment Operations Investigator Test     |
      | payment_ops_supervisor     | SNB Payment Operations Supervisor Test User  |
      | compliance_investigator    | SNB Compliance Investigator Test User        |
      | compliance_supervisor      | SNB Compliance Supervisor Test User          |
      | ssu_investigator           | SSU Investigator Testing                     |
      | ssu_supervisor             | SSU Supervisor Test User                     |
      | legal_supervisor           | SNB Legal Supervisor Test                    |
      | outgoing_coll_investigator | Outgoing Coll Investigator Test User         |
      | outgoing_coll_supervisor   | Outgoing Coll Supervisor Test User           |
      | inward_lg_investigator     | Inward LG Investigator                       |
      | inward_lg_supervisor       | Inward LG Supervisor                         |
      | incoming_coll_investigator | Incoming Coll Investigator                   |
      | incoming_coll_supervisor   | Incoming Coll Supervisor                     |
      | import_lc_investigator     | Import LC Investigator                       |
      | outward_lg_investigator    | Outward LG Investigator                      |
      | outward_lg_supervisor      | Outward LG Supervisor                        |
      | import_lc_supervisor       | Import LC Supervisor                         |
      | export_lc_investigator     | Export LC Investigator                       |
      | export_lc_supervisor       | Export LC Supervisor                         |