#mvn clean verify -Dtags="@120" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@120
@CommandAndControlConfigurationScreen
@CommandAndControl
@Screens
@BasePlat

Feature: 120 Command And Control Configuration screen

  Background:
    Given I open NetReveal Environment

  @120-1
    @ignore
    @Positive
    @Functional
    @WLM
    @Reporting
    @NetReveal
    @P2
  Scenario Outline: 120-1 Verify that given report data source contain expected tabular view fields
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Command And Control->Configuration"
    And I click on link with text: "WLM"
    And I click on link with text: "Data Sources"
    Then I assert that I can see following values in data sources table on Command and Control configuration screen:
      | Name   | Table   | SQL Data Source   | Time Window Column Name   |
      | <Name> | <Table> | <SQL Data Source> | <Time Window Column Name> |
    When I click on link with text: "<Name>"
    And I click on link with text: "Fields"
    Then I assert that I can see following fields as tabular view fields on Command and Control configuration screen:
      | <Tabular view fields> |
    And I am on Main Menu
    And I log out

    @EBE000320-2287
    @EBE000320-2287UC2
    @EBE000320-3441Regression
    Examples:
      | User                                      | Name                          | Table                       | SQL Data Source | Time Window Column Name | Tabular view fields                                                                                                                                                                                                                                                        |
      | WLM Reporting Administration Nordea Group | Alerted Subjects by Watchlist | V_WLM_CC_WLM302             | dataSource      | LAST_ALERT_TIME         | Subject ID,Subject Name,Subject Type,Orgunit ID,Orgunit,Last Alert Time,Watchlist                                                                                                                                                                                          |
      | WLM Reporting Administration Nordea Group | Cases                         | V_WLM_CC_CASES              | dataSource      | CREATION_TIMESTAMP      | Case ID,Case Type,Sub Type,Creation Date,Case Status,Case Risk,Case Priority,Assigned By,Assigned To,Created By,Orgunit,Last Update,Case Age,Case Due Date,Reasons for Suspicions                                                                                          |
      | WLM Reporting Administration Nordea Group | SSI CI Orgunits               | ORGANIZATION_UNITS          | dataSource      |                         | Id,Orgunit Code                                                                                                                                                                                                                                                            |
      | WLM Reporting Administration Nordea Group | SSU CI Alerts                 | V_WLM_ALERT_HEADER          | dataSource      | EVENT_DATE              | Alert Identifier,Alert Score,Best Match Id,Case Identifier,Case Name,Case Orgunit Id,Check Name,Customer Orgunit Id,Event Date,Number Of Matches,Source System,View Name                                                                                                   |
      | WLM Reporting Administration Nordea Group | Sanctions                     | V_CC_NOR_WLM_SANCTIONS      | dataSource      | CREATION_DATE           | Alerted Entities,Alerts,Assigned MLRO,Blocked,Category,Comments,Date,Domain,Entity,Mass Actioned,Organization Unit,Pending After cut-off,Reported to FIU,Screened Txn Count                                                                                                |
      | WLM Reporting Administration Nordea Group | Sanctions List                | V_CC_NOR_WLM_SANCTIONS_LIST | dataSource      | CREATION_DATE           | Alerts,Category,Date,Direction / Check,Domain,Entity,List,Organization Unit,Single Hit Alerts,Type                                                                                                                                                                         |
      | WLM Reporting Administration Nordic Group | Alerted Subjects by Watchlist | V_WLM_CC_WLM302             | dataSource      | LAST_ALERT_TIME         | Subject ID,Subject Name,Subject Type,Orgunit ID,Orgunit,Last Alert Time,Watchlist                                                                                                                                                                                          |
      | WLM Reporting Administration Nordic Group | Cases                         | V_WLM_CC_CASES              | dataSource      | CREATION_TIMESTAMP      | Case ID,Case Type,Sub Type,Creation Date,Case Status,Case Risk,Case Priority,Assigned By,Assigned To,Created By,Orgunit,Last Update,Case Age,Case Due Date,Reasons for Suspicions                                                                                          |
      | WLM Reporting Administration Nordic Group | SSI CI Orgunits               | ORGANIZATION_UNITS          | dataSource      |                         | Id,Orgunit Code                                                                                                                                                                                                                                                            |
      | WLM Reporting Administration Nordic Group | SSU CI Alerts                 | V_WLM_ALERT_HEADER          | dataSource      | EVENT_DATE              | Alert Identifier,Alert Score,Best Match Id,Case Identifier,Case Name,Case Orgunit Id,Check Name,Customer Orgunit Id,Event Date,Number Of Matches,Source System,View Name                                                                                                   |
      | WLM Reporting Administration Nordic Group | Sanctions                     | V_CC_NOR_WLM_SANCTIONS      | dataSource      | CREATION_DATE           | Alerted Entities,Alerts,Assigned MLRO,Blocked,Category,Comments,Date,Domain,Entity,Mass Actioned,Organization Unit,Pending After cut-off,Reported to FIU,Screened Txn Count                                                                                                |
      | WLM Reporting Administration Nordic Group | Sanctions List                | V_CC_NOR_WLM_SANCTIONS_LIST | dataSource      | CREATION_DATE           | Alerts,Category,Date,Direction / Check,Domain,Entity,List,Organization Unit,Single Hit Alerts,Type                                                                                                                                                                         |
      | WLM Reporting Administration Nordic Group | Alerts                        | V_WLM_CC_ALERTS             | dataSource      | CREATION_TIMESTAMP      | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Orgunit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level,Alert Score,Number of Matches |