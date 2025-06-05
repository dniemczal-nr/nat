#mvn clean verify -Dcucumber.filter.tags="@Metro_Detection_AML" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Metro_Detection_AML
@Metro_AML
@MBV9-1640

Feature: Test for AML detection

  # TO DO It doesn't update flags where alert time base is not null - to check
  @AmlDetectionPrerequirements
  Scenario: Set ready_to_output flag to W for last smbd detection
    When I change ready_to_output flag to W for last smbd run

  Scenario Outline: Checking transactions
    # TO DO check query
    Then I assert that there are at least one transaction in file "AmlDetection_<fileName>.csv"

    Examples:
      | fileName |
      | positive |
      | negative |

  Scenario Outline: Checking transactions and detections for SS001 negative (OOTB customer)
    Then I assert that there is proper amount of transactions for SS001 scenario negative for ootb customer "<customerId>"
    And I assert that there are no detections for SS001 scenario negative for ootb customer "<customerId>"

    Examples:
      | customerId       |
      # Commercial Customer with Cheque Debit Count Below Lower Threshold
      | CUST-UNIQ-000085 |
      # Personal Customer with Cash Debit Count Below Lower Threshold
      | CUST-UNIQ-000013 |
      # Personal Customer with Cash Credit Count Below Lower Threshold
      | CUST-UNIQ-000010 |
      # Commercial Customer with Cash Credit Count Below Lower Threshold
      | CUST-UNIQ-000092 |

  Scenario Outline: Checking detections
    Then I check AML detections amount with file "AmlDetection_<fileName>.csv"

    Examples:
      | fileName |
      | positive |
      | negative |

  Scenario: Checking if ready_to_output flag is set for all detections from last smbd run
    Then I assert that ready_to_output flag is set to D or N for all records in last smdb run

  Scenario Outline: Checking alert generation - positive
    Then I assert that alert is generated based on file "<fileName>" with positive cases

    Examples:
      | fileName                  |
      | AmlDetection_positive.csv |

  Scenario: Checking alert generation - negative
    Then I assert that alert is not generated based on file AmlDetection_negative.csv

  Scenario: Checking if alert were generated with correct texts
    Then I assert that aml alerts have correct alert text

    # TO DO: Change logic - set valid_flag to Y
#  Scenario Outline: Checking alert visibility on the UI mechanism
#    When I am getting first aml alert identifier which is not visible on UI
#    And I update first aml alert identifier to be visible on UI
#    And I open NetReveal Environment
#    And I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I change search view to "Generic" on All Alerts Page
#    And I search first AML Alert which was previously not on UI on All Alerts Page
#    And I select the first not locked alert on All Alerts Page
#    And I logout
#
#    Examples:
#      | user  |
#      | admin |
#
#  Scenario Outline: Reverting alert visibility
#    When I update first aml alert identifier to be invisible on UI
#    And I open NetReveal Environment
#    And I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I search first AML Alert which was previously not on UI on All Alerts Page
#    Then I assert that Matching Alerts table is empty on All Alerts Page
#    And I logout
#
#    Examples:
#      | user  |
#      | admin |