#mvn clean verify -Dcucumber.filter.tags="@SmokeTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SmokeTest
Feature: 003 - Smoke - Create one Alert each method

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Generate RT JMS Transaction Screening Alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I send xml RT messages via JMS API from file "<file>" and return "<return>" with "<HIT/NOHIT>"

    Examples:
      | users     | file                                                                                         | return                   | HIT/NOHIT |
      | admin     | ./testFiles/realTimeMessages/JMS/swift/swift_msg_MT101_1_HIT.xml                             | BAE.TRXACQACKQUEUE       | HIT       |
      | admin     | ./testFiles/realTimeMessages/JMS/swift-aval/swift-aval_msg_MT101_1_HIT.xml                   | BAE.TRXACQACKQUEUE       | HIT       |
      | admin     | ./testFiles/realTimeMessages/JMS/swift-example/swift-example_msg_MT101_1_HIT.xml             | BAE.TRXSUSPECTACKQUEUE   | HIT       |
      | admin     | ./testFiles/realTimeMessages/JMS/SWIFT-GPP/SWIFT-GPP_msg_MT101_1_HIT.xml                     | BAE.TRXACQACKGPPQUEUE    | HIT       |
      | admin     | ./testFiles/realTimeMessages/JMS/swift-instant-tbsk/swift-instant-tbsk_msg_MT101_1_HIT.xml   | BAE.TRXACQTBSKQUEUE      | HIT       |
      | admin     | ./testFiles/realTimeMessages/JMS/swift-mx-flts-in/swift-mx-flts-in_msg_MX1_HIT.xml           | BAE.TRXACQACKQUEUE       | HIT       |
      | admin     | ./testFiles/realTimeMessages/JMS/swift-mx-flts-out/swift-mx-flts-out_msg_MX1_HIT.xml         | BAE.TRXACQACKQUEUE       | HIT       |
      | admin     | ./testFiles/realTimeMessages/JMS/swift-mx-gpp-in/swift-mx-gpp-in_msg_MX1_HIT.xml             | BAE.TRXSUSPECTACKQUEUE   | HIT       |
#      | admin     | ./testFiles/realTimeMessages/JMS/swift-mx-gpp-out/swift-mx-gpp-out_msg_MX1_HIT.xml           | BAE.TRXSUSPECTACKQUEUE   | HIT       |
#      | admin     | ./testFiles/realTimeMessages/JMS/swift-mx-in/swift-mx-in_msg_MX1_HIT.xml                     | BAE.TRXSUSPECTACKQUEUE   | HIT       |
#      | admin     | ./testFiles/realTimeMessages/JMS/swift-mx-out/swift-mx-out_msg_MX1_HIT.xml                   | BAE.TRXSUSPECTACKQUEUE   | HIT       |
#      | admin     | ./testFiles/realTimeMessages/JMS/SWIFT-SPFS/SWIFT-SPFS_msg_MT101_1_HIT.xml                   | BAE.TRXACQACQSPFSQUEUE   | HIT       |
#
#      | admin     | ./testFiles/realTimeMessages/JMS/swift/swift_msg_MT101_1_NOHIT.xml                           | BAE.TRXACQACKQUEUE       | NOHIT     |
#      | admin     | ./testFiles/realTimeMessages/JMS/swift-aval/swift-aval_msg_MT101_1_NOHIT.xml                 | BAE.TRXACQACKQUEUE       | NOHIT     |
#      | admin     | ./testFiles/realTimeMessages/JMS/swift-example/swift-example_msg_MT101_1_NOHIT.xml           | BAE.TRXSUSPECTACKQUEUE   | NOHIT     |
#      | admin     | ./testFiles/realTimeMessages/JMS/SWIFT-GPP/SWIFT-GPP_msg_MT101_1_NOHIT.xml                   | BAE.TRXACQACKGPPQUEUE    | NOHIT     |
#      | admin     | ./testFiles/realTimeMessages/JMS/swift-instant-tbsk/swift-instant-tbsk_msg_MT101_1_NOHIT.xml | BAE.TRXACQTBSKQUEUE      | NOHIT     |
#      | admin     | ./testFiles/realTimeMessages/JMS/swift-mx-flts-in/swift-mx-flts-in_msg_MX1_NOHIT.xml         | BAE.TRXACQACKQUEUE       | NOHIT     |
#      | admin     | ./testFiles/realTimeMessages/JMS/swift-mx-flts-out/swift-mx-flts-out_msg_MX1_NOHIT.xml       | BAE.TRXACQACKQUEUE       | NOHIT     |
#      | admin     | ./testFiles/realTimeMessages/JMS/swift-mx-gpp-in/swift-mx-gpp-in_msg_MX1_NOHIT.xml           | BAE.TRXSUSPECTACKQUEUE   | NOHIT     |
#      | admin     | ./testFiles/realTimeMessages/JMS/swift-mx-gpp-out/swift-mx-gpp-out_msg_MX1_NOHIT.xml         | BAE.TRXSUSPECTACKQUEUE   | NOHIT     |
#      | admin     | ./testFiles/realTimeMessages/JMS/swift-mx-in/swift-mx-in_msg_MX1_NOHIT.xml                   | BAE.TRXSUSPECTACKQUEUE   | NOHIT     |
#      | admin     | ./testFiles/realTimeMessages/JMS/swift-mx-out/swift-mx-out_msg_MX1_NOHIT.xml                 | BAE.TRXSUSPECTACKQUEUE   | NOHIT     |
#      | admin     | ./testFiles/realTimeMessages/JMS/SWIFT-SPFS/SWIFT-SPFS_msg_MT101_1_NOHIT.xml                 | BAE.TRXACQACQSPFSQUEUE   | NOHIT     |

#      | admin     | ./testFiles/realTimeMessages/JMS/swift_msg_MT_1275.xml                             | BAE.TRXACQACKQUEUE       | HIT       |
#      | admin     | ./testFiles/realTimeMessages/JMS/swift_msg_MT_1275.xml                             | BAE.TRXACQACKQUEUE       | HIT       |
#      | admin     | ./testFiles/realTimeMessages/JMS/swift_msg_MT_1275.xml                             | BAE.TRXACQACKQUEUE       | HIT       |
#      | admin     | ./testFiles/realTimeMessages/JMS/swift_msg_MT_1275.xml                             | BAE.TRXACQACKQUEUE       | HIT       |



#      | admin     | ./testFiles/realTimeMessages/JMS/IDC-49504_prio_code.xml                             | BAE.TRXACQACKQUEUE       | HIT       |


  Scenario Outline: Generate RT Pulsar Transaction Filtering Alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
#    And I send messages via Pulsar from file "./testFiles/realTimeMessages/Pulsar/bae/internal/nr-wlm-GenericTransaction-in/pulsar-swift-example_msg2.xml"
#    And I send messages via Pulsar from file "./testFiles/realTimeMessages/Pulsar/bae/internal/nr-wlm-swift-inst/pulsar-swift-instant-tbsk_msg2.xml"
#    And I send messages via Pulsar from file "./testFiles/realTimeMessages/Pulsar/bae/internal/nr-wlm-swift-mt/pulsar-swift-aval_msg1.txt"

    Examples:
      | users     |
      | admin     |

  Scenario Outline: Generate RT SOAP Transaction Filtering Alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I send messages via SOAP API from file "./testFiles/realTimeMessages/JMS/swift_msg_MT_1275.xml" and return with "HIT"

    Examples:
      | users     |
      | admin     |