#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_10 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ISPT3_branch_HO_00_sanity
@ISPT3_branch_HO_00_sanity_10
  # not created yet

Feature: 00 Sanity - 10 - Verification of MX message processing in real-time

  Background:
    Given I open NetReveal Environment

  Scenario: Sending an MX message using MQ, and checking the WLM response, verifying Stop descriptor checks are performed
    When I prepare a WLM TF message from path "testFiles/ispt3/sanity/messages_ho/mxMessage_crimea.xml"
    And I send the prepared WLM TF message for IMI CIB on queue "DATAGRAM.TNR.ISOINPUT"
    And I save the WLM TF response on queue "QLTNNI0.DATAGRAM.GWO.ISOHOUI1"
    And I save the response to file "testFiles/ispt3/sanity/messages_ho/mxMessage_crimea.xml.out"
    And I read the alert identifier for the response in file "testFiles/ispt3/sanity/messages_ho/mxMessage_crimea.xml.out"
    And I read the actual checks for the alert identifier from database
    And I assert the actual checks contain "MX previous instructing agent name check against Stop descriptor Crimea ISP"