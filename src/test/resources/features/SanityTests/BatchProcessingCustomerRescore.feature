#mvn clean verify -Dtags="@Batch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Batch
@NetReveal
@NetRevealSanity
@NoWLM
@P1
@ignore
Feature: NetReveal sanity tests - Batch Processing (Customer rescore)

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu

  Scenario:
    When I open menu item: "Back Office->Subjects->Customers"
    And I choose customer Categoty "Retail"
    And In customer ID I type "*1*" and press Search button
    And In Matching Customers section I click on a customer hyperlink
    And I click on a CDD risk bar
    And In Customer CDD Risk History press Rescore button
    And I Type mandatory comment "comment" and press Submit button
    And Refresh NetReveal application
    Then New score for Customer appears in CDD Risk History


