#mvn clean verify -Dcucumber.filter.tags="@MBv9-84_RecreateMetroV7Rules" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MBv9-84_RecreateMetroV7Rules

Feature: Recreate Metro v7 WLM TF rules in Version 9

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NetReveal login and logout test for user: "<user>"
    When I get entity id of locked associated party on Associated Party Details Page

    Examples:
      | user  |
      | admin |