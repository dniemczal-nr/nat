#mvn clean verify -Dtags="@18" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@18
@ReportBuilderScreen
@Permissions
@ReportBuilder
@WLM
@Reporting
@Screens
@BasePlat

Feature: 18 Report Builder screen

  Background:
    Given I open NetReveal Environment

  @18-1
  @Visibility
  @Positive
  @TssLevel1
  @Functional
  @ignore
  @NetReveal
  @P2
  @EBE000320-625
  Scenario Outline: 18-1 Verify that logged <User> can access Report Builder screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    Then I assert that I can open menu item: "Command And Control->Report Builder"
    And I am on Main Menu
    And I log out

    Examples:
      | User                        |
      | WLM Real-Time L1 Supervisor |

  @18-2
  @Visibility
  @Positive
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario Outline: Verify that it is possible to configure a report based on given conditions - (Category, X-axis, Y-axis, Series) drop downs need to contain correct options
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I provide following criteria on Report Builder screen:
      | field       | value         |
      | Channel     | <Channel>     |
      | Data Source | <Data Source> |
    Then I assert that I can see following options in Category dropdown on Report Builder screen:
      | <Category Options> |
    And I assert that I can see following options in X-axis dropdown on Report Builder screen:
      | <X-axis Options> |
    And I assert that I can see following options in Y-axis dropdown on Report Builder screen:
      | <Y-axis Options> |
    And I assert that I can see following options in Series dropdown on Report Builder screen:
      | <Series Options> |
    And I am on Main Menu
    And I log out

  @EBE000320-2287
  @EBE000320-2287UC1
    Examples:
      | User                       | Channel | Data Source                   | Category Options                                                          | X-axis Options                                                                                                                   | Y-axis Options      | Series Options                                                                                                              |
      | admin                      | WLM     | Cases                         | Open WLM Cases,Previous 12 months closed cases,WLM Cases,WLM Closed Cases | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Org Unit,Sub Type,Time | Count of Cases      | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Org Unit,Sub Type |
      | admin                      | WLM     | Alerted Subjects by Watchlist |                                                                           | Subject ID, Subject Name, Subject Type, Watchlist                                                                                | Count of Subject ID | Subject ID, Subject Name, Subject Type, Watchlist                                                                           |
      | TSS L1 Supervisor DK group | WLM     | Cases                         | Open WLM Cases,Previous 12 months closed cases,WLM Cases,WLM Closed Cases | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Org Unit,Sub Type,Time | Count of Cases      | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Org Unit,Sub Type |
      | TSS L1 Supervisor DK group | WLM     | Alerted Subjects by Watchlist |                                                                           | Subject ID, Subject Name, Subject Type, Watchlist                                                                                | Count of Subject ID | Subject ID, Subject Name, Subject Type, Watchlist                                                                           |
      | TSS L2 Supervisor DK group | WLM     | Cases                         | Open WLM Cases,Previous 12 months closed cases,WLM Cases,WLM Closed Cases | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Org Unit,Sub Type,Time | Count of Cases      | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Org Unit,Sub Type |
      | TSS L2 Supervisor DK group | WLM     | Alerted Subjects by Watchlist |                                                                           | Subject ID, Subject Name, Subject Type, Watchlist                                                                                | Count of Subject ID | Subject ID, Subject Name, Subject Type, Watchlist                                                                           |
      | TSS L3 Supervisor DK group | WLM     | Cases                         | Open WLM Cases,Previous 12 months closed cases,WLM Cases,WLM Closed Cases | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Org Unit,Sub Type,Time | Count of Cases      | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Org Unit,Sub Type |
      | TSS L3 Supervisor DK group | WLM     | Alerted Subjects by Watchlist |                                                                           | Subject ID, Subject Name, Subject Type, Watchlist                                                                                | Count of Subject ID | Subject ID, Subject Name, Subject Type, Watchlist                                                                           |
      | WLM Reporting GB group     | WLM     | Cases                         | Open WLM Cases,Previous 12 months closed cases,WLM Cases,WLM Closed Cases | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Org Unit,Sub Type,Time | Count of Cases      | Assigned By,Assigned To,Case Age,Case Priority,Case Risk,Case Status,Closed Date,Created By,Creation Date,Org Unit,Sub Type |
      | WLM Reporting GB group     | WLM     | Alerted Subjects by Watchlist |                                                                           | Subject ID, Subject Name, Subject Type, Watchlist                                                                                | Count of Subject ID | Subject ID, Subject Name, Subject Type, Watchlist                                                                           |

  @18-3
  @Visibility
  @Positive
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario Outline: Verify that it is possible to configure a report based on given conditions - (Data Source and Channel) drop downs need to contain correct options
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    Then I assert that I can see following options in Channel dropdown on Report Builder screen:
      | <Channel Options> |
    When I provide following criteria on Report Builder screen:
      | field   | value     |
      | Channel | <Channel> |
    Then I assert that I can see following options in Data Source dropdown on Report Builder screen
      | <Data Source Options> |
    And I am on Main Menu
    And I log out

  @EBE000320-2287
  @EBE000320-2287UC1
    Examples:
      | User                       | Channel | Channel Options                                                                                                       | Data Source Options                                                                                                                                                                                       |
      | admin                      | WLM     | WLM,AML,AML - Detection Reports,AML BD - Detection Reports,CB - Detection Reports,CDD - Customer Acceptance,CDD - ODD | Alerted Subjects by Watchlist,Alerted Transactions,Alerted Transactions by Check,Alerted Transactions by Watchlist,Alerts,Cases,Detections,Matches,SSI CI Orgunits,SSU CI Alerts,Sanctions,Sanctions List |
      | TSS L1 Supervisor DK group | WLM     | WLM                                                                                                                   | Alerted Subjects by Watchlist,Alerted Transactions,Alerted Transactions by Check,Alerted Transactions by Watchlist,Alerts,Cases,Detections,Matches,SSI CI Orgunits,SSU CI Alerts,Sanctions,Sanctions List |
      | TSS L2 Supervisor DK group | WLM     | WLM                                                                                                                   | Alerted Subjects by Watchlist,Alerted Transactions,Alerted Transactions by Check,Alerted Transactions by Watchlist,Alerts,Cases,Detections,Matches,SSI CI Orgunits,SSU CI Alerts,Sanctions,Sanctions List |
      | TSS L3 Supervisor DK group | WLM     | WLM                                                                                                                   | Alerted Subjects by Watchlist,Alerted Transactions,Alerted Transactions by Check,Alerted Transactions by Watchlist,Alerts,Cases,Detections,Matches,SSI CI Orgunits,SSU CI Alerts,Sanctions,Sanctions List |
      | WLM Reporting GB group     | WLM     | WLM                                                                                                                   | Alerted Subjects by Watchlist,Alerted Transactions,Alerted Transactions by Check,Alerted Transactions by Watchlist,Alerts,Cases,Detections,Matches,SSI CI Orgunits,SSU CI Alerts,Sanctions,Sanctions List |

  @18-4
  @Positive
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario Outline: Verify that this report can be created (button Plot) and correct data is displayed on Summary and Detailed Views
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I provide and save following criteria on Report Builder screen:
      | field       | value         |
      | Channel     | <Channel>     |
      | Data Source | <Data Source> |
      | X-Axis      | <X-Axis>      |
      | Y-Axis      | <Y-Axis>      |
      | Series      | <Series>      |
    And I click button with label: "Plot"
    And I click on link with text: "Summary View"
    Then I assert that Summary View table contains correct data on Report Builder screen
      | Measure            | <Measure>            |
      | View               | <View>               |
      | X-Axis column name | <X-Axis>             |
      | Y-Axis column name | <Y-Axis column name> |
    When I click on link with text: "Detailed View"
    Then I assert that I can see following columns in table Detailed View on Report Builder screen:
      | <Detailed View Columns> |

  @EBE000320-2287
  @EBE000320-2287UC3
    Examples:
      | User                       | Measure | View                        | Y-Axis column name            | Channel             | Data Source                   | X-Axis              | Y-Axis                                                                                                                                                                                                                                        | Series            | Detailed View Columns                                                                                                                                                                                                                         |
      | admin                      | Count   | V_WLM_CC_WLM203             | ALERTING_TRANSACTION_ID       | WLM                 | Alerted Transactions          | Origin              | Count of Transactions                                                                                                                                                                                                                         | Origin            | Alerting Transaction Id,Message Type,Data Source,Org Unit,Org Unit Id,Last Alert Time,Response,Domain,Direction,Origin                                                                                                                        |
#      | admin                      | Count   | V_WLM_CC_WLM204             | ALERTING_TRANSACTION_ID       | WLM                 | Alerted Transactions by Check | Response            | Count of Transactions                                                                                                                                                                                                                         | Response          | Alerting Transaction Id,Message Group,Message Type,Data Source,Org Unit,Org Unit Id,Last Alert Time Watchlist,Check Name,Response                                                                                                             |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Group Name          | Count of Alerts                                                                                                                                                                                                                               | Group Name        | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Group Name          | Count of Alerts                                                                                                                                                                                                                               | Payment Category  | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Group Name          | Count of Alerts                                                                                                                                                                                                                               | Category Purpose  | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Group Name          | Count of Alerts                                                                                                                                                                                                                               | Outcome           | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Group Name          | Count of Alerts                                                                                                                                                                                                                               | Escalation Level  | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Payment Category    | Count of Alerts                                                                                                                                                                                                                               | Group Name        | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Payment Category    | Count of Alerts                                                                                                                                                                                                                               | Payment Category  | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Payment Category    | Count of Alerts                                                                                                                                                                                                                               | Category Purpose  | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Payment Category    | Count of Alerts                                                                                                                                                                                                                               | Outcome           | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Payment Category    | Count of Alerts                                                                                                                                                                                                                               | Escalation Level  | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Category Purpose    | Count of Alerts                                                                                                                                                                                                                               | Group Name        | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Category Purpose    | Count of Alerts                                                                                                                                                                                                                               | Payment Category  | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Category Purpose    | Count of Alerts                                                                                                                                                                                                                               | Category Purpose  | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Category Purpose    | Count of Alerts                                                                                                                                                                                                                               | Outcome           | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Category Purpose    | Count of Alerts                                                                                                                                                                                                                               | Escalation Level  | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Outcome             | Count of Alerts                                                                                                                                                                                                                               | Group Name        | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Outcome             | Count of Alerts                                                                                                                                                                                                                               | Payment Category  | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Outcome             | Count of Alerts                                                                                                                                                                                                                               | Category Purpose  | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Outcome             | Count of Alerts                                                                                                                                                                                                                               | Outcome           | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Outcome             | Count of Alerts                                                                                                                                                                                                                               | Escalation Level  | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Escalation Level    | Count of Alerts                                                                                                                                                                                                                               | Group Name        | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Escalation Level    | Count of Alerts                                                                                                                                                                                                                               | Payment Category  | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Escalation Level    | Count of Alerts                                                                                                                                                                                                                               | Category Purpose  | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Escalation Level    | Count of Alerts                                                                                                                                                                                                                               | Outcome           | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Count   | V_WLM_CC_ALERTS             | ALERT_KEY                     | WLM                 | Alerts                        | Escalation Level    | Count of Alerts                                                                                                                                                                                                                               | Escalation Level  | Alert Identifier,Domain,Alert Date,Source System,Assigned By,Assigned To,Alert Status,Org Unit,Created By,Subject Name,Alert Age,Detection Check,Data Source,Batch Name,Group Name,Payment Category,Category Purpose,Outcome,Escalation Level |
#      | admin                      | Sum     | V_CC_NOR_WLM_SANCTIONS      | ALERT_COUNT                   | WLM                 | Sanctions                     | Entity              | Count of Alerts                                                                                                                                                                                                                               | Organization Unit | Blocked,Alerted Entities,Entity,Comments,Pending after cut-off,Screened,Reported to FIU,Date,Organization Unit,Domain,Mass Actioned,Alerts,Assigned MLRO,Category                                                                             |
      | admin                      | Sum     | V_CC_NOR_WLM_SANCTIONS_LIST | ALERT                         | WLM                 | Sanctions List                | List                | Count of Alerts                                                                                                                                                                                                                               | Organization Unit | Domain,Organization Unit,Single Hit Alerts,List,Direction/Check,Type,Alerts,Date,Entity,Category                                                                                                                                              |
      | admin                      |         | ORGANIZATION_UNITS          | ID                            | WLM                 | SSI CI Orgunits               |                     | ID                                                                                                                                                                                                                                            |                   | Orgunit Code,ID                                                                                                                                                                                                                               |
#      | admin                      |         | V_WLM_ALERT_HEADER          | ALERT_IDENTIFIER              | WLM                 | SSU CI Alerts                 | Check Name          | Alert Identifier                                                                                                                                                                                                                              |                   | Alert Identifier,Alert Score,Best Match ID,Number of Matches,Source System,Check Name,Event Date,View Name,Customer Orgunit ID,Case Identifier,Case Name,Case Orgunit ID                                                                      |
#      | admin                      |         | V_WLM_ALERT_HEADER          | ALERT_KEY                     | WLM                 | SSU CI Alerts                 | Check Name          | Alert Key                                                                                                                                                                                                                                     |                   | Alert Identifier,Alert Score,Best Match ID,Number of Matches,Source System,Check Name,Event Date,View Name,Customer Orgunit ID,Case Identifier,Case Name,Case Orgunit ID                                                                      |
#      | admin                      |         | V_WLM_ALERT_HEADER          | CHECK_NAME                    | WLM                 | SSU CI Alerts                 | Check Name          | Check Name                                                                                                                                                                                                                                    |                   | Alert Identifier,Alert Score,Best Match ID,Number of Matches,Source System,Check Name,Event Date,View Name,Customer Orgunit ID,Case Identifier,Case Name,Case Orgunit ID                                                                      |
#      | admin                      |         | V_WLM_ALERT_HEADER          | NUMBER_OF_MATCHES             | WLM                 | SSU CI Alerts                 | Check Name          | Number Of Matches                                                                                                                                                                                                                             |                   | Alert Identifier,Alert Score,Best Match ID,Number of Matches,Source System,Check Name,Event Date,View Name,Customer Orgunit ID,Case Identifier,Case Name,Case Orgunit ID                                                                      |
#      | admin                      |         | V_WLM_ALERT_HEADER          | ALERT_IDENTIFIER              | WLM                 | SSU CI Alerts                 | Customer Orgunit ID | Alert Identifier                                                                                                                                                                                                                              |                   | Alert Identifier,Alert Score,Best Match ID,Number of Matches,Source System,Check Name,Event Date,View Name,Customer Orgunit ID,Case Identifier,Case Name,Case Orgunit ID                                                                      |
#      | admin                      |         | V_WLM_ALERT_HEADER          | ALERT_KEY                     | WLM                 | SSU CI Alerts                 | Customer Orgunit ID | Alert Key                                                                                                                                                                                                                                     |                   | Alert Identifier,Alert Score,Best Match ID,Number of Matches,Source System,Check Name,Event Date,View Name,Customer Orgunit ID,Case Identifier,Case Name,Case Orgunit ID                                                                      |
#      | admin                      |         | V_WLM_ALERT_HEADER          | CHECK_NAME                    | WLM                 | SSU CI Alerts                 | Customer Orgunit ID | Check Name                                                                                                                                                                                                                                    |                   | Alert Identifier,Alert Score,Best Match ID,Number of Matches,Source System,Check Name,Event Date,View Name,Customer Orgunit ID,Case Identifier,Case Name,Case Orgunit ID                                                                      |
#      | admin                      |         | V_WLM_ALERT_HEADER          | NUMBER_OF_MATCHES             | WLM                 | SSU CI Alerts                 | Customer Orgunit ID | Number Of Matches                                                                                                                                                                                                                             |                   | Alert Identifier,Alert Score,Best Match ID,Number of Matches,Source System,Check Name,Event Date,View Name,Customer Orgunit ID,Case Identifier,Case Name,Case Orgunit ID                                                                      |
#      | admin                      |         | V_WLM_ALERT_HEADER          | ALERT_IDENTIFIER              | WLM                 | SSU CI Alerts                 | Event Date          | Alert Identifier                                                                                                                                                                                                                              |                   | Alert Identifier,Alert Score,Best Match ID,Number of Matches,Source System,Check Name,Event Date,View Name,Customer Orgunit ID,Case Identifier,Case Name,Case Orgunit ID                                                                      |
#      | admin                      |         | V_WLM_ALERT_HEADER          | ALERT_KEY                     | WLM                 | SSU CI Alerts                 | Event Date          | Alert Key                                                                                                                                                                                                                                     |                   | Alert Identifier,Alert Score,Best Match ID,Number of Matches,Source System,Check Name,Event Date,View Name,Customer Orgunit ID,Case Identifier,Case Name,Case Orgunit ID                                                                      |
#      | admin                      |         | V_WLM_ALERT_HEADER          | CHECK_NAME                    | WLM                 | SSU CI Alerts                 | Event Date          | Check Name                                                                                                                                                                                                                                    |                   | Alert Identifier,Alert Score,Best Match ID,Number of Matches,Source System,Check Name,Event Date,View Name,Customer Orgunit ID,Case Identifier,Case Name,Case Orgunit ID                                                                      |
#      | admin                      |         | V_WLM_ALERT_HEADER          | NUMBER_OF_MATCHES             | WLM                 | SSU CI Alerts                 | Event Date          | Number Of Matches                                                                                                                                                                                                                             |                   | Alert Identifier,Alert Score,Best Match ID,Number of Matches,Source System,Check Name,Event Date,View Name,Customer Orgunit ID,Case Identifier,Case Name,Case Orgunit ID                                                                      |

  @18-5
  @Positive
  @Functional
  @ignore
  @NetReveal
  @P2
  Scenario Outline: Verify that user can see saved reports <Reports>
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Command And Control->Report Builder"
    And I click on link with text: "Saved Reports"
    When I provide and submit a search criteria on Report Builder saved reports screen:
      | field   | value |
      | Channel | WLM   |
    Then I assert that I can open following saved reports:
      | <Reports> |
    And I am on Main Menu
    And I log out

  @EBE000320-2287
  @EBE000320-2287UC4
    Examples:
      | User                                      | Reports                                                                                                                       |
      | admin                                     | WLM001,WLM003,WLM005,WLM014,WLM017,WLM101,WLM103,WLM010,WLM019,WLM020,WLM021,WLM022,WLM023,WLM027,WLM029,WLM110,WLM113,WLM018 |
      | TSS L1 Supervisor DK group                | WLM001,WLM003,WLM005,WLM014,WLM017,WLM101,WLM103,WLM010,WLM019,WLM020,WLM021,WLM022,WLM023,WLM027,WLM029,WLM110,WLM113,WLM018 |
      | TSS L2 Supervisor DK group                | WLM001,WLM003,WLM005,WLM014,WLM017,WLM101,WLM103,WLM010,WLM019,WLM020,WLM021,WLM022,WLM023,WLM027,WLM029,WLM110,WLM113,WLM018 |
      | TSS L3 Supervisor DK group                | WLM001,WLM003,WLM005,WLM014,WLM017,WLM101,WLM103,WLM010,WLM019,WLM020,WLM021,WLM022,WLM023,WLM027,WLM029,WLM110,WLM113,WLM018 |
      | WLM Reporting GB group                    | WLM001,WLM003,WLM005,WLM014,WLM017,WLM101,WLM103,WLM010,WLM019,WLM020,WLM021,WLM022,WLM023,WLM027,WLM029,WLM110,WLM113,WLM018 |
      | WLM Reporting Administration Nordea Group | WLM001,WLM003,WLM005,WLM014,WLM017,WLM101,WLM103,WLM010,WLM019,WLM020,WLM021,WLM022,WLM023,WLM027,WLM029,WLM110,WLM113,WLM018 |
      | WLM Reporting Administration Nordic Group | WLM001,WLM003,WLM005,WLM014,WLM017,WLM101,WLM103,WLM010,WLM019,WLM020,WLM021,WLM022,WLM023,WLM027,WLM029,WLM110,WLM113,WLM018 |
      | WLM Investigator Report Group             | WLM001,WLM003,WLM005,WLM014,WLM017,WLM101,WLM103                                                                              |
      | WLM Supervisor Report Group               | WLM010,WLM019,WLM020,WLM021,WLM022,WLM023,WLM027,WLM029,WLM110,WLM113                                                         |
