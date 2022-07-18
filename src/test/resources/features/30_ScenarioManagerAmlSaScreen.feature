##mvn clean verify -Dtags="@30" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@30
#
#Feature: 30 Scenario Manager AML SA Screen
#
#  Background:
#    Given I open NetReveal Environment
#
#  @30-5
#  @Sanity30-5
#  @AML
#  @EditMode
#  @CopyConfiguration
#  @PromoteToProduction
#  @Permissions
#  @Functional
#  @Positive
#  @EBE000320-1036
#  @EBE000320-1931
#  @EBE000320-1905
#  Scenario: 30-5 Verify that logged user with AML Scenario Manager role can copy scenario, edit and promote it to production
#    When I log into NetReveal as "AML Scenario Manager Role"
#    And I am on Main Menu
#    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
#    And I go to "Production" tab on AML Scenario Manager screen
#    And I select configuration in production on AML Scenario Manager screen
#    Then I assert that "Copy configuration" button is enabled on AML Scenario Manager screen
#    When I copy selected configuration on AML Scenario Manager screen
#    Then I assert that the configuration was copied successfully on AML Scenario Manager screen
#    When I go to "Development" tab on AML Scenario Manager screen
#    And I select latest configuration on AML Scenario Manager screen
#    Then I assert that "Copy configuration" button is enabled on AML Scenario Manager screen
#    When I open latest configuration on AML Scenario Manager screen
#    And I start editing configuration on AML Scenario Manager screen
#    And I finish editing configuration on AML Scenario Manager screen
#    And I go back from editing to configurations screen on AML Scenario Manager screen
#    Then I assert that I successfully promoted the latest configuration to production on AML Scenario Manager screen
#    And I am on Main Menu
#    And I log out
#
#  @30-6
#  @Sanity30-6
#  @AML
#  @DownloadConfiguration
#  @UploadConfiguration
#  @Permissions
#  @Functional
#  @Positive
#  @EBE000320-1931
#  Scenario: 30-6 Verify that logged user with AML Scenario Manager role can download and upload configuration
#    When I log into NetReveal as "AML Scenario Manager Role"
#    And I am on Main Menu
#    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
#    And I go to "Production" tab on AML Scenario Manager screen
#    Then I assert that I can select configuration that is currently in production and I save its name on AML Scenario Manager screen
#    When I download selected configuration on AML Scenario Manager screen
#    Then I assert that the configuration was downloaded successfully on AML Scenario Manager screen
#    When I go to "Development" tab on AML Scenario Manager screen
#    And I upload previously downloaded configuration on AML Scenario Manager screen
#    Then I assert that the configuration was uploaded successfully and I save its new name on AML Scenario Manager screen
#    And I assert that uploaded configuration's status does not contain "Validation error"
#    And I am on Main Menu
#    And I log out
#
#  @30-7
#  @Sanity
#  @Sanity30-7
#  @AML
#  @CreateConfiguration
#  @Permissions
#  @Functional
#  @Positive
#  @EBE000320-1931
#  Scenario: 30-7 Verify that logged user with AML Scenario Manager role can create a new configuration
#    When I log into NetReveal as "AML Scenario Manager Role"
#    And I am on Main Menu
#    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
#    And I go to "Development" tab on AML Scenario Manager screen
#    And I create a new configuration on AML Scenario Manager screen
#    Then I assert that new configuration was created successfully and it is in edit mode on AML Scenario Manager screen
#    When I note down opened configuration name on AML Scenario Manager screen
#    And I finish editing configuration on AML Scenario Manager screen
#    And I go back from editing to configurations screen on AML Scenario Manager screen
#    And I go to "Development" tab on AML Scenario Manager screen
#    Then I assert that created configuration is visible in configurations table on AML Scenario Manager screen
#    And I am on Main Menu
#    And I log out