#mvn clean verify -Dtags="@login_b" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Sanity_PNC
@login_b
  Feature:

    Background:
      Given I open NetReveal Environment


    Scenario Outline:
      Given I log into NetReveal as "<user>"
      When I am on Main Menu
      Then I am logging out

    Examples:
      | user                          |
      | admin                         |
#      | motorinvestigator                      |
#      | motorsupervisor               |
#      | motorinvestigator                      |
#      | dgig                          |
#      | int                           |
