package com.netreveal.support;

import com.jcraft.jsch.*;
import com.util.Config;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.IOException;
import java.io.InputStream;
import java.util.Scanner;
import java.util.concurrent.TimeUnit;


public class Ssh {
    private static final Logger logger = LogManager.getLogger();
    private ChannelSftp sftpChannel = null;
    private ChannelExec execChannel = null;
    private Session session = null;
    JSch jsch = new JSch();

    public String sendSshCommand(String username, String host, int port, String privateKeyPath, String command) {
        setConnection(username, host, port, privateKeyPath);
        // connect session
        try {
            session.connect();
            logger.info("Session connected");
        } catch (JSchException e) {
            logger.info("Session already connected. I proceed further");
        }
        try {
            String logDir = Config.getLogDirPath();
            execChannel = (ChannelExec) session.openChannel("exec");
            //prerequirements for running script:
            //1) Loading bash profile (from Java it's necessary to do it manually)
            //2) exporting variables NETREVEAL_HOME and LOG_DIR
            execChannel.setCommand("cd ~ && . ~/.bash_profile && cd " + logDir + " && export NETREVEAL_HOME="
                    + Config.getNetrevealHomeDirPath() + " && export LOG_DIR=" + logDir + "&& " + command);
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
            //print potential errors from script
            logger.info(outputBuffer);
            return outputBuffer.toString();
        } catch (JSchException | IOException ex) {
            ex.printStackTrace();
            return null;
        }
    }

    private String readRemoteFile(InputStream inputStream) throws IOException {
        Scanner s = new Scanner(inputStream);
        String result = s.hasNext() ? s.next() : "";
        inputStream.close();
        return result;
    }

    public void setSftpChannelConnection() {
        try {
            sftpChannel = (ChannelSftp) session.openChannel("sftp");
            sftpChannel.connect();
            logger.info("Remote Server Connection: {}", "SFTP CHANNEL CONNECTED");
        } catch (JSchException e) {
            throw new RuntimeException(e);
        }
    }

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

    public void putFileInRemoteDirectory(String sourceFilePath, String remoteDirectoryPath) throws SftpException {
        sftpChannel.cd(remoteDirectoryPath);
        sftpChannel.put(sourceFilePath, remoteDirectoryPath);
        logger.info("Remote Server Connection: {}", "Put file in a remote directory - SUCCESS");
    }

    public String readFileFromRemoteDirectory(String fileName, String remoteDirectoryPath) {
        try {
            sftpChannel.cd(remoteDirectoryPath);
            InputStream inputStream = sftpChannel.get(remoteDirectoryPath + "/" + fileName);
            logger.info("Remote Server Connection: {}", "Read file from a remote directory - SUCCESS");
            return readRemoteFile(inputStream);
        } catch (SftpException e) {
            throw new RuntimeException(e.getMessage());
        } catch (IOException e) {
            throw new RuntimeException(e);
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
                    logger.info("Remote Server Connection: {}", "Checking if the file exists: "
                            + fullPath + " INFO MESSAGE: " + e.getMessage());
                } else {
                    logger.info("Remote Server Connection: {}", "Checking if the file exists: "
                            + fullPath + " - attempt No: " + count);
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

    public void disconnectSession() {
        session.disconnect();
    }

    public void disconnectSftpChannel() {
        sftpChannel.disconnect();
    }

    public void disconnectExecChannel() {
        execChannel.disconnect();
    }
}
