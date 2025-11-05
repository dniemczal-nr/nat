#mvn clean verify -Dcucumber.filter.tags="@MetroBaseRegression_CDD" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@MetroBaseRegression
@MetroBaseRegression_DPA
@Metro_DPA
  # Ticket
@MBv9-2249

Feature: DPA configuration testing

  Background:
    Given I open NetReveal Environment

  @MetroBaseRegression_DPA_Validation
  Scenario Outline: Validation query
    When I log into NetReveal as "<test>"
    Examples:
      | test |
      | test |

