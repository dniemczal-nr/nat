package com.netreveal.support;

import net.schmizz.sshj.SSHClient;
import net.schmizz.sshj.common.IOUtils;
import net.schmizz.sshj.connection.channel.direct.Session;
import net.schmizz.sshj.sftp.SFTPClient;
import net.schmizz.sshj.transport.verification.PromiscuousVerifier;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.concurrent.TimeUnit;

import static com.util.Config.getNordeaSmbdBinDirectory;
import static org.awaitility.Awaitility.await;

public class SshClient {

    private String hostname;
    private String username;
    private String password;

    public SshClient(String hostname, String username, String password) {
        this.hostname = hostname;
        this.username = username;
        this.password = password;
    }

    public void uploadFileToTheServer(String filename, String localDirectory, String remoteDirectory)
            throws IOException {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        try {
            ssh.authPassword(username, password);
            ssh.newSCPFileTransfer().upload(localDirectory + "/" + filename,
                    remoteDirectory + "/" + filename);
        } finally {
            Files.deleteIfExists(Paths.get(localDirectory + "/" + filename));
            ssh.disconnect();
            ssh.close();
        }
    }

    public void waitForFilesToBeProcessed(String filename, String batchDirectory) throws IOException {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        try {
            ssh.authPassword(username, password);
            SFTPClient sftpClient = ssh.newSFTPClient();

            await()
                    .atMost(1, TimeUnit.HOURS)
                    .pollDelay(30, TimeUnit.SECONDS)
                    .until(() -> sftpClient.ls(batchDirectory, (resource) -> resource.getName().contains(filename))
                            .isEmpty());

        //            long waitTime = 3_600_000;
        //            long timeout = System.currentTimeMillis() + waitTime;
        //            while (System.currentTimeMillis() < timeout) {
        //                List<RemoteResourceInfo> files =
        //                        sftpClient.ls(batchDirectory, (resource) -> resource.getName().contains(filename));
        //                if (files.isEmpty()) {
        //                    break;
        //
        //                }
        //            }


        } finally {
            ssh.disconnect();
            ssh.close();
        }
    }

    private void makeFileExecutable(SSHClient ssh, String scriptName) throws IOException {
        Session session = ssh.startSession();
        Session.Command changePermission = session.exec("chmod +x " + getNordeaSmbdBinDirectory() + "/"
                + scriptName);
        System.out.println(IOUtils.readFully(changePermission.getInputStream()).toString());
    }

    private void runCommandOnRemoteServer(SSHClient ssh, String dir, String scriptName) throws IOException {
        makeFileExecutable(ssh, scriptName);
        Session session = ssh.startSession();
        Session.Command runScript = session.exec("cd " + dir + " && nohup ./"
                + scriptName + " &");
        System.out.println(IOUtils.readFully(runScript.getInputStream()).toString());
    }

    public void loginToRemoteServerAndRunScript(String scriptName, String dir)
            throws IOException {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        try {
            ssh.authPassword(username, password);
            runCommandOnRemoteServer(ssh, dir, scriptName);
        } finally {
            ssh.disconnect();
            ssh.close();
        }
    }
}