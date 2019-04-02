#mvn clean verify -Dtags="@Aml" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Aml
@NetReveal
@NetRevealSanity
@NoWLM
@P1
@ignore
Feature: NetReveal sanity tests - Aml Suspicious Activity Case

  Background:
    Given There is a Case
    And I open NetReveal Environment
    And I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu

  Scenario:
    When I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field         | value                     |
      | Type/Sub-Type | AML - Suspicious Activity |
    And In Matching Cases Section in Status field type "New" and submit
    And In "Key Actions" section click on a "Assign button"
    And I type "admin lastname" in Name section and press Search button
    And I click element by id: "admin lastname hyperlink ID"
    Then I assert that  Case is assigned to "admin lastname"
    When I click element by id: "Existing Minor Group button ID"
    And I enter search criteria and proceed
    Then I assert that case details screen appeared
