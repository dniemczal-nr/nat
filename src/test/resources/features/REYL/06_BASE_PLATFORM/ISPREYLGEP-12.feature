#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-12 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# [Base Platform] Create org units, https://netreveal.atlassian.net/browse/ISPREYLGEP-12
@ISPREYLGEP-12
@REYL_BASE_PLATFORM
Feature: Test the organisation units configuration

  Background:
    Given I open NetReveal Environment

  @TC-051
  Scenario: Orgunit verification
    Then I verify the org units contain
      | OrgUnit Code | Org Unit name     |
      | 11           | Switzerland       |
      | 44           | Dubai             |
      | 22           | HR Swiss          |
      | 55           | HR Dubai          |
      | 33           | Procurement Swiss |
      | 66           | Procurement Dubai |

  @TC-052
  Scenario: I verify the org unit hierarchy
    When I read the org unit hierarchy
    Then I verify the org unit hierarchy contains
      | parent code | parent name       | child code | child name        |
      | GRO         | Group             | SHA        | Shared            |
      | GRO         | Group             | 11         | Switzerland       |
      | GRO         | Group             | 55         | HR Dubai          |
      | GRO         | Group             | 33         | Procurement Swiss |
      | GRO         | Group             | 66         | Procurement Dubai |
      | GRO         | Group             | 44         | Dubai             |
      | GRO         | Group             | 22         | HR Swiss          |
      | 11          | Switzerland       | SHA        | Shared            |
      | 55          | HR Dubai          | SHA        | Shared            |
      | 33          | Procurement Swiss | SHA        | Shared            |
      | 66          | Procurement Dubai | SHA        | Shared            |
      | 44          | Dubai             | SHA        | Shared            |
      | 22          | HR Swiss          | SHA        | Shared            | 
  