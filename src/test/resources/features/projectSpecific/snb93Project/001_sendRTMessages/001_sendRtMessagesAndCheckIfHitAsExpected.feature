#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@001_send_test_messages -Dheadless=false

@snb_apps_93
@001_send_test_messages
@snb_apps_93_001
@smoketesting

Feature: 001 Send test MQ messages and check if HIT as expected
  
  Scenario: Sending a data message using MQ, and checking the WLM response for mx_test-message.xml
    When I prepare a unique WLM TF messages from SVN file "mx_test-message.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for bt_test-message.xml
    When I prepare a unique WLM TF messages from SVN file "bt_test-message.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BTS.TO.SSS.REQUEST"
    And I wait here for: "2" seconds
    And I save WLM TF responses for previously sent messages from queue "SSS.TO.BTS.INITIAL" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
    
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_MONEYGRAM_AML_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_AML_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I save WLM TF responses for previously sent messages from queue "QPMG.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_MONEYGRAM_COMPLIANCE_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_COMPLIANCE_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I save WLM TF responses for previously sent messages from queue "QPMG.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_MONEYGRAM_IN_SNB_2ALERTS_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_IN_SNB_2ALERTS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I save WLM TF responses for previously sent messages from queue "QPMG.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_MONEYGRAM_PAYOPS_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_PAYOPS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I save WLM TF responses for previously sent messages from queue "QPMG.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_MONEYGRAM_SSU_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_SSU_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I save WLM TF responses for previously sent messages from queue "QPMG.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_QUICKPAY_2ALERTS_QUICKPAY-IN-SNB_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_QUICKPAY_2ALERTS_QUICKPAY-IN-SNB_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I save WLM TF responses for previously sent messages from queue "QPMG.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_QUICKPAY_AML_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_QUICKPAY_AML_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I save WLM TF responses for previously sent messages from queue "QPMG.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_QUICKPAY_COMPLIANCE_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_QUICKPAY_COMPLIANCE_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I save WLM TF responses for previously sent messages from queue "QPMG.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_QUICKPAY_IN_SNB_2ALERTS_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_QUICKPAY_IN_SNB_2ALERTS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I save WLM TF responses for previously sent messages from queue "QPMG.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_QUICKPAY_RMT_IN_SNB_2ALERTS_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_QUICKPAY_RMT_IN_SNB_2ALERTS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I save WLM TF responses for previously sent messages from queue "QPMG.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_MONEYGRAM_AML_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_AML_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I save WLM TF responses for previously sent messages from queue "QPMG.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MT_2Alerts_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MT_2Alerts_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I save WLM TF responses for previously sent messages from queue "BESS.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MT_AML_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MT_AML_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I save WLM TF responses for previously sent messages from queue "BESS.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MT_COMPLIANCE_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MT_COMPLIANCE_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I save WLM TF responses for previously sent messages from queue "BESS.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MT_PAYOPS_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MT_PAYOPS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I save WLM TF responses for previously sent messages from queue "BESS.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MT_SSU_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MT_SSU_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I save WLM TF responses for previously sent messages from queue "BESS.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MX_2Alerts_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_2Alerts_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MX_AML_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_AML_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MX_COMPLIANCE_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_COMPLIANCE_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MX_PAYOPS_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_PAYOPS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MX_SSU_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_SSU_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_IN_2ALERTS_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_IN_2ALERTS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I save WLM TF responses for previously sent messages from queue "BESS.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MT_AML_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MT_AML_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I save WLM TF responses for previously sent messages from queue "BESS.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MT_COMPLIANCE_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MT_COMPLIANCE_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I save WLM TF responses for previously sent messages from queue "BESS.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MT_PAYOPS_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MT_PAYOPS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I save WLM TF responses for previously sent messages from queue "BESS.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MT_SSU_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MT_SSU_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I save WLM TF responses for previously sent messages from queue "BESS.OUT.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MX_2Alerts_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MX_2Alerts_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MX_AML_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MX_AML_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MX_COMPLIANCE_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MX_COMPLIANCE_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MX_PAYOPS_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MX_PAYOPS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MX_SSU_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MX_SSU_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save WLM TF responses for previously sent messages from queue "SNB.FROM.NETREVEAL.1" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory
  
  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_BANKTRADE_ALL_DOMAINS_TESTDATA.xml
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_BANKTRADE_ALL_DOMAINS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BTS.TO.SSS.REQUEST"
    And I save WLM TF responses for previously sent messages from queue "SSS.TO.BTS.INITIAL" in memory
    Then I confirm HIT for unique messages Id from stored responses in memory