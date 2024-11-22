#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_AML" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_AML
  # Grouping tickets
@MBv9-886
@MBv9-1144
  # Regression AML tickets
@MBv9-932
@MBV9-1148

Feature: Regression testing AML

  Background:
    Given I open NetReveal Environment

    Scenario: Verify if there is at least one SMBD Detection
      Then I assert that there is at least one SMBD detection