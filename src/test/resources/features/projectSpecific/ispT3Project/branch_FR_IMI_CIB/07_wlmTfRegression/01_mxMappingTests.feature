#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_07_wlmTfRegression_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_07_wlmTfRegression
@ISPT3_branch_FR_IMI_CIB_07_wlmTfRegression_01
Feature: Testing the mx mapping

  Background:
    Given I open NetReveal Environment

  @ignore
  Scenario Outline: Generating a message based on explicit xpaths and tempalates
    When I generate message from "<xpaths>" and "<template>" and save it to "<output>"

    Examples:
      | template                           | xpaths                           | output                             |
#      | testFiles/mxpaths/pacs004/template | testFiles/mxpaths/pacs004/xpaths | testFiles/mxpaths/pacs004/message1 |
#      | testFiles/mxpaths/pacs008/template | testFiles/mxpaths/pacs008/xpaths | testFiles/mxpaths/pacs008/message1 |
#      | testFiles/mxpaths/pacs009/template | testFiles/mxpaths/pacs009/xpaths | testFiles/mxpaths/pacs009/message1 |
#      | testFiles/mxpaths/pacs010/template | testFiles/mxpaths/pacs010/xpaths | testFiles/mxpaths/pacs010/message1 |
#      | testFiles/mxpaths/camt054/template | testFiles/mxpaths/camt054/xpaths | testFiles/mxpaths/camt054/message1 |
      | testFiles/mxpaths/camt027/template | testFiles/mxpaths/camt027/xpaths | testFiles/mxpaths/camt027/message1 |
#      | testFiles/mxpaths/camt057/template | testFiles/mxpaths/camt057/xpaths | testFiles/mxpaths/camt057/message1 |
#      | testFiles/mxpaths/camt998/template | testFiles/mxpaths/camt998/xpaths | testFiles/mxpaths/camt998/message1 |
#      | testFiles/mxpaths/pain001/template | testFiles/mxpaths/pain001/xpaths | testFiles/mxpaths/pain001/message1 |
#      | testFiles/mxpaths/head001/template | testFiles/mxpaths/head001/xpaths | testFiles/mxpaths/head001/message1 |
#      | testFiles/mxpaths/camt107/template | testFiles/mxpaths/camt107/xpaths | testFiles/mxpaths/camt107/message1 |
#      | testFiles/mxpaths/pacs003/template | testFiles/mxpaths/pacs003/xpaths | testFiles/mxpaths/pacs003/message1 |
#      | testFiles/mxpaths/pain008/template | testFiles/mxpaths/pain008/xpaths | testFiles/mxpaths/pain008/message1 |
#      | testFiles/mxpaths/camt056/template | testFiles/mxpaths/camt056/xpaths | testFiles/mxpaths/camt056/message1 |
#      | testFiles/mxpaths/camt105/template | testFiles/mxpaths/camt105/xpaths | testFiles/mxpaths/camt105/message1 |
#      | testFiles/mxpaths/camt106/template | testFiles/mxpaths/camt106/xpaths | testFiles/mxpaths/camt106/message1 |

  @ignore
  Scenario Outline: Generating xpaths based on regex and xpath template
    When I read "<xpath>" and "<regex>" and generate the "<xpaths>"
    And I generate message from "<xpaths>" and "<template>" and save it to "<output>"

    Examples:
      | xpath                                        | regex                                   | xpaths                                    | template                           | output                             |
      | testFiles/mxpaths/pacs004/regexXpathTemplate | testFiles/mxpaths/pacs004/regexTemplate | testFiles/mxpaths/pacs004/xpathsFromRegex | testFiles/mxpaths/pacs004/template | testFiles/mxpaths/pacs004/message2 |
      | testFiles/mxpaths/pacs008/regexXpathTemplate | testFiles/mxpaths/pacs008/regexTemplate | testFiles/mxpaths/pacs008/xpathsFromRegex | testFiles/mxpaths/pacs008/template | testFiles/mxpaths/pacs008/message2 |
      | testFiles/mxpaths/pacs009/regexXpathTemplate | testFiles/mxpaths/pacs009/regexTemplate | testFiles/mxpaths/pacs009/xpathsFromRegex | testFiles/mxpaths/pacs009/template | testFiles/mxpaths/pacs009/message2 |
      | testFiles/mxpaths/pacs010/regexXpathTemplate | testFiles/mxpaths/pacs010/regexTemplate | testFiles/mxpaths/pacs010/xpathsFromRegex | testFiles/mxpaths/pacs010/template | testFiles/mxpaths/pacs010/message2 |
      | testFiles/mxpaths/camt054/regexXpathTemplate | testFiles/mxpaths/camt054/regexTemplate | testFiles/mxpaths/camt054/xpathsFromRegex | testFiles/mxpaths/camt054/template | testFiles/mxpaths/camt054/message2 |
      | testFiles/mxpaths/camt027/regexXpathTemplate | testFiles/mxpaths/camt027/regexTemplate | testFiles/mxpaths/camt027/xpathsFromRegex | testFiles/mxpaths/camt027/template | testFiles/mxpaths/camt027/message2 |
      | testFiles/mxpaths/camt057/regexXpathTemplate | testFiles/mxpaths/camt057/regexTemplate | testFiles/mxpaths/camt057/xpathsFromRegex | testFiles/mxpaths/camt057/template | testFiles/mxpaths/camt057/message2 |
      | testFiles/mxpaths/pain001/regexXpathTemplate | testFiles/mxpaths/pain001/regexTemplate | testFiles/mxpaths/pain001/xpathsFromRegex | testFiles/mxpaths/pain001/template | testFiles/mxpaths/pain001/message2 |
      | testFiles/mxpaths/head001/regexXpathTemplate | testFiles/mxpaths/head001/regexTemplate | testFiles/mxpaths/head001/xpathsFromRegex | testFiles/mxpaths/head001/template | testFiles/mxpaths/head001/message2 |
      | testFiles/mxpaths/camt107/regexXpathTemplate | testFiles/mxpaths/camt107/regexTemplate | testFiles/mxpaths/camt107/xpathsFromRegex | testFiles/mxpaths/camt107/template | testFiles/mxpaths/camt107/message2 |
      | testFiles/mxpaths/pacs003/regexXpathTemplate | testFiles/mxpaths/pacs003/regexTemplate | testFiles/mxpaths/pacs003/xpathsFromRegex | testFiles/mxpaths/pacs003/template | testFiles/mxpaths/pacs003/message2 |
      | testFiles/mxpaths/pain008/regexXpathTemplate | testFiles/mxpaths/pain008/regexTemplate | testFiles/mxpaths/pain008/xpathsFromRegex | testFiles/mxpaths/pain008/template | testFiles/mxpaths/pain008/message2 |
      | testFiles/mxpaths/camt056/regexXpathTemplate | testFiles/mxpaths/camt056/regexTemplate | testFiles/mxpaths/camt056/xpathsFromRegex | testFiles/mxpaths/camt056/template | testFiles/mxpaths/camt056/message2 |
      | testFiles/mxpaths/camt105/regexXpathTemplate | testFiles/mxpaths/camt105/regexTemplate | testFiles/mxpaths/camt105/xpathsFromRegex | testFiles/mxpaths/camt105/template | testFiles/mxpaths/camt105/message2 |
      | testFiles/mxpaths/camt106/regexXpathTemplate | testFiles/mxpaths/camt106/regexTemplate | testFiles/mxpaths/camt106/xpathsFromRegex | testFiles/mxpaths/camt106/template | testFiles/mxpaths/camt106/message2 |

  @ignore
  Scenario Outline: Sending an MX message using Send test message interface, and validating the results
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Test Message"
    And I change the data source on test message screen to "GenericTransaction"
    And I read the swift message from file "<swift_message_file>"
    And I enter the swift message to the message text area
    And I submit the test message wlm
    Then I read and remember all of the parsed fields
    Then I verify that the fields expected in the "<fieldsFilename>" are present

    Examples:
      | swift_message_file                 | fieldsFilename                                 |
      | testFiles/mxpaths/pacs004/message1 | testFiles/mxpaths/pacs004/fieldsMxMessageTest1 |
      | testFiles/mxpaths/pacs004/message2 | testFiles/mxpaths/pacs004/fieldsMxMessageTest2 |
      | testFiles/mxpaths/pacs008/message1 | testFiles/mxpaths/pacs008/fieldsMxMessageTest1 |
      | testFiles/mxpaths/pacs008/message2 | testFiles/mxpaths/pacs008/fieldsMxMessageTest2 |
      | testFiles/mxpaths/pacs009/message1 | testFiles/mxpaths/pacs009/fieldsMxMessageTest1 |
      | testFiles/mxpaths/pacs009/message2 | testFiles/mxpaths/pacs009/fieldsMxMessageTest2 |
      | testFiles/mxpaths/pacs010/message1 | testFiles/mxpaths/pacs010/fieldsMxMessageTest1 |
      | testFiles/mxpaths/pacs010/message2 | testFiles/mxpaths/pacs010/fieldsMxMessageTest2 |
      | testFiles/mxpaths/camt054/message1 | testFiles/mxpaths/camt054/fieldsMxMessageTest1 |
      | testFiles/mxpaths/camt054/message2 | testFiles/mxpaths/camt054/fieldsMxMessageTest2 |
      | testFiles/mxpaths/camt027/message1 | testFiles/mxpaths/camt027/fieldsMxMessageTest1 |
      | testFiles/mxpaths/camt027/message2 | testFiles/mxpaths/camt027/fieldsMxMessageTest2 |
      | testFiles/mxpaths/camt057/message1 | testFiles/mxpaths/camt057/fieldsMxMessageTest1 |
      | testFiles/mxpaths/camt057/message2 | testFiles/mxpaths/camt057/fieldsMxMessageTest2 |
      | testFiles/mxpaths/camt998/message1 | testFiles/mxpaths/camt998/fieldsMxMessageTest1 |
      | testFiles/mxpaths/pain001/message1 | testFiles/mxpaths/pain001/fieldsMxMessageTest1 |
      | testFiles/mxpaths/pain001/message2 | testFiles/mxpaths/pain001/fieldsMxMessageTest2 |
      | testFiles/mxpaths/head001/message1 | testFiles/mxpaths/head001/fieldsMxMessageTest1 |
      | testFiles/mxpaths/head001/message2 | testFiles/mxpaths/head001/fieldsMxMessageTest2 |
      | testFiles/mxpaths/camt107/message1 | testFiles/mxpaths/camt107/fieldsMxMessageTest1 |
      | testFiles/mxpaths/camt107/message2 | testFiles/mxpaths/camt107/fieldsMxMessageTest2 |
      | testFiles/mxpaths/pacs003/message1 | testFiles/mxpaths/pacs003/fieldsMxMessageTest1 |
      | testFiles/mxpaths/pacs003/message2 | testFiles/mxpaths/pacs003/fieldsMxMessageTest2 |
      | testFiles/mxpaths/pain008/message1 | testFiles/mxpaths/pain008/fieldsMxMessageTest1 |
      | testFiles/mxpaths/pain008/message2 | testFiles/mxpaths/pain008/fieldsMxMessageTest2 |
      | testFiles/mxpaths/camt056/message1 | testFiles/mxpaths/camt056/fieldsMxMessageTest1 |
      | testFiles/mxpaths/camt056/message2 | testFiles/mxpaths/camt056/fieldsMxMessageTest2 |
      | testFiles/mxpaths/camt105/message1 | testFiles/mxpaths/camt105/fieldsMxMessageTest1 |
      | testFiles/mxpaths/camt105/message2 | testFiles/mxpaths/camt105/fieldsMxMessageTest2 |
      | testFiles/mxpaths/camt106/message1 | testFiles/mxpaths/camt106/fieldsMxMessageTest1 |
      | testFiles/mxpaths/camt106/message2 | testFiles/mxpaths/camt106/fieldsMxMessageTest2 |
  @ignore
  @GenerateInitialTestData
  Scenario Outline: Sending all of the MX messages and outputting the parsed fields for initial review
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Test Message"
    And I change the data source on test message screen to "GenericTransaction"
    And I read the swift message from file "<swift_message_file>"
    And I enter the swift message to the message text area
    And I submit the test message wlm
    Then I read and print all of the parsed fields

    Examples:
      | swift_message_file                       |
      | testFiles/mxpaths/camt027/message2_1.xml |
      | testFiles/mxpaths/camt027/message2_2.xml |
      | testFiles/mxpaths/camt027/message2_3.xml |
      | testFiles/mxpaths/camt027/message2_4.xml |
      | testFiles/mxpaths/camt054/message2_1.xml |
      | testFiles/mxpaths/camt054/message2_2.xml |
      | testFiles/mxpaths/camt056/message2_1.xml |
      | testFiles/mxpaths/camt056/message2_2.xml |
      | testFiles/mxpaths/camt057/message2_1.xml |
      | testFiles/mxpaths/camt057/message2_2.xml |
      | testFiles/mxpaths/camt105/message2_1.xml |
      | testFiles/mxpaths/camt105/message2_2.xml |
      | testFiles/mxpaths/camt105/message2_3.xml |
      | testFiles/mxpaths/camt106/message2_1.xml |
      | testFiles/mxpaths/camt106/message2_2.xml |
      | testFiles/mxpaths/camt106/message2_3.xml |
      | testFiles/mxpaths/camt107/message2_1.xml |
      | testFiles/mxpaths/camt998/message2_1.xml |
      | testFiles/mxpaths/head001/message2_1.xml |
      | testFiles/mxpaths/head001/message2_2.xml |
      | testFiles/mxpaths/pacs003/message2_1.xml |
      | testFiles/mxpaths/pacs004/message2_1.xml |
      | testFiles/mxpaths/pacs004/message2_2.xml |
      | testFiles/mxpaths/pacs008/message2_1.xml |
      | testFiles/mxpaths/pacs008/message2_2.xml |
      | testFiles/mxpaths/pacs008/message2_3.xml |
      | testFiles/mxpaths/pacs009/message2_1.xml |
      | testFiles/mxpaths/pacs009/message2_2.xml |
      | testFiles/mxpaths/pacs010/message2_1.xml |
      | testFiles/mxpaths/pain001/message2_1.xml |
      | testFiles/mxpaths/pain008/message2_1.xml |
