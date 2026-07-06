@Positive_Scenario @Visa_Regression @CDD_ONBOARDING_SCREENS @Visa_Workflows
#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=visa_qa7 -Dcucumber.filter.tags=@CDD_ONBOARDING_SCREENS -Dheadless=false
Feature: Verify CDD onboarding screens

  Background:
    Given I open NetReveal Environment

#  @Outline_Cdd_Screens
#  Scenario Outline: <jiraID> A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    Then I assert that menu item: "<page>" "<isItemAvailable>" available
#    When I open menu item: "<page>" - step "<isStepActive>" active
#    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active
#    Examples:
#      | jiraID    | user               | page                                 | title                    | isItemAvailable | isStepActive |
#      | VSAML-4488| test_b2bc_cdd_m_02 | Group Work->B2BC Initiate Onboarding | B2BC Initiate Onboarding | is              | is           |
#      | VSAML-4488| test_b2bc_cdd_a_01 | Group Work->B2BC Initiate Onboarding | B2BC Initiate Onboarding | is              | is           |
#
#  Scenario: VSAML-4489 Verify B2BC CDD Analyst is able to creates B2BC Onboarding alert
#    When I log into NetReveal as "test_b2bc_cdd_a_02"
#    And I am on Main Menu
#    And I open menu item: "Group Work->B2BC Initiate Onboarding"
#    And I create cdd onboarding alert
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I search alert by stored Alert ID on allAlerts page
#    Then I verify alert appears with correct Org Unit, Domain, Status
#      | OrganizationUnit | B2BC                           |
#      | TypeSubType      | CDD - Customer Acceptance B2BC |
#      | Status           | Ready                          |

  Scenario: Validate multiple PDF upload restrictions <VSAML-4491 , VSAML -4496 >
    When I log into NetReveal as "test_b2bc_cdd_a_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I perform the different workflow action on cdd alert details page for the following status transition:
      | fromStatus | toStatus         | commentReasonRequired |
      | Ready      | VGSI AMLQ Review | false                 |
    And I perform the multiple pdf upload action on cdd alert details page
    Then I Verify the errorMessage on uploading multiple files
    And  I update the customer onboarding PDF file
    And I perform the pdf upload action on cdd alert details page
    And I click on cancel button on AMLQ upload
    Then I Verify alert status is not changed
    And  I update the customer onboarding PDF file
    And I perform the pdf upload action on cdd alert details page for the following status transition:
    And I logout
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter the results by "Alert Identifier" column with "" value
    And I wait for the alert until status become "Screening and Scoring Completed" on all alerts search page
    And I click a alert on allalert page
    And I verify add note button is available on cdd alert details page
    And I click on add note button and add a note on cdd alert details page
    Then I assert that new Note is created on Alert Details Page
    And I click on CustomerId link on Alert Details Page
    And I navigate to "AMLQ PDF Uploads" tab on Customer Details Page
    And I clicks on the PDF download link
    Then I verify AMLQ PDF file is downloaded successfully
    When I click on Preview button for the first disclosure in the list
    Then I Validate that report pdf is downloaded successfully

