#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa293 -Dcucumber.filter.tags=@snb_apps_93_RT

@snb_apps_93
@snb_apps_93_1.1.0
@snb_apps_93_1.3.0
@snb_apps_93_1.2.0
@001_send_test_messages
@snb_apps_93_001
@mxmessage_testdata

Feature: 001 Send test messages from test-message.xml and check if HIT as expected

  Scenario Outline: A test to check if RT messages sent from file: "<file>" are properly processed to generate alerts
    When I prepare a raw WLM TF messages from SVN file "test-message.xml"
    And I clear the message queue "SNB.FROM.NETREVEAL.1"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save the responses to file "testFiles/MxMessages/sanity/messages/001sanitymxMessage.xml.out"
    And I read the checks from the response file and confirm HIT for first <value> tags "testFiles/MxMessages/sanity/messages/001sanitymxMessage.xml.out"


    Examples:
      | file             |
      | test-message.xml |