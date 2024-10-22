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
      | xpath                                              | regex                                     | xpaths      | template                               | output      | orgunit | containing | outputQueue  | alertIdFile |
      | testFiles/mxpaths/example/xpath_regex_template.txt | testFiles/mxpaths/example/xpath_regex.txt | output2.txt | testFiles/mxpaths/example/template.txt | output3.txt | newyork | any        | newyorkQueue | alertId.txt |
    
    
    Scenario Outline: Open alert and verify parsed fields
      When I log into NetReveal as "admin"
      And I read the alert ID from the file "<alertIdFile>"
      And I am on Main Menu
      And I open menu item: "Group Work->All Alerts"
      And I change search view to "Generic" on All Alerts Page
      And I search for the first remembered alert on All alerts screen and open it
      And I read the expected datasources from file "<datasourcesFile>"
      And I read the actual datasources from the alert
      Then I assert that the expected datasources are equal to the actual datasources
      
      Examples: 
        | alertIdFile |
        | alertId.txt |
