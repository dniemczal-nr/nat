#mvn clean verify -Dtags="@78" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@78
@CommandAndControlConfigurationScreen
@CommandAndControl
@Screens
@BasePlat

Feature: 78 Command And Control Configuration screen

  Background:
    Given I open NetReveal Environment

  @78-1
  @ignore
  @Positive
  @Functional
  @WLM
  @Reporting
  @NetReveal
  @P2
  Scenario Outline: Verify that given report data source contain expected tabular view fields
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Command and Control->Configuration"
    And I click on link with text: "WLM"
    And I click on link with text: "Data Sources"
    Then I assert that I can see following values in data sources table on Command and Control configuration screen:
      | Name   | Table   | SQL Data Source   | Time Window Column Name   |
      | <Name> | <Table> | <SQL Data Source> | <Time Window Column Name> |
    When I click on link with text: "<Name>"
    And I click on link with text: "Fields"
    Then I assert that I can see following fields as tabular view fields on Command and Control configuration screen:
      | <Tabular view fields> |

  @EBE000320-2366
  @EBE000320-2366UC2
    Examples:
      | User  | Name                          | Table                       | SQL Data Source | Time Window Column Name | Tabular view fields                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | admin | Alerted Subjects by Watchlist | V_WLM_CC_WLM302             | dataSource      | LAST_ALERT_TIME         | Subject ID,Subject Name,Subject Type,Org Unit ID,Org Unit,Last Alert Time,Watchlist                                                                                                                                                                                                                                                                                                                                                                         |
      | admin | Cases                         | V_WLM_CC_CASES              | dataSource      | CREATION_TIMESTAMP      | Case ID,Case Type,Sub Type,Creation Date,Case Status,Case Risk,Case Priority,Assigned By,Assigned To,Created By,Org Unit,Last Update,Case Age,Case Due Date,Reason for Suspicions                                                                                                                                                                                                                                                                           |
      | admin | SSI CI Orgunits               | ORGANIZATION_UNITS          | dataSource      |                         | Deleted,Description,ID,Name,Orgunit Code,Version ID                                                                                                                                                                                                                                                                                                                                                                                                         |
      | admin | SSU CI Alerts                 | V_WLM_ALERT_HEADER          | dataSource      | EVENT_DATE              | Account ID,Alert Identifier,Alert Key,Alert Score,Alert Text,Best Match ID,Case Domain ID,Case Identifier,Case Key,Case Name,Case Orgunit ID,Check Name,Customer ID,Customer Name,Customer Orgunit ID,Event Date,First Reason,Interrogator Score,Is Deleted,Next Task Due,Number Of Matches,Priority,Reported By Name,Risk Weighting,Source System,Standard Score,Up Alert Identifier,Up Case Identifier,Up Case Name,Up Customer Name,Version ID,View Name |
      | admin | Sanctions                     | V_CC_NOR_WLM_SANCTIONS      | dataSource      | CREATION_DATE           | Alerted Entities,Alerts,Blocked,Payment Category,Comments,Alert Count,Date,Domain,Domain ID,Entity,Mass Actioned,Organization  ID,Organization Unit,Pending after Cut-off,Reported to FIU,Screened                                                                                                                                                                                                                                                          |
      | admin | Sanctions List                | V_CC_NOR_WLM_SANCTIONS_LIST | dataSource      | CREATION_DATE           | Alerts,Payment Category,Alert Count,Date,Direction/Check,Domain,Domain ID,Entity,List,Organization ID,Organization Unit,Single Hit Alerts,Type                                                                                                                                                                                                                                                                                                              |
