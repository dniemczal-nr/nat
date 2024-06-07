package com.netreveal.glue;

import com.jcraft.jsch.SftpException;
import com.netreveal.support.Ssh;
import com.netreveal.support.Utils;
import com.util.Config;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;
import org.testng.Assert;

import java.io.File;
import java.io.IOException;

import static com.netreveal.support.Ssh.sendSshCommand;

public class SshStepDefs {

    public Utils utils;

    public SshStepDefs(Utils utils) {
        this.utils = utils;
    }

    private String username = Config.getBatchServerUserName();
    private String host = Config.getBatchServerHost();
    private int port = Integer.parseInt(Config.getBatchServerPort());
    private String privateKeyPath = Config.getBatchServerPrivateKeyLocalPath();
    private Ssh ssh = new Ssh();

    /**
     * It sends ssh command to certain host. It executes commands on Putty.
     *
     * @param command e.g. ls -l,
     * running scripts: sh /path/to/script/Script.sh e.g. sh /opt/netreveal/dnb_qa_ui_1/PF_Scripts/LoadCAT.sh
     */
    @When("^I send ssh command: \"([^\"]*)\"$")
    public void iSendSshCommand(String command) {
        sendSshCommand(username, host, port, privateKeyPath, command);
    }

    /**
     * It sends ssh command to certain host and stores response as
     *
     * @param command e.g. /opt/mqm/samp/bin/amqsget  DNB_QA_UI.RESPONSEQUEUEKVH DNB_QA_QMGR|grep '^message <'|wc -l"
     * @throws Throwable exception
     * @throws IOException exception
     */
    @Given("^I send ssh command: \"([^\"]*)\" and store response as: \"([^\"]*)\"$")
    public void iSendSshCommandAndSaveResponse(String command, String responseName) throws Throwable, IOException {
        String response = sendSshCommand(username, host, port, privateKeyPath, command);
        utils.putVariable(responseName, response);
    }

    /**
     * It checks MQ messages queue, saves messages amount under queue name and clears queue.
     *
     * @param queueName e.g. RESPONSEQUEUEKVH
     * @throws Throwable exception
     * @throws IOException exception
     */
    @Given("^I check MQ queue: \"([^\"]*)\" and store messages amount as queue name")
    public void iCheckMQQueueWithNameAndSaveMessagesAmount(String queueName) throws Throwable, IOException {
        String command = "/opt/mqm/samp/bin/amqsget  DNB_QA_UI." + queueName + " DNB_QA_QMGR|grep '^message "
                + "<'|wc -l";
        String response = sendSshCommand(username, host, port, privateKeyPath, command);
        utils.putVariable(queueName, response);
    }

    /**
     * It checks MQ messages queue for messages amount, compares it and clears queue. Test will fail if messages amount
     * would be different then declared.
     *
     * @param queueName e.g. RESPONSEQUEUEKVH
     * @throws Throwable exception
     * @throws IOException exception
     */
    @Given("^I check MQ queue: \"([^\"]*)\" and check if messages amount equal: \"([^\"]*)\"")
    public void iCheckMQQueueAndComapreMessagesAmount(String queueName, String messagesAmount)
            throws Throwable, IOException {
        String command = "/opt/mqm/samp/bin/amqsget  DNB_QA_UI." + queueName + " DNB_QA_QMGR|grep '^message "
                + "<'|wc -l";
        String response = sendSshCommand(username, host, port, privateKeyPath, command);
        Assert.assertEquals(response.trim(), messagesAmount.trim());
    }

    /**
     * It checks MQ messages queue for messages amount, compares it and clears queue. Test will fail if messages amount
     * would be different then declared.
     *
     * @param queueName e.g. RESPONSEQUEUEKVH
     * @throws Throwable exception
     * @throws IOException exception
     */
    @Given("^I clear MQ queue: \"([^\"]*)\"")
    public void iClearMQQueue(String queueName) throws Throwable, IOException {
        String command = "/opt/mqm/samp/bin/amqsget  DNB_QA_UI." + queueName + " DNB_QA_QMGR|grep '^message "
                + "<'|wc -l";
        sendSshCommand(username, host, port, privateKeyPath, command);
    }

    @Given("I set SFTP Channel connection with BATCH server")
    public void iSetSftpChannelConnectionWithBatchServer() {
        ssh.setSftpChannelConnection();
    }

    @Given("I set connection with BATCH server")
    public void iSetConnectionWithBatchServer() {
        ssh.setConnection(username, host, port, privateKeyPath);
    }

    @When("I put file {string} into {string} remote server folder")
    public void iPutFileIntoRemoteServerFolder(String fileName, String remoteDestination) throws SftpException {
        String sourceFullPath = "TestFiles/Watchlist/" + File.separator + fileName;
        ssh.putFileInRemoteDirectory(sourceFullPath, remoteDestination);
    }
}
