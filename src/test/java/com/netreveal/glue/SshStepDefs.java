package com.netreveal.glue;

import com.netreveal.support.RemoteServerConnection;
import com.netreveal.support.TestDataHandler;
import com.netreveal.support.Utils;
import com.util.Config;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.testng.Assert;

public class SshStepDefs {

    private static final Logger logger = LogManager.getLogger();

    private final Utils utils = new Utils();
    private final RemoteServerConnection remoteServerConnection = new RemoteServerConnection();

    private final String username = Config.getBatchServerUserName();
    private final String host = Config.getBatchServerHost();
    private final int port = Integer.parseInt(Config.getBatchServerPort());
    private final String privateKeyPath = Config.getBatchServerPrivateKeyLocalPath();
    private String response;

    /**
     * It sends ssh command to certain host
     *
     * @param command e.g. testdata >> test.txt
     */
    @Given("^I send ssh command: \"([^\"]*)\"$")
    public void iSendSshCommand(String command) {
        remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
    }

    /**
     * It sends ssh command to certain host and stores response as
     *
     * @param command e.g. /opt/mqm/samp/bin/amqsget  DNB_QA_UI.RESPONSEQUEUEKVH DNB_QA_QMGR|grep '^message <'|wc -l"
     */
    @Given("^I send ssh command: \"([^\"]*)\" and store response as: \"([^\"]*)\"$")
    public void iSendSshCommandAndStoreResponseAs(String command, String responseName) {
        String response = remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
        utils.putVariable(responseName, response);
    }

    /**
     * It checks MQ messages queue, saves messages amount under queue name and clears queue.
     *
     * @param queueName e.g. RESPONSEQUEUEKVH
     */
    @Given("^I check MQ queue: \"([^\"]*)\" and store messages amount as queue name")
    public void iCheckMqQueueWithNameAndStoreMessagesAmountAsQueue(String queueName) {
        String command = """
                /opt/mqm/samp/bin/amqsget DNB_QA_UI.%s DNB_QA_QMGR | grep '^message <' | wc -l
                """.formatted(queueName);
        String response = remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
        utils.putVariable(queueName, response);
    }

    /**
     * It checks MQ messages queue for messages amount, compares it and clears queue. Test will fail if messages amount
     * would be different then declared.
     *
     * @param queueName e.g. RESPONSEQUEUEKVH
     */
    @Given("^I check MQ queue: \"([^\"]*)\" and check if messages amount equal: \"([^\"]*)\"")
    public void iCheckMqQueueAndCheckIfMessagesAmountEqual(String queueName, String messagesAmount) {
        String command = """
                /opt/mqm/samp/bin/amqsget DNB_QA_UI.%s DNB_QA_QMGR | grep '^message <' | wc -l
                """.formatted(queueName);
        String response = remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
        Assert.assertEquals(response.trim(), messagesAmount.trim());
    }

    /**
     * It checks MQ messages queue for messages amount, compares it and clears queue. Test will fail if messages amount
     * would be different then declared.
     *
     * @param queueName e.g. RESPONSEQUEUEKVH
     */
    @Given("^I clear MQ queue: \"([^\"]*)\"")
    public void iClearMqQueue(String queueName) {
        String command = """
                /opt/mqm/samp/bin/amqsget DNB_QA_UI.%s DNB_QA_QMGR | grep '^message <' | wc -l
                """.formatted(queueName);
        remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
    }

    @When("^I increment endofday by one for default orgunit$")
    public void iIncrementEndofdayByOneForDefaultOrgunit() {
        String command = """
                filename="endofday.txt"
                cd /opt/netreveal_batch/data/acquisition
                current_date=$(cat "$filename")
                current_timestamp=$(date -d "$current_date" +%s)
                next_timestamp="$((current_timestamp + 86400))"
                next_date=$(date -d "@$next_timestamp" +%Y%m%d)
                echo "$next_date" > "$filename"
                """;
        remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
    }

    @When("^I increment endofday by one for orgUnit code: \"([^\"]*)\"")
    public void iIncrementEndofdayByOne(String orgunit) {
        String command = """
                cd /opt/netreveal_batch/data/acquisition/%s && \\
                filename="endofday_%s.txt" && \\
                current_date=$(cat "$filename") && \\
                current_timestamp=$(date -d "$current_date" +%%s) && \\
                next_timestamp=$((current_timestamp + 86400)) && \\
                next_date=$(date -d "@$next_timestamp" +%%Y%%m%%d) && \\
                echo "$next_date" > "$filename"
                """.formatted(orgunit, orgunit);
        remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
    }

    @When("^I trigger BFD extraction for orgunit: \"([^\"]*)\"$")
    public void iTriggerBfdExtractionForOrgunit(String orgunit) {
        String command = """
                cd /opt/netreveal_batch/data/sa_tagging/waiting && \\
                current_timestamp=$(date +'%%Y%%m%%d%%H%%M%%S') && \\
                filename="tagging_eod_%s.txt" && \\
                echo "$current_timestamp" > "$filename" && \\
                echo "Timestamp written"
                """.formatted(orgunit);
        remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
    }

    @When("^I send commands for profiling, detections and tagging for \"([^\"]*)\" SM model and \"([^\"]*)\" orgunit$")
    public void iSendCommandsForProfilingDetectionsAndTaggingForSmModelAndOrgunit(String model, String orgunit) {
        String command = """
                cd /opt/netreveal_smbd/amldet/bin_local/ && \\
                ./run_profiling.sh -processing_date 20210131 -output_mode parquet -profile_period all -domain "SUSPICIOUS_ACTIVITY" -keepSetterProfilesValues -data_source Transaction -modelID %s -orgUnit %s && \\
                ./run_profiling.sh -processing_date 20210207 -output_mode parquet -profile_period all -domain "SUSPICIOUS_ACTIVITY" -keepSetterProfilesValues -data_source Transaction -modelID %s -orgUnit %s && \\
                ./run_detection.sh -beginDate 2021-02-07 -endDate 2021-02-07 -modelID %s -domain "SUSPICIOUS_ACTIVITY" -orgUnit %s && \\
                ./run_transaction_tagging.sh -orgUnit %s
                """.formatted(model.trim(), orgunit.trim(), model.trim(), orgunit.trim(), model.trim(), orgunit.trim(), orgunit.trim());
        System.out.println(command);
        remoteServerConnection.sendSshCommand(Config.getSmbdServerUserName(), Config.getSmbdServerHost(),
                Integer.parseInt(Config.getSmbdServerPort()), Config.getSmbdServerPrivateKeyLocalPath(), command);
    }

    @When("^I run transaction tagging for \"([^\"]*)\" orgunit and \"([^\"]*)\" day$")
    public void iRunTransactionTaggingForOrgunit(String orgunit, String day) {
        String command = """
                cd /opt/netreveal_smbd/amldet/bin_local/ && \\
                ./run_transaction_tagging.sh -orgUnit %s -processing_date %s
                """.formatted(orgunit, day);
        remoteServerConnection.sendSshCommand(Config.getSmbdServerUserName(), Config.getSmbdServerHost(),
                Integer.parseInt(Config.getSmbdServerPort()), Config.getSmbdServerPrivateKeyLocalPath(), command);
    }

    @When("^I run detection for \"([^\"]*)\" SM model, \"([^\"]*)\" orgunit and \"([^\"]*)\" day$")
    public void iRunDetectionForSmModelOrgunitAndDay(String smModel, String orgunit, String day) {
        String command = """
                cd /opt/netreveal_smbd/amldet/bin_local/ && \\
                ./run_detection.sh -beginDate %s -endDate %s -modelID %s -domain "SUSPICIOUS_ACTIVITY" -orgUnit %s
                """.formatted(day, day, smModel, orgunit);
        remoteServerConnection.sendSshCommand(Config.getSmbdServerUserName(), Config.getSmbdServerHost(),
                Integer.parseInt(Config.getSmbdServerPort()), Config.getSmbdServerPrivateKeyLocalPath(), command);
    }

    @When("^I run profiling for \"([^\"]*)\" SM model, \"([^\"]*)\" orgunit and \"([^\"]*)\" day$")
    public void iRunProfilingForSmModelOrgunitAndDay(String smModel, String orgunit, String day) {
        String command = """
                cd /opt/netreveal_smbd/amldet/bin_local/ && \\
                ./run_profiling.sh -processing_date %s -output_mode parquet -profile_period all -domain "SUSPICIOUS_ACTIVITY" -keepSetterProfilesValues -data_source Transaction -modelID %s -orgUnit %s
                """.formatted(day, smModel, orgunit);
        remoteServerConnection.sendSshCommand(Config.getSmbdServerUserName(), Config.getSmbdServerHost(),
                Integer.parseInt(Config.getSmbdServerPort()), Config.getSmbdServerPrivateKeyLocalPath(), command);
    }

    @Then("^I assert that that there are no failed exports for tested \"([^\"]*)\"$")
    public void iAssertThatThatThereAreNoFailedExportsForTested(String orgunit) {
        String command = """
                search_dir="/opt/netreveal_batch/data/bd_extract/%s"
                count=$(find "$search_dir" -type f -name "*.status" -exec grep -l "FAILED" {} \\; | wc -l)
                echo "$count"
                """.formatted(orgunit);
        String response = remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
        Assert.assertTrue(response.trim().equalsIgnoreCase("0"));
    }

    @Then("^I assert that the response \"([^\"]*)\" the expected result$")
    public void iAssertThatTheResponseTheExpectedResult(String expected) {
        boolean ok = this.response.contains(expected);
        if (!ok) {
            System.out.println(response);
        }
        Assert.assertTrue(ok);
    }

    @Then("I assert that the response is empty")
    public void iAssertThatTheResponseIsEmpty() {
        boolean isEmpty = this.response.isBlank();
        if (!isEmpty) {
            throw new AssertionError("""
                    Some errors in logs have been found.
                    Results:
                    %s
                    """.formatted(this.response));
        }
    }

    @When("^I open connection with the \"([^\"]*)\" and send the \"([^\"]*)\"$")
    public void iOpenConnectionWithTheAndSendThe(String hostname, String command) {
        String fullHostname = Config.getFullHostname(hostname);
        this.response = remoteServerConnection.sendSshCommand(username, fullHostname, port, privateKeyPath, command);
    }

    @When("I open connection with the \"([^\"]*)\" and send the command from file \"([^\"]*)\"$")
    public void iOpenConnectionWithTheAndSendTheCommandFromFile(String hostname, String commandPath) {
        String fullHostname = Config.getFullHostname(hostname);
        String command = TestDataHandler.getInstance().readLocalFile(commandPath);
        this.response = remoteServerConnection.sendSshCommand(username, fullHostname, port, privateKeyPath, command);
    }

    @When("I wait for the acquisition to finish")
    public void iWaitForTheAcquisitionToFinish() {
        String acquisitionPath = Config.getAcquisitionWaitingFolderOnBatchServerPath();
        logger.debug("Step waitForAcquisitionToFinish called. acquisitionPath='{}'", acquisitionPath);
        String command = """
                elapsed=0
                timeout=600
                while [ -d "%s" ] && find "%s" -mindepth 1 -print -quit | grep -q .; do
                  if [ "$elapsed" -ge "$timeout" ]; then
                    echo "Timed out waiting for acquisition to finish. Waiting folder: %s"
                    ls -la "%s" || true
                    exit 1
                  fi
                  echo "Waiting for acquisition to finish..."
                  sleep 5
                  elapsed=$((elapsed + 5))
                done
                echo "Acquisition finished."
                """.formatted(acquisitionPath, acquisitionPath, acquisitionPath, acquisitionPath);
        String response = remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
        logger.debug("Step waitForAcquisitionToFinish output: {}", response);
    }
}
