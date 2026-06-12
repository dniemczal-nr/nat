package com.netreveal.support;

import com.jcraft.jsch.*;
import com.util.Config;
import org.apache.commons.io.FileUtils;
import org.apache.commons.lang.StringUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;
import java.util.Vector;
import java.util.concurrent.TimeUnit;

public class RemoteServerConnection {

    private final JSch jsch = new JSch();
    private static final Logger logger = LogManager.getLogger();
    private Session session = null;
    private ChannelSftp sftpChannel = null;
    private TestDataHandler testDataHandler = new TestDataHandler();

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
            logger.debug("Uploading file via SFTP. sourceFilePath='{}', remoteDirectoryPath='{}'",
                    sourceFilePath,
                    remoteDirectoryPath);
            sftpChannel.cd(remoteDirectoryPath);
            sftpChannel.put(sourceFilePath, remoteDirectoryPath);
            logger.info("Remote Server Connection: {}", "Put file in a remote directory - SUCCESS");
        } catch (SftpException e) {
            logger.warn("Possible solution -> check sAcquisitionFolderOnBatchServerPath variable in Constants.java");
            throw new RuntimeException(e.getMessage());
        }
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

    public boolean doesTxtFileWithIdenticalNameExistInRemoteDirectory(String localFilePath,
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
                String localFileName = new File(localFilePath).getName();
                localFileName = StringUtils.substring(localFileName, 0, localFileName.length() - 4);
                if (StringUtils.equalsIgnoreCase(localFileName, StringUtils.substring(tempFileFromRemoteDir.getName(),
                        0, localFileName.length()))) {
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
        } catch (JSchException | IOException ex) {
            ex.printStackTrace();
            return null;
        }
    }

    public void createBackupFileInRemoteDirectory(String outputPath) {
        try {
            int lastSlash = outputPath.lastIndexOf('/');
            String remoteDir = outputPath.substring(0, lastSlash);
            String fileName = outputPath.substring(lastSlash + 1);
    
            String backupFileName = fileName + ".bak";
            String backupPath = remoteDir + "/" + backupFileName;
    
            logger.info("Tworzenie kopii zapasowej pliku: {} w katalogu: {}", fileName, remoteDir);
    
            sftpChannel.cd(remoteDir);
            logger.info("Zmieniono katalog na: {}", remoteDir);
    
            logger.info("Pobieranie pliku zdalnego: {}", fileName);
            File tempFile = File.createTempFile("remote_backup_", null);
            try (InputStream inputStream = sftpChannel.get(fileName)) {
                FileUtils.copyInputStreamToFile(inputStream, tempFile);
                logger.info("Plik pobrany do pliku tymczasowego: {}", tempFile.getAbsolutePath());
            }
    
            logger.info("Przesyłanie pliku tymczasowego jako kopii: {}", backupFileName);
            sftpChannel.put(tempFile.getAbsolutePath(), backupFileName);
            logger.info("Przesyłanie zakończone.");
    
            logger.info("Kopia zapasowa utworzona: {}", backupPath);
    
            tempFile.delete();
    
        } catch (SftpException | IOException e) {
            logger.error("Błąd podczas tworzenia kopii zapasowej pliku {}: {}", outputPath, e.getMessage(), e);
        }
    }
}
