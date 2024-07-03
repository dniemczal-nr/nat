package com.netreveal.glue;

import com.jcraft.jsch.SftpException;
import com.netreveal.support.Ssh;
import com.netreveal.support.Utils;
import com.util.Config;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;
import org.testng.Assert;

import java.io.File;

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

    @Given("I set SFTP Channel connection with BATCH server")
    public void iSetSftpChannelConnectionWithBatchServer() {
        ssh.setSftpChannelConnection();
    }

    @Given("I set connection with BATCH server")
    public void iSetConnectionWithBatchServer() {
        ssh.setConnection(username, host, port, privateKeyPath);
    }

    /**
     * It sends ssh command to certain host. It executes commands on Putty.
     *
     * @param command e.g. ls -l,
     * running scripts: sh /path/to/script/Script.sh e.g. sh ./LoadCAT.sh
     * In the method, location is changed for script directory, so if you want to perform an action in the different
     * location, it's necessary to change the directory first. Disconnecting from server is performed in the different
     * method, so it's possible to perform action in few steps. Example:
     * When I send ssh command: cd /exemplary/path
     * And I send ssh command: rm -r exemplaryFileInExemplaryPath.txt
     */
    @When("^I send ssh command: \"([^\"]*)\"$")
    public void iSendSshCommand(String command) {
        ssh.sendSshCommand(username, host, port, privateKeyPath, command);
    }

    /**
     * It sends ssh command to certain host and stores response as
     *
     * @param command e.g. /opt/mqm/samp/bin/amqsget  DNB_QA_UI.RESPONSEQUEUEKVH DNB_QA_QMGR|grep '^message <'|wc -l"
     */
    @Given("^I send ssh command: \"([^\"]*)\" and store response as: \"([^\"]*)\"$")
    public void iSendSshCommandAndSaveResponse(String command, String responseName) {
        String response = ssh.sendSshCommand(username, host, port, privateKeyPath, command);
        utils.putVariable(responseName, response);
    }

    /**
     * It checks MQ messages queue, saves messages amount under queue name and clears queue.
     *
     * @param queueName e.g. RESPONSEQUEUEKVH
     */
    @Given("^I check MQ queue: \"([^\"]*)\" and store messages amount as queue name")
    public void iCheckMQQueueWithNameAndSaveMessagesAmount(String queueName) {
        String command = "/opt/mqm/samp/bin/amqsget  DNB_QA_UI." + queueName + " DNB_QA_QMGR|grep '^message "
                + "<'|wc -l";
        String response = ssh.sendSshCommand(username, host, port, privateKeyPath, command);
        utils.putVariable(queueName, response);
    }

    /**
     * It checks MQ messages queue for messages amount, compares it and clears queue. Test will fail if messages amount
     * would be different then declared.
     *
     * @param queueName e.g. RESPONSEQUEUEKVH
     */
    @Given("^I check MQ queue: \"([^\"]*)\" and check if messages amount equal: \"([^\"]*)\"")
    public void iCheckMQQueueAndComapreMessagesAmount(String queueName, String messagesAmount) {
        String command = "/opt/mqm/samp/bin/amqsget  DNB_QA_UI." + queueName + " DNB_QA_QMGR|grep '^message "
                + "<'|wc -l";
        String response = ssh.sendSshCommand(username, host, port, privateKeyPath, command);
        Assert.assertEquals(response.trim(), messagesAmount.trim());
    }

    /**
     * It checks MQ messages queue for messages amount, compares it and clears queue. Test will fail if messages amount
     * would be different then declared.
     *
     * @param queueName e.g. RESPONSEQUEUEKVH
     */
    @Given("^I clear MQ queue: \"([^\"]*)\"")
    public void iClearMQQueue(String queueName) {
        String command = "/opt/mqm/samp/bin/amqsget  DNB_QA_UI." + queueName + " DNB_QA_QMGR|grep '^message "
                + "<'|wc -l";
        ssh.sendSshCommand(username, host, port, privateKeyPath, command);
    }

    @When("I put file {string} into {string} remote server folder")
    public void iPutFileIntoRemoteServerFolder(String fileName, String remoteDestination) throws SftpException {
        String sourceFullPath = Config.getListDirPath() + File.separator + fileName;
        ssh.putFileInRemoteDirectory(sourceFullPath, remoteDestination);
    }

    @When("I disconnect from BATCH server")
    public void iDisconnectFromBatchServer() {
        ssh.disconnectSession();
    }

    @When("I disconnect SFTP Channel from BATCH server")
    public void iDisconnectSftpChannelFromBatchServer() {
        ssh.disconnectSftpChannel();
    }

    @When("I disconnect EXEC Channel from BATCH server")
    public void iDisconnectExecChannelFromBatchServer() {
        ssh.disconnectExecChannel();
    }
}
