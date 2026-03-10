#mvn clean verify -Dcucumber.filter.tags=@T3ApiTokens -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspSanity
@IspRtTokenCheck

Feature: 00 Sanity - 00 - Token verification on RT nodes

  Scenario: Validate RT access tokens concur between RT1, RT2 and RT-LB
    Given RT tokens validation is enabled
    When I request an access token from RT1
    When I request an access token from RT2
    When I request an access token from RT-LB
    Then the access tokens from RT1, RT2 and RT-LB should match