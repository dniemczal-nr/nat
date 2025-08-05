#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_AML" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_AML
@Metro_AML
  # Grouping tickets
@MBv9-886
@MBv9-1144
@MBv9-1366
  # Regression AML tickets
@MBv9-932
@MBV9-1148
@MBv9-1371

Feature: Regression testing AML

  @Metro_AML_CheckIfConfIsAccessible
  Scenario Outline: Check if AML configuration is accessible
    When I open NetReveal Environment
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
    And I wait here for: "5" seconds
    Then I assert that Configuration in Status Entering Production is not present on AML Scenario Manager Page
    When I click on the Configuration in Production on AML Scenario Manager Page
    Then I assert that error message is not displayed on AML Scenario Manager Page
    And I see page with title: "Configuration"
    And I logout

    Examples:
      | user  |
      | admin |
