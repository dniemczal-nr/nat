#mvn clean verify -Dcucumber.filter.tags="@REYL_ODD_WORKFLOW and @REYL_CDD_WORKFLOW and @REYL_WORKFLOW_CDD_02" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_ODD_WORKFLOW
@REYL_CDD_WORKFLOW
@REYL_WORKFLOW_CDD_02

Feature: CDD - 002 - Manual Creation of CDD Alert by User
  TODOS:
  
  Ensure existance of retails and customers iwth relevant links!

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD - 002 - User can manually create a new CDD Alert
    Given I prepare CDD 02 background data with 1 mandate/customer cohort sets
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    Then I am on Create Alert Step 1 screen
    When I provide mandatory fields in Create Alert Step 1:
      | field             | value     |
      | Type/Sub-Type     | CDD-ODD   |
      | Organization Unit | <orgunit> |
    And I continue to Create Alert Step 2
    When I provide mandatory fields in Create Alert Step 2
    And I continue to Create Alert Step 3
    And I search and select a mandate by role "M1" in Create Alert Step 3
    And I select subject with role "C1" in Create Alert Step 4
    And I save the alert
    Then I assert that Alert Details screen is displayed
    And I assert that alert status is "Under Investigation"
    And I assert that selected mandate is linked as Main Customer
    And I assert that for each subject selected "To_Be_Reviewed" is "Y"
    And I assert that "Risk_level_to_consider" field is set from mandate risk level

    Examples:
      | user                               | reason           | orgunit     |
      | admin                              | Money Laundering | Dubai       |
      | admin                              | Other            | Switzerland |
      | cdd_afc_analyst_dubai_user_1       | Money Laundering | Dubai       |
      | cdd_afc_analyst_dubai_user_1       | Other            | Dubai       |
      | cdd_afc_analyst_switzerland_user_1 | Money Laundering | Switzerland |
      | cdd_afc_analyst_switzerland_user_1 | Other            | Switzerland |
      | cdd_afc_manager_dubai_user_1       | Money Laundering | Dubai       |
      | cdd_afc_manager_dubai_user_1       | Other            | Dubai       |
      | cdd_afc_manager_switzerland_user_1 | Money Laundering | Switzerland |
      | cdd_afc_manager_switzerland_user_1 | Other            | Switzerland |
      | cdd_cc_dubai_user_1                | Money Laundering | Dubai       |
      | cdd_cc_dubai_user_1                | Other            | Dubai       |
      | cdd_cc_switzerland_user_1          | Money Laundering | Switzerland |
      | cdd_cc_switzerland_user_1          | Other            | Switzerland |

  Scenario Outline: CDD - 002 - User cannot manually create a new CDD Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I assert that "Create New Alert" button is absent or not clickable

    Examples:
      | user                               |
      | afc_governance_user_1              |
      | cdd_qa_dubai_user_1                |
      | cdd_qa_switzerland_user_1          |
      | wlm_afc_analyst_dubai_user_1       |
      | wlm_afc_analyst_switzerland_user_1 |
      | wlm_afc_manager_dubai_user_1       |
      | wlm_afc_manager_switzerland_user_1 |
      | wlm_cc_dubai_user_1                |
      | wlm_cc_switzerland_user_1          |
      | wlm_hr_dubai_user_1                |
      | wlm_hr_switzerland_user_1          |
      | wlm_procurement_dubai_user_1       |
      | wlm_procurement_switzerland_user_1 |
