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
      | customerID       | toTimestamp    | fromTimestamp  | orgunit |
      | AUTO_DS01HO_P01  | 20200531000000 | 20200428000000 | 80026   |
      | AUTO_DS01HO_P02  | 20200531000000 | 20200428000000 | 80026   |
      | 00037_DS01HO_P01 | 20200531000000 | 20200428000000 | 00037   |
      | 00037_DS01HO_P02 | 20200531000000 | 20200428000000 | 00037   |
      | 80030_DS01HO_P01 | 20200531000000 | 20200428000000 | 80030   |
      | 80030_DS01HO_P02 | 20200531000000 | 20200428000000 | 80030   |
      | 80061_DS01HO_P01 | 20200531000000 | 20200428000000 | 80061   |
      | 80061_DS01HO_P02 | 20200531000000 | 20200428000000 | 80061   |

  Scenario Outline: I insert account monitors to the monitoring list
    When I insert the monitor for the following account
      | <accountId> | <toTimestamp> | <fromTimestamp> | <orgunit> | <accountRefId> |

    Examples:
      | accountId            | toTimestamp    | fromTimestamp  | orgunit | accountRefId          |
      | AUTO_DS02HO_P01_ACC  | 20200531000000 | 20200428000000 | 80026   | AUTO_DS02HO_P01_AREF  |
      | AUTO_DS02HO_P02_ACC  | 20200531000000 | 20200428000000 | 80026   | AUTO_DS02HO_P02_AREF  |
      | AUTO_DS02HO_N01_ACC  | 20200531000000 | 20200428000000 | 80026   | AUTO_DS02HO_N01_AREF  |
      | AUTO_DS02HO_N02_ACC  | 20200428000000 | 20200229000000 | 80026   | AUTO_DS02HO_N02_AREF  |
      | 00037_DS02HO_P01_ACC | 20200531000000 | 20200428000000 | 00037   | 00037_DS02HO_P01_AREF |
      | 00037_DS02HO_P02_ACC | 20200531000000 | 20200428000000 | 00037   | 00037_DS02HO_P02_AREF |
      | 00037_DS02HO_N01_ACC | 20200531000000 | 20200428000000 | 00037   | 00037_DS02HO_N01_AREF |
      | 00037_DS02HO_N02_ACC | 20200428000000 | 20200229000000 | 00037   | 00037_DS02HO_N02_AREF |
      | 80030_DS02HO_P01_ACC | 20200531000000 | 20200428000000 | 80030   | 80030_DS02HO_P01_AREF |
      | 80030_DS02HO_P02_ACC | 20200531000000 | 20200428000000 | 80030   | 80030_DS02HO_P02_AREF |
      | 80030_DS02HO_N01_ACC | 20200531000000 | 20200428000000 | 80030   | 80030_DS02HO_N01_AREF |
      | 80030_DS02HO_N02_ACC | 20200428000000 | 20200229000000 | 80030   | 80030_DS02HO_N02_AREF |
      | 80061_DS02HO_P01_ACC | 20200531000000 | 20200428000000 | 80061   | 80061_DS02HO_P01_AREF |
      | 80061_DS02HO_P02_ACC | 20200531000000 | 20200428000000 | 80061   | 80061_DS02HO_P02_AREF |
      | 80061_DS02HO_N01_ACC | 20200531000000 | 20200428000000 | 80061   | 80061_DS02HO_N01_AREF |
      | 80061_DS02HO_N02_ACC | 20200428000000 | 20200229000000 | 80061   | 80061_DS02HO_N02_AREF |
