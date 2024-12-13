#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_03_rtinterface_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ISPT3_branch_FR_IMI_CIB_03_rtinterface
@ISPT3_branch_FR_IMI_CIB_03_rtinterface_01

Feature: 03 Rt Interface - 01 - Parsing MT message template

    Background:
        Given I open NetReveal Environment

    Scenario Outline: Sending an MT message using Send test message interface, and validating the results
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Watchlist Manager->Test Message"
        And I change the data source on test message screen to "<data_source>"
        And I read the swift message from file "<swift_message_file>"
        And I enter the swift message to the message text area
        And I submit the test message wlm
        Then I read and remember all of the parsed fields
        And I verify that the expected fields are present
            | <fields> | 

        Examples:
            | data_source | swift_message_file                             | fields                                            |
            | SWIFT       | testFiles/ispt3/swift/mt/MT103_50name_dirO.xml | 50_name:John Doe,50_na:Elm Street,32_currency:USD | 
