package com.netreveal.support;

import com.jcraft.jsch.*;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.IOException;
import java.io.InputStream;
import java.util.concurrent.TimeUnit;

public class RemoteServerConnection {

    private final JSch jsch = new JSch();
    private static final Logger logger = LogManager.getLogger();
    private Session session = null;
    private ChannelSftp sftpChannel = null;

    public void setConnection(String username, String host, int port, String privKeyPath) {
        try {
            jsch.addIdentity(privKeyPath);
            session = jsch.getSession(username, host, port);
            session.setConfig("PreferredAuthentications", "publickey");
            java.util.Properties config = new java.util.Properties();
            config.put("StrictHostKeyChecking", "no");
            session.setConfig(config);
        } catch (JSchException e) {
            throw new RuntimeException("Failed to create Jsch Session object.", e);
        }

        try {
            session.connect();
        } catch (JSchException e) {
            throw new RuntimeException(e.getMessage());
        }
    }

    public void disconnectSession() {
        session.disconnect();
    }

    public void setSftpChannelConnection() {
        try {
            sftpChannel = (ChannelSftp) session.openChannel("sftp");
            sftpChannel.connect();
            logger.info("Remote Server Connection: {}", "SFTP CHANNEL CONNECTED");
        } catch (JSchException e) {
            e.printStackTrace();
            throw new RuntimeException(e);
        }
    }

    public void disconnectSftpChannel() {
        sftpChannel.disconnect();
    }

    public void putFileInRemoteDirectory(String sourceFilePath, String remoteDirectoryPath) {
        try {
            sftpChannel.cd(remoteDirectoryPath);
            sftpChannel.put(sourceFilePath, remoteDirectoryPath);
            logger.info("Remote Server Connection: {}", "Put file in a remote directory - SUCCESS");
        } catch (SftpException e) {
            logger.warn("Possible solution -> check sAcquisitionFolderOnBatchServerPath variable in Constants.java");
            throw new RuntimeException(e.getMessage());
        }
    }

    public boolean waitForFileInRemoteDirectory(String remoteDirectoryPath, String fileName, int maxWaitTimeInSeconds) {
        String fullPath = remoteDirectoryPath + "/" + fileName;
        for (int count = 0; count <= maxWaitTimeInSeconds; count++) {
            try {
                sftpChannel.cd(remoteDirectoryPath);
                System.out.println(sftpChannel.lstat(fullPath).getSize());
                count = maxWaitTimeInSeconds + 1;
                return true;
            } catch (SftpException e) {
                if (count == maxWaitTimeInSeconds) {
                    throw new RuntimeException(e.getMessage());
                } else {
                    logger.info("Remote Server Connection: {}", "Checking if the file: "
                            + fullPath + " exists - attempt No: " + count);
                }
                try {
                    TimeUnit.SECONDS.sleep(1);
                } catch (InterruptedException ex) {
                    throw new RuntimeException(ex);
                }
            }
        }
        return false;
    }

    public void removeFileFromRemoteDirectory(String remoteDirectoryPath, String fileName) {
        try {
            sftpChannel.cd(remoteDirectoryPath);
            String fileToRemovePath = remoteDirectoryPath + "/" + fileName;
            logger.info("Remote Server Connection: {}", "File to be removed: " + fileToRemovePath);
            sftpChannel.rm(fileToRemovePath);
            logger.info("Remote Server Connection: {}", "Remove file from the remote directory - SUCCESS");
        } catch (SftpException e) {
            throw new RuntimeException(e.getMessage());
        }
    }

    public String sendSshCommand(String username, String host, int port, String privateKeyPath, String command) {
        setConnection(username, host, port, privateKeyPath);
        try {
            session.connect();
            ChannelExec execChannel = (ChannelExec) session.openChannel("exec");
            execChannel.setCommand(command);
            execChannel.setPty(false);
            execChannel.connect();
            StringBuilder outputBuffer = new StringBuilder();
            ((ChannelExec) execChannel).setCommand(command);
            InputStream commandOutput = execChannel.getInputStream();
            int readByte = commandOutput.read();
            while (readByte != 0xffffffff) {
                outputBuffer.append((char) readByte);
                readByte = commandOutput.read();
            }
            execChannel.disconnect();
            session.disconnect();
            return outputBuffer.toString();
        } catch (JSchException ex) {
            ex.printStackTrace();
            return null;
        } catch (IOException ex) {
            ex.printStackTrace();
            return null;
        }
    }
}


