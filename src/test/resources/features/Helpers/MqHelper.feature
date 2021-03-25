#mvn clean verify -Dtags="@SendLocalMessages" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.23 -Dheadless=true
#mvn clean verify -Dtags="@SendLocalMessages" -Dbrowser=edge -Dmaximise=true -Dapplication.hostname=10.222.21.64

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
      | Message                                   |
      | EBE000320-3493#L3ReviewRequested#1_NO.xml |
      | EBE000320-3493#L3ReviewRequested#2_SE.xml |
      | EBE000320-3493#L3ReviewRequested#3_NO.xml |
      | EBE000320-3493#L3ReviewRequested#4_SE.xml |
