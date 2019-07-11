package com.netreveal.support;

import net.schmizz.sshj.SSHClient;
import net.schmizz.sshj.common.IOUtils;
import net.schmizz.sshj.connection.channel.direct.Session;
import net.schmizz.sshj.sftp.RemoteResourceInfo;
import net.schmizz.sshj.sftp.SFTPClient;
import net.schmizz.sshj.transport.verification.PromiscuousVerifier;

import java.io.IOException;
import java.util.List;
import java.util.concurrent.TimeUnit;

import static com.util.Config.getNordeaSmbdBinDirectory;

public class SshClient {

    public void uploadFileToTheServer(String hostname, String username, String password, String filename,
                                      String localDirectory, String remoteDirectory) throws IOException {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        try {
            ssh.authPassword(username, password);
            ssh.newSCPFileTransfer().upload(localDirectory + "/" + filename,
                    remoteDirectory + "/" + filename);
        } finally {
            ssh.disconnect();
            ssh.close();
        }
    }

    public void uploadBatchFileToTheServerAndWaitForFileToBeProcessed
            (String hostname, String username, String password, String filename, String localDirectory,
             String remoteDirectory, Long waitTime) throws IOException {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        try {
            ssh.authPassword(username, password);
            ssh.newSCPFileTransfer().upload(localDirectory + "/" + filename,
                    remoteDirectory + "/" + filename);
            waitForFilesToBeProcessed(ssh, filename, remoteDirectory, waitTime);
        } finally {
            ssh.disconnect();
            ssh.close();
        }
    }

    private void waitForFilesToBeProcessed(SSHClient ssh, String filename, String remoteDirectory, Long waitTime)
            throws IOException {
        SFTPClient sftpClient = ssh.newSFTPClient();
        long timeout = System.currentTimeMillis() + waitTime;
        while (System.currentTimeMillis() < timeout) {
            List<RemoteResourceInfo> files =
                    sftpClient.ls(remoteDirectory, (resource) -> resource.getName()
                            .contains(filename));
            if (files.isEmpty()) {
                break;
            }
        }
    }

    private void runCommandOnRemoteServer(SSHClient ssh, String scriptname) throws IOException {
        Session session = ssh.startSession();
        Session.Command makeFileExecutable = session.exec("chmod +x " + getNordeaSmbdBinDirectory() + "/"
                + scriptname);
        System.out.println(IOUtils.readFully(makeFileExecutable.getInputStream()).toString());
        makeFileExecutable.join(10, TimeUnit.SECONDS);
        session = ssh.startSession();
        Session.Command runScript = session.exec("cd " + getNordeaSmbdBinDirectory() + " && nohup ./"
                + scriptname + " &");
        System.out.println(IOUtils.readFully(runScript.getInputStream()).toString());
    }

    public void loginToRemoteServerAndRunScript(String hostname, String username, String password, String scriptname)
            throws IOException {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        try {
            ssh.authPassword(username, password);
            runCommandOnRemoteServer(ssh, scriptname);
        } finally {
            ssh.disconnect();
            ssh.close();
        }
    }
}