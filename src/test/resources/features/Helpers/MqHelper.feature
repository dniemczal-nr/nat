#mvn clean verify -Dtags="@DisclosureHelper" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# Feature file to create disclosures in specified statuses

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
      | Message                     |
#      | cplReqestsTestMessage02.xml |
      | 353z-MsgFieldsIN#p4.xml     |