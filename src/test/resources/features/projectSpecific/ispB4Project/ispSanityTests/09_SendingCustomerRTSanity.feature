#mvn clean verify -Dcucumber.filter.tags="@0IspRt" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspRt
@IspSanity

Feature: 09 Send RT messages and check if alerts are generated as expected
