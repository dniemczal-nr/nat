#mvn clean verify -Dcucumber.filter.tags=@ISPREYLGEP-22 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
# [PC] ACCOUNT_STATUS feed, https://netreveal.atlassian.net/browse/ISPREYLGEP-22
@ISPREYLGEP-20
@REYL_IFS


Feature: ACCOUNT_STATUS table verification

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify ACCOUNT_STATUS values are correctly populated in DB
  Given The "<any>" is present in "<any>" table
    Examples:

