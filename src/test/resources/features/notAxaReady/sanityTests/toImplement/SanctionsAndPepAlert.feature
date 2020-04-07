#mvn clean verify -Dtags="@Sanctions" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@ignore
#@Sanctions
#@NoWLM
#@P1
Feature: NetReveal sanity tests - Sanctions And PEP Alerts

  Background:
    Given Transactions are loaded via Batch
    And I open NetReveal Environment
    And I log into NetReveal as "admin_at"
    And I am on Main Menu

  Scenario:
    When I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts page:
      | field         | value            |
      | Type/Sub-Type | Sanctions & PEP  |
    And In Matching Alerts Section in Status field type "New" and submit
    And In "Key Actions" section click on a "Assign button"
    And I type "admin lastname" in Name section and press Search button
    And I click element by id: "admin lastname hyperlink ID"
    And I click element by id: "Save button ID"
    Then I assert that  Alert is assigned to "admin lastname"
    When I check at first checkbox next to list type
    And I type mandatory comment in Comment section and submit
    And I change aletr status to Reopen
    And I click element by id: "Whitelist button ID"
    Then I assert that alert status is changed to "Whitelisted"
