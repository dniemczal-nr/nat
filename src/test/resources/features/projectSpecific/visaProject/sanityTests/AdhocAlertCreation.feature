#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@DemoFeature

Feature: NetReveal login permission procedure tests per user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NetReveal login and alert creation process for user: "<user>"
    When I perform the complete NetReveal login and alert creation process for user: "<user>" with fields: "<fields:values>"
    Then I use the alert ID

    Examples:
      | user | fields:values                                                              |value    |
      | admin| delta_record_flag:Y,subject_name:Yahya Abu,organization:VPL,subject_type:P |Yahya Abu|





