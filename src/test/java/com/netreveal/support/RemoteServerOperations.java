package com.netreveal.support;

import com.jcraft.jsch.*;
import com.util.Config;
import org.apache.commons.io.FileUtils;
import org.apache.commons.io.IOUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.apache.tools.ant.taskdefs.Exec;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;
import java.util.Vector;

public class RemoteServerOperations {

    private final JSch jsch = new JSch();
    private static final Logger logger = LogManager.getLogger();
    private Session session = null;
    private ChannelSftp sftpChannel = null;
    private ChannelExec execChannel = null;
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private DatabaseDataHandler databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
    private Utils utils = Utils.getInstance();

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
            throw new RuntimeException(e);
        }
    }

    public void setExecChannelConnection() {
        try {
            execChannel = (ChannelExec) session.openChannel("exec");
            execChannel.connect();
            logger.info("Remote Server Connection: {}", "EXEC CHANNEL CONNECTED");
        } catch (JSchException e) {
            throw new RuntimeException(e);
        }
    }

    public String execCommandOnConnectedServer(String command) {
        String result;
        if (execChannel != null) {
            execChannel.setCommand(command);
            try {
                result = IOUtils.toString(execChannel.getInputStream());
            } catch (IOException e) {
                throw new RuntimeException(e);
            }
        } else {
            throw new RuntimeException("execChannel object cannot be null. Use setExecChannelConnection() first.");
        }
        logger.info("Remote Server Connection: {}", result);
        return result;
    }

    public void disconnectSftpChannel() {
        sftpChannel.disconnect();
    }

    public void disconnectExecChannel() {
        execChannel.disconnect();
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

    public boolean doesTxtFileWithIdenticalContentExistInRemoteDirectory(String localFilePath,
                                                                         String remoteDirectoryPath) {
        List<String> listOfFilesInRemoteDir = getListOfTxtFilesFromRemoteDirectory(remoteDirectoryPath);
        boolean result = false;
        try {
            sftpChannel.cd(remoteDirectoryPath);
            int i = 0;
            while (!result && i < listOfFilesInRemoteDir.size()) {
                String remoteFileName = listOfFilesInRemoteDir.get(i);
                InputStream inputStream = sftpChannel.get(remoteDirectoryPath + "/" + remoteFileName);
                String tempPathForRemoteFile = Config.getCustomerTestFilesPath() + "/"
                        + remoteFileName.replace(".txt", "_temp.txt");
                File tempFileFromRemoteDir = new File(tempPathForRemoteFile);
                FileUtils.copyInputStreamToFile(inputStream, tempFileFromRemoteDir);

                if (FileUtils.contentEquals(new File(localFilePath), tempFileFromRemoteDir)) {
                    result = true;
                }
                inputStream.close();
                Files.delete(tempFileFromRemoteDir.toPath());
                i++;
            }
        } catch (SftpException | IOException e) {
            throw new RuntimeException(e);
        }
        return result;
    }

    private String readRemoteFile(InputStream inputStream) throws IOException {
        Scanner s = new Scanner(inputStream);
        String result = s.hasNext() ? s.next() : "";
        inputStream.close();
        return result;
    }

    public boolean waitForFileToDisappearInRemoteDirectory(String remoteDirectoryPath, String fileName,
                                                           int maxWaitTimeInSeconds) {
        String fullPath = remoteDirectoryPath + "/" + fileName;
        boolean stillExists = waitForFileInRemoteDirectory(remoteDirectoryPath, fileName, 1);
        if (!stillExists) {
            logger.warn("Remote Server Connection: {}", "Waiting for file to disappear: "
                    + fullPath
                    + "\n -> waitForFileToDisappearInRemoteDirectory(): file no longer existed when first checked.");
        }
        int count = 0;
        while (stillExists && count <= maxWaitTimeInSeconds) {
            stillExists = waitForFileInRemoteDirectory(remoteDirectoryPath, fileName, 1);
            if (count == maxWaitTimeInSeconds) {
                logger.warn("Remote Server Connection: {}", "Waiting for file to disappear: "
                        + fullPath + "\n -> waitForFileToDisappearInRemoteDirectory(): file STILL EXISTS");
            } else {
                logger.info("Remote Server Connection: {}", "Waiting for file to disappear: "
                        + fullPath + " - attempt No: " + count);

            }
            count++;
            utils.waitFor("1");
        }
        if (!stillExists) {
            logger.info("Remote Server Connection: {}", "Waiting for file to disappear: "
                    + fullPath + "\n -> waitForFileToDisappearInRemoteDirectory(): file DISAPPEARED");
        }
        return !stillExists;
    }

    public boolean waitForFileInRemoteDirectory(String remoteDirectoryPath, String fileName, int maxWaitTimeInSeconds) {
        String fullPath = remoteDirectoryPath + "/" + fileName;
        for (int count = 0; count <= maxWaitTimeInSeconds; count++) {
            try {
                sftpChannel.cd(remoteDirectoryPath);
                logger.info(sftpChannel.lstat(fullPath).getSize());
                count = maxWaitTimeInSeconds + 1;
                logger.info("Remote Server Connection: {}", "Checking if the file exists: "
                        + fullPath + "\nwaitForFileInRemoteDirectory() -> file EXISTS");
                return true;
            } catch (SftpException e) {
                if (count == maxWaitTimeInSeconds) {
                    logger.warn("Remote Server Connection: {}", "Checking if the file exists: "
                            + fullPath + " waitForFileInRemoteDirectory(): " + e.getMessage());
                } else {
                    logger.info("Remote Server Connection: {}", "Checking if the file exists: "
                            + fullPath + " - attempt No: " + count);
                }
                utils.waitFor("1");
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

    public void renameFileInRemoteDirectory(String remoteDirectoryPath, String oldFileName, String newFileName) {
        try {
            sftpChannel.cd(remoteDirectoryPath);
            String fileToRenamePath = remoteDirectoryPath + "/" + oldFileName;
            String newFilePath = remoteDirectoryPath + "/" + newFileName;
            logger.info("Remote Server Connection: {}", "Old file: \"" + oldFileName + "\" will be renamed to: \""
                    + newFileName + "\"");
            sftpChannel.rename(fileToRenamePath, newFilePath);
            logger.info("Remote Server Connection: {}", "Rename file from the remote directory - SUCCESS");
        } catch (SftpException e) {
            throw new RuntimeException(e.getMessage());
        }
    }

    public List<String> getListOfTxtFilesFromRemoteDirectory(String remoteDirectoryPath) {
        Vector filelist = null;
        List<String> filesNameList = new ArrayList<>();
        try {
            filelist = sftpChannel.ls(remoteDirectoryPath);
        } catch (SftpException e) {
            throw new RuntimeException(e);
        }
        for (Object file : filelist) {
            ChannelSftp.LsEntry entry = (ChannelSftp.LsEntry) file;
            if (entry.getFilename().contains("txt")) {
                filesNameList.add(entry.getFilename());
            }
        }
        return filesNameList;
    }

    public String sendSshCommand(String username, String host, int port, String privateKeyPath, String command) {
        setConnection(username, host, port, privateKeyPath);
        try {
            session.connect();
            execChannel = (ChannelExec) session.openChannel("exec");
            execChannel.setCommand(command);
            execChannel.setPty(false);
            execChannel.connect();
            StringBuilder outputBuffer = new StringBuilder();
            execChannel.setCommand(command);
            InputStream commandOutput = execChannel.getInputStream();
            int readByte = commandOutput.read();
            while (readByte != 0xffffffff) {
                outputBuffer.append((char) readByte);
                readByte = commandOutput.read();
            }
            return outputBuffer.toString();
        } catch (JSchException | IOException ex) {
            ex.printStackTrace();
            return null;
        }
    }

    public String getSpecifiedRemoteServerPath(String directoryName) {
        switch (directoryName) {
            case "Batchwatch":
                return Config.getBatchwatchFolderOnBatchServerPath();
            case "WATCHLIST":
                return Config.getWatchlistFolderOnBatchServerPath();
            case "Currently used Model Id":
                return Config.getModelIdFolderOnRemoteServerPath(databaseDataHandler.getCurrentlyUsedWlmModelId());
            case "Acquisition schedule":
                return Config.getAcquisitionScheduleFolderOnRemoteServerPath();
            default:
                return null;
        }
    }
}