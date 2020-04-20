#mvn clean verify -Dtags="@RemoveDocumentFromCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@AddDocumentToCase
@Ignore

Feature:  Permissions - 071 - Case - Add Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can add document to case
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"


    Examples:
      | user  |
      | admin |