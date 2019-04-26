#mvn clean verify -Dtags="@Batch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ignore
@Batch
@NetReveal
@NetRevealSanity
@NoWLM
@P1
Feature: NetReveal sanity tests - Batch Message Uploading To Server

  Scenario:
    When I upload file "with SWIFT message" to server to "provided directory"
    And I Create empty file with name "filename.flag"
    And I upload file: "flag file" to the directory: "directory"
    And I Wait for server to process Batch Job
    Then Processed file "file" disappeared from "directory"
