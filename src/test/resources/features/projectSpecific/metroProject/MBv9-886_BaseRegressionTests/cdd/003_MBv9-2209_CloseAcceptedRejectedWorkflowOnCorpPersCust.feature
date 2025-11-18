#mvn clean verify -Dcucumber.filter.tags="@MBv9-2209" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@MetroLinkedToBaseRegression
#@MetroLinkedToBaseRegression_CDD
  # Main tickets
@MBv9-2193
  # Subtask - inspiration for scenario
  # NOTE: In the original ticket, workflows are performed by API. In this test, there are performed from UI.
  # Rebuilding this feature to do it by API marked as TODO task.
@MBv9-2209

  # DB steps commented until connection with Adminervo prepared

Feature: CDD Alert Adjudication

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Sending message
    When I am changing customer id in xml message for incrementing one in file "<fileName>"
    And I send xml RT messages via REST API from file "<fileName>" and store Response Info

    Examples:
      | fileName               |
      | Customer_MBv9-2209.txt |

#  Scenario Outline: Checking Metro Cdd Adjudication table
#    Then I assert that entry with given custId "<baseCustId>" from file "<fileName>", metroMessageId "<messageId>" and sentFlag "<sentFlag>" appeared in MetroCddAdjudication table
#
#    Examples:
#      | baseCustId  | fileName               | messageId | sentFlag |
#      | TA_RTA_CA_P | Customer_MBv9-2209.txt | 2209001   | N        |
#      | TA_RTR_CA_P | Customer_MBv9-2209.txt | 2209002   | N        |
#      | TA_RTR_CR_P | Customer_MBv9-2209.txt | 2209003   | N        |
#      | TA_RTA_CR_P | Customer_MBv9-2209.txt | 2209004   | N        |
#      | TA_RTA_CA_C | Customer_MBv9-2209.txt | 2209005   | N        |
#      | TA_RTR_CA_C | Customer_MBv9-2209.txt | 2209006   | N        |
#      | TA_RTR_CR_C | Customer_MBv9-2209.txt | 2209007   | N        |
#      | TA_RTA_CR_C | Customer_MBv9-2209.txt | 2209008   | N        |

  Scenario Outline: Performing workflows: Recommend To ... and Close on Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    # Customer -> Alert navigation
    And I open menu item: "Back Office->Subject->Customers"
    And I am searching for customer with id "<custId>" and increment number from file "<fileName>" on Customers Page
    And I select the first available Customer on Customers Page
    And I filter results by "Alert Identifier" column with "CDDRT" value
    And I click link with title: "Alert Identifier"
    Then I see page with title: "CDD - Customer Acceptance Alert"
    # Alert key actions: Recommend to ...
    When I select key action "Assign to me" on CDD Alert Details Page
    Then I assert that Alert status is exactly "Under Investigation" on Alert Details Page
    And I select key action "<recommendKeyAction>" on CDD Alert Details Page
    And I enter value: "TA <recommendKeyAction> test" to text field: "COMMENT"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I assert that Alert status is exactly "<recommendKeyAction>" on Alert Details Page
    # Alert key actions: Close
    When I select key action "<closeKeyAction>" on CDD Alert Details Page
    And I enter value: "TA <closeKeyAction> test" to text field: "COMMENT"
    And I click radio button with label: "Stay on this alert"
    And I click button with label: "Save"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I assert that Alert status is exactly "<closeStatus>" on Alert Details Page
    And I logout

    Examples:
      | user  | custId      | fileName               | recommendKeyAction  | closeKeyAction | closeStatus       |
      | admin | TA_RTA_CA_P | Customer_MBv9-2209.txt | Recommend to Accept | Close Accept   | Closed - Accepted |
      | admin | TA_RTR_CA_P | Customer_MBv9-2209.txt | Recommend to Reject | Close Reject   | Closed - Rejected |
      | admin | TA_RTA_CR_P | Customer_MBv9-2209.txt | Recommend to Accept | Close Accept   | Closed - Accepted |
      | admin | TA_RTR_CR_P | Customer_MBv9-2209.txt | Recommend to Reject | Close Reject   | Closed - Rejected |
      | admin | TA_RTA_CA_C | Customer_MBv9-2209.txt | Recommend to Accept | Close Accept   | Closed - Accepted |
      | admin | TA_RTR_CA_C | Customer_MBv9-2209.txt | Recommend to Reject | Close Reject   | Closed - Rejected |
      | admin | TA_RTR_CR_C | Customer_MBv9-2209.txt | Recommend to Reject | Close Reject   | Closed - Rejected |
      | admin | TA_RTA_CR_C | Customer_MBv9-2209.txt | Recommend to Accept | Close Accept   | Closed - Accepted |

#  Scenario Outline: Checking Metro Cdd Adjudication table
#    Then I assert that entry with given custId "<baseCustId>" from file "<fileName>", metroMessageId "<messageId>" and sentFlag "<sentFlag>" appeared in MetroCddAdjudication table
#
#    Examples:
#      | baseCustId  | fileName               | messageId | sentFlag |
#      | TA_RTA_CA_P | Customer_MBv9-2209.txt | 2209001   | Y        |
#      | TA_RTR_CA_P | Customer_MBv9-2209.txt | 2209002   | Y        |
#      | TA_RTR_CR_P | Customer_MBv9-2209.txt | 2209003   | Y        |
#      | TA_RTA_CR_P | Customer_MBv9-2209.txt | 2209004   | Y        |
#      | TA_RTA_CA_C | Customer_MBv9-2209.txt | 2209005   | Y        |
#      | TA_RTR_CA_C | Customer_MBv9-2209.txt | 2209006   | Y        |
#      | TA_RTR_CR_C | Customer_MBv9-2209.txt | 2209007   | Y        |
#      | TA_RTA_CR_C | Customer_MBv9-2209.txt | 2209008   | Y        |