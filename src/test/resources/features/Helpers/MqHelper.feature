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
#      | 2682#fraud-match-1-no-pz.xml |
#      | 2682#fraud-match-2-no-pz.xml |
#      | 2682#sanc-match-1-no-pz.xml  |
#      | 2682#sanc-match-2-no-pz.xml  |
#      | 2682#mixed-match-1-no-pz.xml |
#      | 2682#mixed-match-2-no-pz.xml |
      | 2682#mixed-match-3-no-pz.xml |
      | 2682#mixed-match-4-no-pz.xml |