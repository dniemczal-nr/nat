#mvn clean verify -Dtags="@DisclosureHelper" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dheadless=true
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
      | Message                                     |
      | Test-pacs.008-I#LostEmails#L2Pending#1.xml  |
      | Test-pacs.008-I#LostEmails#L2Pending#2.xml  |
      | Test-pacs.008-I#LostEmails#L2Pending#3.xml  |
      | Test-pacs.008-I#LostEmails#L2Pending#4.xml  |
      | Test-pacs.008-I#LostEmails#L2Released#1.xml |
      | Test-pacs.008-I#LostEmails#L3Pending#1.xml  |
      | Test-pacs.008-I#LostEmails#L3Pending#2.xml  |
      | Test-pacs.008-I#LostEmails#L3Pending#3.xml  |
      | Test-pacs.008-I#LostEmails#L3Pending#4.xml  |