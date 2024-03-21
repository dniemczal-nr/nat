#mvn clean verify -Dcucumber.filter.tags=@DS01_UI -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspAmlTestsPrereq
@03_monitorAdding

Feature: 03 Testing scenario DS01 - UI actions

  Background:
    Given I open NetReveal Environment

  Scenario Outline: I insert customer monitors to the monitoring list
    When I insert the monitor for the following customer
      | <customerID> | <toTimestamp> | <fromTimestamp> | <orgunit> |

    Examples:
      | customerID           | toTimestamp    | fromTimestamp  | orgunit |
      | PB01_DS01HO_CUST_P01 | 20200531000000 | 20200428000000 | 80026   |
      | PB01_DS01HO_CUST_P02 | 20200531000000 | 20200428000000 | 80026   |

  Scenario Outline: I insert account monitors to the monitoring list
    When I insert the monitor for the following account
      | <accountId> | <toTimestamp> | <fromTimestamp> | <orgunit> |

    Examples:
      | accountId                | toTimestamp    | fromTimestamp  | orgunit |
      | PB01_DS02HO_CUST_P01_ACC | 20200531000000 | 20200428000000 | 80026   |
      | PB01_DS02HO_CUST_P02_ACC | 20200531000000 | 20200428000000 | 80026   |
      | PB01_DS02HO_CUST_N01_ACC | 20200531000000 | 20200428000000 | 80026   |
      | PB01_DS02HO_CUST_N02_ACC | 20200428000000 | 20200229000000 | 80026   |
