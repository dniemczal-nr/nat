@Positive_Scenario @Visa_Regression @CDD_PERIODIC_NEXT_REVIEW_DATE
Feature: Verify CDD Periodic Review alert next review date

  Background:
    Given I open NetReveal Environment

  @Outline_Periodic_Review_Alert @Visa_Smoke
  Scenario: Verify next review date is as expected for different risk score alert
    Given I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired |
      | Ready      | VGSI AMLQ Review | false                 |
    And I update the customer onboarding PDF file with pdf "VBC_AMLQ_GoodPDF_Editable.pdf"
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "Screening and Scoring Completed" on all alerts search page
    And I select the first available alert on My Alerts Page
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus                      | toStatus                      | commentReasonRequired |
      | Screening and Scoring Completed | Screening Alerts Clearing     | false                 |
      | Screening Alerts Clearing       | Onboarding Review in Progress | false                 |
      | Onboarding Review in Progress   | Pending Approval              | false                 |

    When I click on CustomerId link on Alert Details Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    Then I assert that cdd risk is "Low" on Customer detail page
    And I verify that next review date is as expected for given risk score "low" alert on Customer Details Page
    When I adjust the CDD Risk level for Customer with "Discretionary Risk Score Change ( 25 Points)" reason on Customer Details Page
    Then I assert that cdd risk is "Moderate" on Customer detail page
    And I verify that next review date is as expected for given risk score "Moderate" alert on Customer Details Page
    And I adjust the CDD Risk level for Customer with "Discretionary Risk Score Change ( 50 Points)" reason on Customer Details Page
    Then I assert that cdd risk is "High" on Customer detail page
    And I verify that next review date is as expected for given risk score "High" alert on Customer Details Page
    When I deSelect reason "Discretionary Risk Score Change ( 50 Points)" selected for adjustment of CDD Risk level for Customer on Customer Details Page
    Then I assert that cdd risk is "Moderate" on Customer detail page
    And I verify that next review date is as expected for given risk score "Moderate" alert on Customer Details Page
    And I navigate to "Summary" tab on Customer Details Page
    And I verify that no risk level alert is generated for the customer on Customer Details Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    When I deSelect reason "Discretionary Risk Score Change ( 25 Points)" selected for adjustment of CDD Risk level for Customer on Customer Details Page
    Then I assert that cdd risk is "Low" on Customer detail page
    And I verify that next review date is as expected for given risk score "low" alert on Customer Details Page
    When I navigate to "Summary" tab on Customer Details Page
    Then I verify that no risk level alert is generated for the customer on Customer Details Page

  Scenario: Verify next review date and risk level is Moderate for Moderate risk country
      Given I open NetReveal Environment
      And I log into NetReveal as "test_b2bc_cdd_m_02"
      And I am on Main Menu
      And I open menu item: "Group Work->B2BC Initiate Onboarding"
      And I create cdd onboarding alert
      And I perform the different workflow action on cdd alert details page for the following status transition:
        | fromStatus | toStatus         | commentReasonRequired |
        | Ready      | VGSI AMLQ Review | false                 |
      And I update the customer onboarding PDF file with pdf "VBC_AMLQ_PDF_Moderate_Score.pdf"
      And I perform the pdf upload action on cdd alert details page for the following status transition:
      And I am on Main Menu
      And I open menu item: "Group Work->All Alerts"
      And I am searching for all alerts created today
      And I clear filters from Matching Alerts table on All Alerts Page
      And I filter the results by "Alert Identifier" column with "" value
      And I wait for the alert until status become "Screening and Scoring Completed" on all alerts search page
      And I select the first available alert on My Alerts Page
      When I click on CustomerId link on Alert Details Page
      And I navigate to "CDD Risk" tab on Customer Details Page
      Then I assert that cdd risk is "Moderate" on Customer detail page
      And I verify that next review date is as expected for given risk score "Moderate" alert on Customer Details Page
      And I adjust the CDD Risk level for Customer with "Discretionary Risk Score Change ( 25 Points)" reason on Customer Details Page
      Then I assert that cdd risk is "Moderate" on Customer detail page
      And I verify that next review date is as expected for given risk score "Moderate" alert on Customer Details Page

  Scenario: Verify next review date and risk level is high for high risk country
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired |
      | Ready      | VGSI AMLQ Review | false                 |
    And I update the customer onboarding PDF file with pdf "VBC_AMLQ_PDF_High_Score.pdf"
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "Screening and Scoring Completed" on all alerts search page
    And I select the first available alert on My Alerts Page
    When I click on CustomerId link on Alert Details Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    Then I assert that cdd risk is "High" on Customer detail page
    And I verify that next review date is as expected for given risk score "High" alert on Customer Details Page
    And I adjust the CDD Risk level for Customer with "Discretionary Risk Score Change ( 50 Points)" reason on Customer Details Page
    Then I assert that cdd risk is "High" on Customer detail page
    And I verify that next review date is as expected for given risk score "High" alert on Customer Details Page
