#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_07_wlmTfRegression_01_example_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_07_wlmTfRegression_01_example
@ISPT3_branch_FR_IMI_CIB_07_wlmTfRegression_01_example_01
Feature: Generate messages based on xpaths and tempaltes
  #BOILERPLATE
  Background:
    Given I open NetReveal Environment

  Scenario Outline: Generating a message based on explicit xpaths and tempalates
    When I generate message from "<xpaths>" and "<template>" and save it to "<output>"

    Examples:
      | template                               | xpaths                               | output      |
      | testFiles/mxpaths/example/template.txt | testFiles/mxpaths/example/xpaths.txt | output1.txt |

  Scenario Outline: Generating xpaths based on regex and xpath template
    When I read "<xpath>" and "<regex>" and generate the "<xpaths>"
    And I generate message from "<xpaths>" and "<template>" and save it to "<output>"
    And I send the message from file "<output>" for "<orgunit>"
    Then I save the response for containing "<containing>" on queue "<outputQueue>"
    And I save the alert id from the response into a file "<alertIdFile>"

    Examples:
      | xpath                                              | regex                                     | xpaths      | template                               | output      | orgunit                       | containing    | outputQueue                   | alertIdFile |
      | testFiles/mxpaths/example/xpath_regex_template.txt | testFiles/mxpaths/example/xpath_regex.txt | output2.txt | testFiles/mxpaths/example/template.txt | output3.txt | QLTNNF0.DATAGRAM.GWO.ISOBOUI1 | idplaceholder | QLTNNF0.DATAGRAM.GWO.ISOBOUI1 | alertId     |

  Scenario Outline: Sending an MT message using Send test message interface, and validating the results
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Test Message"
    And I change the data source on test message screen to "<data_source>"
    And I read the swift message from file "<swift_message_file>"
    And I enter the swift message to the message text area
    And I submit the test message wlm
    Then I read and remember all of the parsed fields
    Then I verify that the fields expected in the "<fieldsFilename>" are present

    Examples:
      | data_source        | swift_message_file | fieldsFilename      |
      | GenericTransaction | output3.txt        | fieldsMxMessageTest |
