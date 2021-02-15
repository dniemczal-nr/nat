#mvn clean verify -Dtags="@SendLocalMessages" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.23 -Dheadless=true

@MqHelper
Feature: MQ Helper

  @SendLocalMessages
  Scenario: Send all messages from local folder
    Then I send all files from "TestFiles/SEPA" path to queue "GPE2FACP.SCT.SCREENING.REQ.QL"

  @SendSingleMessageFromSvn
  Scenario Outline: Send <Message> from SVN
    Given I have file "<Message>" available in SVN
    When I send "<Message>" file from SVN to queue "GPE2FACP.SCT.SCREENING.REQ.QL"

    Examples:
      | Message                      |
      | fraud#L2Pending#1_CN.xml     |
      | fraud#L2Pending#1_DK.xml     |
      | fraud#L2Pending#1_FI.xml     |
      | fraud#L2Pending#1_GB.xml     |
      | fraud#L2Pending#1_NO.xml     |
      | fraud#L2Pending#1_SE.xml     |
      | fraud#L2Pending#2_DK.xml     |
      | fraud#L2Pending#2_FI.xml     |
      | fraud#L2Pending#2_NO.xml     |
      | fraud#L2Pending#2_SE.xml     |
      | fraud#L2Pending#3_DK.xml     |
      | fraud#L2Pending#3_FI.xml     |
      | fraud#L2Pending#3_NO.xml     |
      | fraud#L2Pending#3_SE.xml     |
      | fraud#L3Pending#1_CN.xml     |
      | fraud#L3Pending#1_DK.xml     |
      | fraud#L3Pending#1_FI.xml     |
      | fraud#L3Pending#1_GB.xml     |
      | fraud#L3Pending#1_NO.xml     |
      | fraud#L3Pending#1_SE.xml     |
      | fraud#L3Pending#2_DK.xml     |
      | fraud#L3Pending#2_FI.xml     |
      | fraud#L3Pending#2_NO.xml     |
      | fraud#L3Pending#2_SE.xml     |
      | fraud#L3Pending#3_DK.xml     |
      | fraud#L3Pending#3_FI.xml     |
      | fraud#L3Pending#3_NO.xml     |
      | fraud#L3Pending#3_SE.xml     |
      | sanctions#L2Pending#1_CN.xml |
      | sanctions#L2Pending#1_DK.xml |
      | sanctions#L2Pending#1_FI.xml |
      | sanctions#L2Pending#1_GB.xml |
      | sanctions#L2Pending#1_NO.xml |
      | sanctions#L2Pending#1_SE.xml |
      | sanctions#L2Pending#2_CN.xml |
      | sanctions#L2Pending#2_DK.xml |
      | sanctions#L2Pending#2_FI.xml |
      | sanctions#L2Pending#2_GB.xml |
      | sanctions#L2Pending#2_NO.xml |
      | sanctions#L2Pending#2_SE.xml |
      | sanctions#L2Pending#3_CN.xml |
      | sanctions#L2Pending#3_DK.xml |
      | sanctions#L2Pending#3_FI.xml |
      | sanctions#L2Pending#3_GB.xml |
      | sanctions#L2Pending#3_NO.xml |
      | sanctions#L2Pending#3_SE.xml |
      | sanctions#L3Pending#1_CN.xml |
      | sanctions#L3Pending#1_DK.xml |
      | sanctions#L3Pending#1_FI.xml |
      | sanctions#L3Pending#1_GB.xml |
      | sanctions#L3Pending#1_NO.xml |
      | sanctions#L3Pending#1_SE.xml |
      | sanctions#L3Pending#2_CN.xml |
      | sanctions#L3Pending#2_DK.xml |
      | sanctions#L3Pending#2_FI.xml |
      | sanctions#L3Pending#2_GB.xml |
      | sanctions#L3Pending#2_NO.xml |
      | sanctions#L3Pending#2_SE.xml |
      | sanctions#L3Pending#3_CN.xml |
      | sanctions#L3Pending#3_DK.xml |
      | sanctions#L3Pending#3_FI.xml |
      | sanctions#L3Pending#3_GB.xml |
      | sanctions#L3Pending#3_NO.xml |
      | sanctions#L3Pending#3_SE.xml |