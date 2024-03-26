package com.netreveal.glue;

import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.menuItems.groupWork.AllAlertsPage;
import com.netreveal.support.NetRevealDatabase;
import com.netreveal.support.RemoteServerConnection;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import com.util.Config;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.testng.Assert;

import java.io.IOException;

public class SshStepDefs {

    private AllAlertsPage allAlertsPage;
    private AlertDetailsManualPage alertDetailsManualPage;
    private NetRevealDatabase netRevealDatabase = NetRevealDatabase.initNetRevealDatabase();
    private Utils utils = new Utils();
    private Waits waits = new Waits();
    private RemoteServerConnection remoteServerConnection = new RemoteServerConnection();

    private String username = Config.getBatchServerUserName();
    private String host = Config.getBatchServerHost();
    private String smbdHost = Config.getSmbdServerHost();
    private int port = Integer.parseInt(Config.getBatchServerPort());
    private String privateKeyPath = Config.getBatchServerPrivateKeyLocalPath();
    private String response;

    /**
     * It sends ssh command to certain host
     *
     * @param command e.g. testdata >> test.txt
     * @throws Throwable   exception
     * @throws IOException exception
     */
    @Given("^I send ssh command: \"([^\"]*)\"$")
    public void iSendSshCommand(String command) throws Throwable, IOException {
        remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
    }

    /**
     * It sends ssh command to certain host and stores response as
     *
     * @param command e.g. /opt/mqm/samp/bin/amqsget  DNB_QA_UI.RESPONSEQUEUEKVH DNB_QA_QMGR|grep '^message <'|wc -l"
     * @throws Throwable   exception
     * @throws IOException exception
     */
    @Given("^I send ssh command: \"([^\"]*)\" and store response as: \"([^\"]*)\"$")
    public void iSendSshCommandAndStoreResponseAs(String command, String responseName) throws Throwable, IOException {
        String response = remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
        utils.putVariable(responseName, response);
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
        String response = remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
        utils.putVariable(queueName, response);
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
        String response = remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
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
        remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
    }

    @When("^I increment endofday by one for orgUnit code: \"([^\"]*)\"")
    public void iIncrementEndofdayByOne(String orgunit) {
        String command = "cd ../../opt/netreveal_batch/data/acquisition" + orgunit + "\n"
                + "filename=\"endofday" + orgunit + ".txt\"\ncurrent_date=$(cat \"$filename\")\n"
                + "current_timestamp=$(date -d \"$current_date\" +%s)\nnext_timestamp="
                + "$((current_timestamp + 86400)) # Adding 24 hours (in seconds)\nnext_date"
                + "=$(date -d \"@$next_timestamp\" +%Y%m%d)\necho \"$next_date\" > \"$filename\"";
        remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
    }

    @When("^I trigger BFD extraction for orgunit: \"([^\"]*)\"$")
    public void iTriggerBfdExtractionForOrgunit(String orgunit) {
        String command = "cd ../../opt/netreveal_batch/data/sa_tagging/waiting\n"
                + "current_timestamp=$(date +'%Y%m%d%H%M%S')\n"
                + "filename=\"tagging_eod_" + orgunit + ".txt\"\n"
                + "echo \"$current_timestamp\" > \"$filename\"\n"
                + "echo \"Timestamp written\"\n";
        remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
    }

    @When("^I send commands for profiling, detections and tagging for \"([^\"]*)\" SM model and \"([^\"]*)\" orgunit$")
    public void iSendCommandsForProfilingDetectionsAndTaggingForSmModelAndOrgunit(String model, String orgunit) {
        String command = "cd /usr/tmp\necho 'cd /opt/netreveal_smbd/amldet/bin_local/\n"
                + "./run_profiling.sh -processing_date 20210131 -output_mode parquet -profile_period all -"
                + "domain \"SUSPICIOUS_ACTIVITY\" -keepSetterProfilesValues -data_source Transaction -modelID "
                + model.trim() + " -orgUnit " + orgunit.trim() + "\n"
                + "./run_profiling.sh -processing_date 20210207 -output_mode parquet -profile_period all -"
                + "domain \"SUSPICIOUS_ACTIVITY\" -keepSetterProfilesValues -data_source Transaction -modelID "
                + model.trim() + " -orgUnit " + orgunit.trim() + "\n"
                + "./run_detection.sh -beginDate 2021-02-07 -endDate 2021-02-07 -modelID " + model.trim()
                + " -domain \"SUSPICIOUS_ACTIVITY\" -orgUnit " + orgunit.trim() + "\n"
                + "./run_transaction_tagging.sh -orgUnit " + orgunit.trim() + "\n' > myScript.sh\n"
                + "chmod +x myScript.sh\nnohup ./myScript.sh &\n";
        System.out.println(command);
        remoteServerConnection.sendSshCommand(Config.getSmbdServerUserName(), Config.getSmbdServerHost(),
                Integer.parseInt(Config.getSmbdServerPort()), Config.getSmbdServerPrivateKeyLocalPath(), command);
    }

    @When("^I run transaction tagging for \"([^\"]*)\" orgunit and \"([^\"]*)\" day$")
    public void iRunTransactionTaggingForOrgunit(String orgunit, String day) {
        String command = """
                cd /opt/netreveal_smbd/amldet/bin_local/
                ./run_transaction_tagging.sh -orgUnit %s -processing_date %s
                                
                """.formatted(orgunit, day);
        remoteServerConnection.sendSshCommand(Config.getSmbdServerUserName(), Config.getSmbdServerHost(),
                Integer.parseInt(Config.getSmbdServerPort()), Config.getSmbdServerPrivateKeyLocalPath(), command);
    }

    @When("^I run detection for \"([^\"]*)\" SM model, \"([^\"]*)\" orgunit and \"([^\"]*)\" day$")
    public void iRunDetectionForSmModelOrgunitAndDay(String smModel, String orgunit, String day) {
        String command = """
                cd /opt/netreveal_smbd/amldet/bin_local/
                ./run_detection.sh -beginDate %s -endDate %s -modelID %s -domain "SUSPICIOUS_ACTIVITY" -orgUnit %s
                                
                """.formatted(day, day, Config.getAmlConfig(), orgunit);
        System.out.println(command);
        remoteServerConnection.sendSshCommand(Config.getSmbdServerUserName(), Config.getSmbdServerHost(),
                Integer.parseInt(Config.getSmbdServerPort()), Config.getSmbdServerPrivateKeyLocalPath(), command);
    }

    @When("^I run profiling for \"([^\"]*)\" SM model, \"([^\"]*)\" orgunit and \"([^\"]*)\" day$")
    public void iRunProfilingForSmModelOrgunitAndDay(String smModel, String orgunit, String day) {
        smModel = Config.getAmlConfig() == null ? smModel : Config.getAmlConfig();
        String command = """
                cd /opt/netreveal_smbd/amldet/bin_local/
                ./run_profiling.sh -processing_date %s -output_mode parquet -profile_period all -domain "SUSPICIOUS_ACTIVITY" -keepSetterProfilesValues -data_source Transaction -modelID %s -orgUnit %s
                                
                """.formatted(day, Config.getAmlConfig(), orgunit);
        System.out.println(command);
        remoteServerConnection.sendSshCommand(Config.getSmbdServerUserName(), Config.getSmbdServerHost(),
                Integer.parseInt(Config.getSmbdServerPort()), Config.getSmbdServerPrivateKeyLocalPath(), command);
    }

    @Then("^I assert that that there are no failed exports for tested \"([^\"]*)\"$")
    public void iAssertThatThatThereAreNoFailedExportsForTested(String orgunit) {
        String command = "search_dir=\"/opt/netreveal_batch/data/bd_extract/" + orgunit + "\"\n"
                + "count=$(find \"$search_dir\" -type f -name \"*.status\" -exec grep -q \"FAILED\" {"
                + "} \\; -print | wc -l)\n"
                + "echo $count\n";
        String response = remoteServerConnection.sendSshCommand(username, host, port, privateKeyPath, command);
        Assert.assertTrue(response.trim().equalsIgnoreCase("0"));
    }

    @When("^I open connection with the \"([^\"]*)\" and send the \"([^\"]*)\"$")
    public void iOpenConnectionWithTheAndSendThe(String hostname, String command) {
        String fullHostname = Config.getFullHostname(hostname);
        this.response = remoteServerConnection.sendSshCommand(username, fullHostname, port, privateKeyPath, command);
    }

    @Then("^I assert that the response \"([^\"]*)\" the expected result$")
    public void iAssertThatTheResponseTheExpectedResult(String expected) {
        Assert.assertTrue(this.response.contains(expected));
    }
}
