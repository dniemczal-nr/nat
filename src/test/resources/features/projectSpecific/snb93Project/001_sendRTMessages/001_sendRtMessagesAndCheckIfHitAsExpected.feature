#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@001_send_test_messages -Dheadless=false

@snb_apps_93
@snb_apps_93_1.1.0
@snb_apps_93_1.3.0
@snb_apps_93_1.2.0
@001_send_test_messages
@snb_apps_93_001

Feature: 001 Send test messages from test-message.xml and check if HIT as expected
  
  Scenario: Second clearance the MQ queues used in the tests
    When I clear the message queue "QPMG.OUT.1"
    When I clear the message queue "BESS.OUT.1"
    When I clear the message queue "SNB.FROM.NETREVEAL.1"
    When I clear the message queue "SSS.TO.BTS.INITIAL"
  
  Scenario Outline: A test to check if MX RT messages sent from file: "<file>" are properly processed to generate alerts
    When I prepare a unique WLM TF messages from SVN file "mx_test-message.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/001sanitymxMessage.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/001sanitymxMessage.xml.out"
    
    Examples:
      | file                |
      | mx_test-message.xml |
  
  Scenario Outline: A test to check if BankTrade RT messages sent from file: "<file>" are properly processed to generate alerts
    When I prepare a unique WLM TF messages from SVN file "bt_test-message.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BTS.TO.SSS.REQUEST"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "SSS.TO.BTS.INITIAL"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/001sanitybtMessage.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/001sanitybtMessage.xml.out"
    
    Examples:
      | file                |
      | bt_test-message.xml |