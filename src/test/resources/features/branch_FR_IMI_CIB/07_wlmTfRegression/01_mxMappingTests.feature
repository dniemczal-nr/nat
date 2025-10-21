#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_07_wlmTfRegression_01 -Dbrowser=chrome -Dapplication.environment=QA2 -Dapplication.hostname=ui-lb.qa2.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_07_wlmTfRegression
@ISPT3_branch_FR_IMI_CIB_07_wlmTfRegression_01
Feature: Testing the mx mapping

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Sending an MX message through JMS and verifying parsed fields in generated alert
    When I prepare a WLM TF message from path "testFiles/mxpaths/swift_mx_messages/<swift_message_file>"
    And I send the prepared WLM TF message for IMI CIB on queue "DATAGRAM.TNE.ISOINPUT"
    And I save the WLM TF response on queue "QLTNNF0.DATAGRAM.GWO.ISOBOUI1"
    And I save the response to file "response.xml"
    And I read the alert identifier for the response in file "response.xml"
    And I log in as "admin" and navigate to All alerts page
    And I search for the first remembered alert on All alerts screen and open it
    And I read and remember all of the parsed fields on the alert page
    Then I verify the parsed fields against the expected values for swift message file "<swift_message_file>"

    @ignore
    Examples:
      | swift_message_file |
      | camt027.xml        |
      | head001.xml        |

    Examples:
      | swift_message_file |
      | camt054.xml        |
#      | camt056.xml        |
#      | camt057.xml        |
#      | camt105.xml        |
#      | camt106.xml        |
#      | camt107.xml        |
#      | camt998.xml        |
#      | pacs003.xml        |
#      | pacs004.xml        |
      ## ISSUE ON extended fields
#      | pacs008.xml        |
      ## regulation 847 issues
#      | pacs009.xml        |
      #TODO
#      | pacs010.xml        |
#      | pain001.xml        |
#      | pain008.xml        |
