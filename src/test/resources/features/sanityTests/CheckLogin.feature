#mvn clean verify -Dcucumber.options="--tags @Sanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@NetReveal
#@NetRevealIsp
#@Sanity
#
#Feature: NetReveal login permission procedure tests per user
#
#  Background:
#    Given I open NetReveal Environment
#
#  @LoginPermissionPerUserISP
#  Scenario: A test for NetReveal Login and Logout
#    When I log into NetReveal as "admin"
#    And I am on Main Menu
#
##    Examples:
##      | user                           |
##      | admin                          |
#      | aml_analyst                    |
#      | aml_officer                    |
#      | aml_governance                 |
#      | reviewer                       |
#      | relationship_manager           |
#      | assistant_relationship_manager |
#      | general_manager                |
#      | aml_governance2                |
#      | group_delegate                 |
#      | quality_assurance              |