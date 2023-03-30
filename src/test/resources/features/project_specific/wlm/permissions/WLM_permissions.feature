@all
@wlm_batch
@P2
@WLMPermissions
Feature: [WLM_BATCH][P2] WLM Permissions

  Background:
    Given I open environment

@DNBPLATMIG-2883
Scenario: WLM-Employee type/sub-type should be not visible for the user who does not have Employee group permission
Then I am on login page
When I log into application by login: "wlm_no_batch" and password: "Password1"
Then I select menu option: "Group Work->All Alerts" to call screen
And I select View with name: "Watch List Manager"
And I click button with label: "Clear"
And I see following values in dropdown field
| VALUE                        | DROPDOWN FIELD NAME |
| WLM - Filtering Transactions | DOMAIN_ID           |
| WLM - Sanctions & PEP        | DOMAIN_ID           |
And I logout from application
Then I am on login page