package com.netreveal.support;

import com.util.Config;
import net.schmizz.sshj.SSHClient;
import net.schmizz.sshj.common.IOUtils;
import net.schmizz.sshj.connection.channel.direct.Session;
import net.schmizz.sshj.sftp.SFTPClient;
import net.schmizz.sshj.transport.verification.PromiscuousVerifier;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.concurrent.TimeUnit;

import static com.util.Config.getNordeaSmbdBinDirectory;
import static org.awaitility.Awaitility.await;

public class SshClient {
    private String hostname;
    private String password;
    private String ppkPath;
    private String username;

    public SshClient(String hostname, String username, String password) {
        this.hostname = hostname;
        this.username = username;
        this.password = password;
        if (Config.getSshAuthType().equalsIgnoreCase("ppk")) {
            ppkPath = new File(Config.getPpkPath()).getAbsolutePath();
        }
    }

    private SSHClient connect() throws IOException {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        if (ppkPath != null) {
            ssh.authPublickey(username, ssh.loadKeys(ppkPath));
        } else {
            ssh.authPassword(username, password);
        }
        return ssh;
    }

    public void uploadFileToTheServer(String filename, String localDirectory, String remoteDirectory)
            throws IOException {
        SSHClient ssh = connect();
        try {
            ssh.newSCPFileTransfer().upload(localDirectory + "/" + filename,
                    remoteDirectory + "/" + filename);
        } finally {
            Files.deleteIfExists(Paths.get(localDirectory + "/" + filename));
            ssh.disconnect();
            ssh.close();
        }
    }

    public void downloadFileFromTheServer(String filename, String localDirectory, String remoteDirectory)
            throws IOException {
        SSHClient ssh = connect();
        try {
            ssh.newSCPFileTransfer().download(remoteDirectory + "/" + filename,
                    localDirectory + "/" + filename);
        } finally {
            ssh.disconnect();
            ssh.close();
        }
    }

    public void waitForFilesToBeProcessed(String filename, String batchDirectory) throws IOException {
        SSHClient ssh = connect();
        try {
            SFTPClient sftpClient = ssh.newSFTPClient();
            await()
                    .atMost(1, TimeUnit.HOURS)
                    .pollDelay(30, TimeUnit.SECONDS)
                    .until(() -> sftpClient.ls(batchDirectory, (resource) -> resource.getName().contains(filename))
                            .isEmpty());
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

    private void runCommandOnRemoteServer(SSHClient ssh, String dir, String scriptName) throws IOException {
        makeFileExecutable(ssh, scriptName);
        Session session = ssh.startSession();
        Session.Command runScript = session.exec("cd " + dir + " && nohup ./"
                + scriptName + " &");
        System.out.println(IOUtils.readFully(runScript.getInputStream()).toString());
    }
}