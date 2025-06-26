#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_10 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@mxmessage_sanity
@snb_apps_93_001

Feature: 00 Sanity - 10 - Verification of MX message processing in real-time

  Background:
    Given I open NetReveal Environment

  Scenario: Sending an MX message using MQ, and checking the WLM response
#    When I prepare a raw WLM TF message from path "testFiles/MxMessages/SSSMP1VUIO-739_Pain001.xml"
    When I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-739_Pain001.xml"
    And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I save the response to file "testFiles/MxMessages/sanity/messages/mxMessage.xml.out"
#    And I read the checks from the response file and confirm APPROVED for first <value> tags "testFiles/MxMessages/sanity/messages/mxMessage.xml.out"
    And I read the checks from the response file and confirm APPROVED for second <value> tags "testFiles/MxMessages/sanity/messages/mxMessage.xml.out"