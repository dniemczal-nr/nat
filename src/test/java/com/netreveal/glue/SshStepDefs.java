package com.netreveal.glue;

import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.menuItems.groupWork.AllAlertsPage;
import com.netreveal.support.*;
import com.util.Config;
import io.cucumber.java.en.*;
import org.testng.Assert;

import java.io.IOException;

public class SshStepDefs {

    private AllAlertsPage allAlertsPage;
    private AlertDetailsManualPage alertDetailsManualPage;
    private NetRevealDatabase netRevealDatabase = NetRevealDatabase.getInstance();
    private Utils utils = new Utils();
    private Waits waits = new Waits();
    private RemoteServerOperations remoteServerOperations = RemoteServerOperations.getInstance();
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    private String username = Config.getBatchServerUserName(1);
    private String host = Config.getBatchServerHost(1);
    private int port = Integer.parseInt(Config.getBatchServerPort(1));
    private String privateKeyPath = Config.getBatchServerPrivateKeyLocalPath(1);
    private String response;

    private BatchApplicationLogTailer batchLogTailer = BatchApplicationLogTailer.getInstance();

    /**
     * It sends ssh command to certain host
     *
     * @param command e.g. testdata >> test.txt
     */
    @Given("I send ssh command: {string}")
    public void iSendSshCommand(String command) {
        remoteServerOperations.sendCommandToRemoteServer(command, true, null);
    }

    /**
     * It sends ssh command to certain host and stores response as
     *
     * @param command e.g. /opt/mqm/samp/bin/amqsget  DNB_QA_UI.RESPONSEQUEUEKVH DNB_QA_QMGR|grep '^message <'|wc -l"
     */
    @Given("I send ssh command: {string} and store response as: {string}")
    public void iSendSshCommandAndStoreResponseAs(String command, String responseName) {
        String response = remoteServerOperations.sendCommandToRemoteServer(command, false, null);
        scenarioDataContainer.putValue(responseName, response);
    }

    /**
     * It checks MQ messages queue, saves messages amount under queue name and clears queue.
     *
     * @param queueName e.g. RESPONSEQUEUEKVH
     * @throws Throwable   exception
     * @throws IOException exception
     */
    @Given("^I check MQ queue: \"([^\"]*)\" and store messages amount as queue name")
    public void iCheckMqQueueWithNameAndStoreMessagesAmountAsQueue(String queueName) throws Throwable, IOException {
        String command = "/opt/mqm/samp/bin/amqsget  DNB_QA_UI." + queueName + " DNB_QA_QMGR|grep '^message "
                + "<'|wc -l";
        String response = remoteServerOperations.sendCommandToRemoteServer(command, false, null);
        scenarioDataContainer.putValue(queueName, response);
    }

    /**
     * It checks MQ messages queue for messages amount, compares it and clears queue. Test will fail if messages amount
     * would be different then declared.
     *
     * @param queueName e.g. RESPONSEQUEUEKVH
     * @throws Throwable   exception
     * @throws IOException exception
     */
    @Given("^I check MQ queue: \"([^\"]*)\" and check if messages amount equal: \"([^\"]*)\"")
    public void iCheckMqQueueAndCheckIfMessagesAmountEqual(String queueName, String messagesAmount)
            throws Throwable, IOException {
        String command = "/opt/mqm/samp/bin/amqsget  DNB_QA_UI." + queueName + " DNB_QA_QMGR|grep '^message "
                + "<'|wc -l";
        String response = remoteServerOperations.sendCommandToRemoteServer(command, false, null);
        Assert.assertEquals(response.trim(), messagesAmount.trim());
    }

    /**
     * It checks MQ messages queue for messages amount, compares it and clears queue. Test will fail if messages amount
     * would be different then declared.
     *
     * @param queueName e.g. RESPONSEQUEUEKVH
     * @throws Throwable   exception
     * @throws IOException exception
     */
    @Given("^I clear MQ queue: \"([^\"]*)\"")
    public void iClearMqQueue(String queueName) throws Throwable, IOException {
        String command = "/opt/mqm/samp/bin/amqsget  DNB_QA_UI." + queueName + " DNB_QA_QMGR|grep '^message "
                + "<'|wc -l";
        remoteServerOperations.sendCommandToRemoteServer(command, false, null);
    }

    @When("^I increment endofday by one for orgUnit code: \"([^\"]*)\"")
    public void iIncrementEndofdayByOne(String orgunit) {
        String command = "cd ../../opt/netreveal_batch/data/acquisition" + orgunit + "\n"
                + "filename=\"endofday" + orgunit + ".txt\"\ncurrent_date=$(cat \"$filename\")\n"
                + "current_timestamp=$(date -d \"$current_date\" +%s)\nnext_timestamp="
                + "$((current_timestamp + 86400)) # Adding 24 hours (in seconds)\nnext_date"
                + "=$(date -d \"@$next_timestamp\" +%Y%m%d)\necho \"$next_date\" > \"$filename\"";
        remoteServerOperations.sendSshCommand(username, host, port, privateKeyPath, command);
    }

    @Then("^I assert that the response \"([^\"]*)\" the expected result$")
    public void iAssertThatTheResponseTheExpectedResult(String expected) {
        if (this.response.contains(expected)) {
            throw new AssertionError(String.format("Response does not contain the expected value\nExpected: %s\nActual: %s", expected, response));
        }
    }

    @Then("I assert that the response is empty")
    public void iAssertThatTheResponseIsEmpty() {
        boolean isEmpty = this.response == null || this.response.trim().isEmpty();
        if (!isEmpty) {
            throw new AssertionError(String.format(
                    "Some errors in logs have been found.\n"
                            + "Results:\n"
                            + "%s",
                    this.response
            ));
        }
    }

    @When("^I open connection with the \"([^\"]*)\" and send the \"([^\"]*)\"$")
    public void iOpenConnectionWithTheAndSendThe(String hostname, String command) {
        String fullHostname = Config.getFullHostname(hostname);
        this.response = remoteServerOperations.sendSshCommand(username, fullHostname, port, privateKeyPath, command);
    }

    /**
     * Starts a live {@code tail -F} on the NetReveal BATCH application.log running in the background on
     * the server, so that any error produced afterwards (e.g. while sending a message) is captured online.
     * Call this right BEFORE sending the message.
     */
    @Given("I start tailing the batch application log")
    public void iStartTailingTheBatchApplicationLog() {
        batchLogTailer.startTailing();
    }

    /**
     * Fails the scenario if the given error text (e.g. "ORA-12899") appeared in the BATCH application.log
     * while it was being tailed online (i.e. between {@link #iStartTailingTheBatchApplicationLog()} and this
     * step). The background tail is stopped and the temporary capture file removed afterwards.
     *
     * @param errorText fragment to look for, e.g. "ORA-12899"
     */
    @Then("I assert that no {string} error appeared in the batch application log")
    public void iAssertThatNoErrorAppearedInTheBatchApplicationLog(String errorText) {
        batchLogTailer.assertNoErrorAppeared(errorText);
    }

    /**
     * Fails the scenario if ANY SQL/database error (Oracle ORA- code or a JDBC/Spring SQL exception)
     * appeared in the BATCH application.log while it was being tailed online. Use this after sending a
     * potentially 'invalid' message to catch value-too-large, constraint violations, bad SQL grammar etc.
     */
    @Then("I assert that no SQL error appeared in the batch application log")
    public void iAssertThatNoSqlErrorAppearedInTheBatchApplicationLog() {
        batchLogTailer.assertNoSqlErrorAppeared();
    }

    /**
     * Fails the scenario if the given error text is present anywhere in the whole BATCH application.log.
     *
     * @param errorText fragment to look for, e.g. "ORA-12899"
     */
    @Then("I assert that no {string} error is present in the batch application log")
    public void iAssertThatNoErrorIsPresentInTheBatchApplicationLog(String errorText) {
        batchLogTailer.assertNoErrorPresent(errorText);
    }
}
