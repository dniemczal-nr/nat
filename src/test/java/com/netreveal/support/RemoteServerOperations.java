package com.netreveal.support;

import com.jcraft.jsch.*;
import com.netreveal.pages.LoginPage;
import com.util.Config;
import org.apache.commons.io.FileUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.*;
import java.nio.file.Files;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class RemoteServerOperations {

    private final JSch jsch = new JSch();
    private static final Logger logger = LogManager.getLogger();
    private Session session = null;
    private LoginPage loginPage;
    private ChannelSftp sftpChannel = null;
    private ChannelExec execChannel = null;
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();
    private DatabaseDataHandler databaseDataHandler = DatabaseDataHandler.getInstance();
    private Utils utils = new Utils();

    private static RemoteServerOperations instance;
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    public static RemoteServerOperations getInstance() {
        if (instance == null) {
            instance = new RemoteServerOperations();
        }
        return instance;
    }

    public void setConnectionUsingSshKey(String username, String host, int port, String privKeyPath) {
        try {
            jsch.addIdentity(privKeyPath);
            session = jsch.getSession(username, host, port);
            session.setConfig("PreferredAuthentications", "publickey");
            Properties config = new Properties();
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

    public void setConnectionUsingPassword(String username, String host, int port, String password) {
        try {
            session = jsch.getSession(username, host, port);
            session.setPassword(password);
            session.setConfig("PreferredAuthentications", "password");

            Properties config = new Properties();
            config.put("StrictHostKeyChecking", "no");
            session.setConfig(config);
        } catch (JSchException e) {
            throw new RuntimeException("Failed to create Jsch Session object.", e);
        }

        try {
            session.connect();
        } catch (JSchException e) {
            throw new RuntimeException("Failed to connect SSH session: " + e.getMessage(), e);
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

    public boolean isEnvelopeZipLogFilePresentOnBatchServer() {
        return waitForFileInRemoteDirectory(Config.getAcquisitionWaitingFolderOnBatchServerPath(),
                "envelope_" + scenarioDataContainer.getValue("envelopEndofdayPlusOne") + ".zip.log",
                3);
    }

    public boolean isEnvelopeZipFlagLogFilePresentOnBatchServer() throws SftpException {
        return waitForFileInRemoteDirectory(Config.getAcquisitionWaitingFolderOnBatchServerPath(),
                "envelope_" + scenarioDataContainer.getValue("envelopEndofdayPlusOne") + ".zip.flag.log",
                3);
    }

    public String getLatestEndofdayFromEnvelopeLogFiles() throws SftpException {
        sftpChannel.cd(Config.getAcquisitionWaitingFolderOnBatchServerPath());
        Vector<ChannelSftp.LsEntry> files = sftpChannel.ls(Config.getAcquisitionWaitingFolderOnBatchServerPath());
        ChannelSftp.LsEntry[] fileArray = files.stream()
                .filter(entry -> entry.getFilename().startsWith("envelope_") && entry.getFilename().contains(".flag"))
                .sorted(Comparator.comparing(entry -> entry.getFilename()
                        .replaceAll(".*_(\\d{8})\\..*", "$1"))).toArray(ChannelSftp.LsEntry[]::new);

        if (fileArray.length == 0) {
            throw new RuntimeException("No files found with the given pattern.");
        }

        String latestFilename = fileArray[fileArray.length - 1].getFilename();
        String regex = "envelope_(\\d{8})";
        Pattern pattern = Pattern.compile(regex);
        Matcher matcher = pattern.matcher(latestFilename);
        if (matcher.find()) {
            return matcher.group(1);
        } else {
            return null;
        }
    }

    public String getCommandByAlias(String alias) {
        switch (alias) {
            case "zstabatch":
                return "${APPLICATION_HOME_BATCH}/startStandalone.sh";
            case "zstobatch":
                return "${APPLICATION_HOME_BATCH}/stopStandalone.sh";
            case "talbatch":
                return "tail -F ${APPLICATION_HOME_BATCH}/logs/application.log";
            default:
                return null;
        }
    }

    public String sendCommandToRemoteServer(String command, boolean isOutputExpected,
                                            String expectedOutputText) {
        try {
            execChannel = (ChannelExec) session.openChannel("exec");
            execChannel.setCommand(command);
            execChannel.setInputStream(null);
            execChannel.setPty(true);
            execChannel.setErrStream(System.err);
            InputStream commandOutput = execChannel.getInputStream();
            execChannel.connect();
            logger.info("Remote Server Connection: {}", "EXEC CHANNEL CONNECTED with command set to: '"
                    + command + "'");

            if (isOutputExpected) {
                StringBuilder outputBuffer = new StringBuilder();
                try (BufferedReader reader = new BufferedReader(new InputStreamReader(commandOutput))) {
                    String line;
                    boolean shouldContinue = true;
                    int lineLimit = 3000;
                    while ((line = reader.readLine()) != null && shouldContinue && lineLimit-- > 0) {
                        outputBuffer.append(line).append(System.lineSeparator());
                        if (expectedOutputText != null) {
                            shouldContinue = !line.contains(expectedOutputText);
                        }
                        if (lineLimit == 0) {
                            String message = "COMMAND OUTPUT does not contain expected text: '"
                                    + expectedOutputText + "' in the first " + lineLimit + " lines.";
                            logger.error("Remote Server Connection: {}", message);
                            throw new RuntimeException(message);
                        }
                    }
                } catch (IOException e) {
                    e.printStackTrace();
                }
                String outputResult = outputBuffer.toString();
                logger.info("Remote Server Connection: {}", "COMMAND OUTPUT: \n"
                        + "-------------  COMMAND OUTPUT BEGIN  -------------\n"
                        + (outputResult.equals("") ? "  >>> NO OUTPUT FROM SERVER <<<\n" : outputResult)
                        + "-------------  COMMAND OUTPUT END  -------------");
                return outputResult;
            } else {
                return "OUTPUT NOT EXPECTED";
            }
        } catch (IOException | JSchException e) {
            e.printStackTrace();
            return null;
        } finally {
            if (execChannel != null && execChannel.isConnected()) {
                execChannel.disconnect();
            }
        }
    }

    public void putFileInRemoteDirectory(String sourceFilePath, String remoteDirectoryPath) {
        try {
            sftpChannel.cd(remoteDirectoryPath);
            sftpChannel.put(sourceFilePath, remoteDirectoryPath);
            logger.info("Remote Server Connection: {}", "Put file in a remote directory - SUCCESS");
        } catch (SftpException e) {
            logger.warn("Possible solution -> check sAcquisitionFolderOnBatchServerPath variable in Constants.java");
            throw new RuntimeException(e.getMessage(), e);
        }
    }

    private String readRemoteFile(InputStream inputStream) throws IOException {
        Scanner s = new Scanner(inputStream);
        String result = s.hasNext() ? s.next() : "";
        inputStream.close();
        return result;
    }

    public String readFileFromRemoteDirectory(String fileName, String remoteDirectoryPath) {
        try {
            sftpChannel.cd(remoteDirectoryPath);
            InputStream inputStream = sftpChannel.get(remoteDirectoryPath + "/" + fileName);
            logger.info("Remote Server Connection: {}", "Read file from a remote directory - SUCCESS");
            return testDataHandler.readFile(inputStream);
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

    public boolean waitForFileToDisappearInRemoteDirectory(String remoteDirectoryPath, String fileName,
                                                           int maxWaitTimeInSeconds) {
        String fullPath = remoteDirectoryPath + "/" + fileName;
        boolean stillExists = waitForFileInRemoteDirectory(remoteDirectoryPath, fileName, 1);
        if (!stillExists) {
            logger.warn("Remote Server Connection: {}", "Waiting for file to disappear: "
                    + fullPath
                    + "\n     waitForFileToDisappearInRemoteDirectory() -> file no longer existed when first checked.");
        }
        int count = 0;
        while (stillExists && count <= maxWaitTimeInSeconds) {
            stillExists = waitForFileInRemoteDirectory(remoteDirectoryPath, fileName, 1);
            if (count == maxWaitTimeInSeconds) {
                logger.warn("Remote Server Connection: {}", "Waiting for file to disappear: "
                        + fullPath + "\n        waitForFileToDisappearInRemoteDirectory() -> file STILL EXISTS");
            } else {
                logger.info("Remote Server Connection: {}", "Waiting for file to disappear: "
                        + fullPath + " - attempt No: " + count);

            }
            count++;
            utils.waitFor("1");
        }
        if (!stillExists) {
            logger.info("Remote Server Connection: {}", "Waiting for file to disappear: "
                    + fullPath + "\n        waitForFileToDisappearInRemoteDirectory() -> file DISAPPEARED");
        }
        return !stillExists;
    }

    public boolean waitForFileInRemoteDirectory(String remoteDirectoryPath, String fileName, int maxWaitTimeInSeconds) {
        String fullPath = remoteDirectoryPath + "/" + fileName;
        for (int count = 0; count <= maxWaitTimeInSeconds; count++) {
            List<String> listOfFiles = new ArrayList<>();
            try {
                sftpChannel.cd(remoteDirectoryPath);
                logger.info("Found file size: " + sftpChannel.lstat(fullPath).getSize() + " B");
                count = maxWaitTimeInSeconds + 1;
                Vector<ChannelSftp.LsEntry> fileList = sftpChannel.ls(remoteDirectoryPath);
                for (ChannelSftp.LsEntry entry : fileList) {
                    listOfFiles.add(entry.getFilename());
                }
            } catch (SftpException e) {
                if (e.toString().contains("No such file")) {
                    logger.info(e.getMessage());
                } else {
                    e.printStackTrace();
                }
            }
            if (listOfFiles.contains(fileName)) {
                logger.info("Remote Server Connection: {}", "Checking if the file exists: "
                        + fullPath + "\n        waitForFileInRemoteDirectory() -> file EXISTS");
                return true;
            } else {
                if (count == maxWaitTimeInSeconds) {
                    logger.warn("Remote Server Connection: {}", "Checking if the file exists: "
                            + fullPath + "      waitForFileInRemoteDirectory() -> file NOT FOUND");
                } else {
                    logger.info("Remote Server Connection: {}", "Checking if the file exists: "
                            + fullPath + " - attempt No: " + count);
                }
                utils.waitFor("1");
            }
        }
        return false;
    }

    public Boolean checkWlmShared(String nodename, int batchServerNo) throws JSchException {
        String connectionMethod = Config.getServerConnectingMethod();
        switch (nodename) {
            case "UI":
                if (connectionMethod.equals("password")) {
                    setConnectionUsingPassword(Config.getBatchServerUserName(batchServerNo),
                            Config.getAppHostName(), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                            Config.getBatchServerPassword(batchServerNo));
                }
                if (connectionMethod.equals("key")) {
                    setConnectionUsingSshKey(Config.getBatchServerUserName(batchServerNo),
                            Config.getAppHostName(), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                            Config.getBatchServerPrivateKeyLocalPath(batchServerNo));
                } else {
                    logger.error("Connection method is not specified properly. Use 'batchServerConnectingMethod' variable"
                            + " in <this_environment>.properties file to specify this.");
                }
                break;
            case "RT":
                if (connectionMethod.equals("password")) {
                    setConnectionUsingPassword(Config.getBatchServerUserName(batchServerNo),
                            Config.getRtHostName(), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                            Config.getBatchServerPassword(batchServerNo));
                }
                if (connectionMethod.equals("key")) {
                    setConnectionUsingSshKey(Config.getBatchServerUserName(batchServerNo),
                            Config.getRtHostName(), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                            Config.getBatchServerPrivateKeyLocalPath(batchServerNo));
                } else {
                    logger.error("Connection method is not specified properly. Use 'batchServerConnectingMethod' variable"
                            + " in <this_environment>.properties file to specify this.");
                }
                break;
            case "BATCH":
                if (connectionMethod.equals("password")) {
                    setConnectionUsingPassword(Config.getBatchServerUserName(batchServerNo),
                            Config.getBatchServerHost(batchServerNo), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                            Config.getBatchServerPassword(batchServerNo));
                }
                if (connectionMethod.equals("key")) {
                    setConnectionUsingSshKey(Config.getBatchServerUserName(batchServerNo),
                            Config.getBatchServerHost(batchServerNo), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                            Config.getBatchServerPrivateKeyLocalPath(batchServerNo));
                } else {
                    logger.error("Connection method is not specified properly. Use 'batchServerConnectingMethod' variable"
                            + " in <this_environment>.properties file to specify this.");
                }
                break;
            case "SMBD":
                if (connectionMethod.equals("password")) {
                    setConnectionUsingPassword(Config.getBatchServerUserName(batchServerNo),
                            Config.getSmbdServerHost(), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                            Config.getBatchServerPassword(batchServerNo));
                }
                if (connectionMethod.equals("key")) {
                    setConnectionUsingSshKey(Config.getBatchServerUserName(batchServerNo),
                            Config.getSmbdServerHost(), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                            Config.getBatchServerPrivateKeyLocalPath(batchServerNo));
                } else {
                    logger.error("Connection method is not specified properly. Use 'batchServerConnectingMethod' variable"
                            + " in <this_environment>.properties file to specify this.");
                }
                break;
            default:
                logger.error("No host specified");
                break;
        }

        try {
            sftpChannel = (ChannelSftp) session.openChannel("sftp");
            sftpChannel.connect();
            logger.info("Remote Server Connection: {}", "SFTP CHANNEL CONNECTED");
        } catch (JSchException e) {
            throw new RuntimeException(e);
        }
        ChannelExec channelExec = (ChannelExec) session.openChannel("exec");
        try {

            channelExec.setCommand("df -h | grep \"/opt/wlm24_7_shared\" | wc -l");
            BufferedReader reader = new BufferedReader(new InputStreamReader(channelExec.getInputStream()));
            channelExec.connect();
            String line = reader.readLine();
            if (line != null) {
                if (line.length() > 0) {

                    if (line.contains("0")) {
                        return false;
                    }
                    if (line.contains("1")) {
                        return true;
                    }
                }
            }
        } catch (JSchException | IOException e) {
            throw new RuntimeException(e);
        } finally {
            if (channelExec != null) {
                channelExec.disconnect();
            }
            if (sftpChannel != null) {
                sftpChannel.disconnect();
            }
        }
        return null;
    }

    public Boolean checkApplicationLogErrors(String nodeName, String fileName) throws JSchException {
        String nodeLoc = "";
        String connectionMethod = Config.getServerConnectingMethod();
        int batchServerNo = 1;
        switch (nodeName) {
            case "RT":
                if (connectionMethod.equals("password")) {
                    setConnectionUsingPassword(Config.getBatchServerUserName(batchServerNo),
                            Config.getRtHostName(), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                            Config.getBatchServerPassword(batchServerNo));
                }
                if (connectionMethod.equals("key")) {
                    setConnectionUsingSshKey(Config.getBatchServerUserName(batchServerNo),
                            Config.getRtHostName(), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                            Config.getBatchServerPrivateKeyLocalPath(batchServerNo));
                } else {
                    logger.error("Connection method is not specified properly. Use 'batchServerConnectingMethod' variable"
                            + " in <this_environment>.properties file to specify this.");
                }
                nodeLoc = "NetReveal_RT_PROC_1";
                break;
            case "BATCH":
                if (connectionMethod.equals("password")) {
                    setConnectionUsingPassword(Config.getBatchServerUserName(batchServerNo),
                            Config.getBatchServerHost(batchServerNo), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                            Config.getBatchServerPassword(batchServerNo));
                }
                if (connectionMethod.equals("key")) {
                    setConnectionUsingSshKey(Config.getBatchServerUserName(batchServerNo),
                            Config.getBatchServerHost(batchServerNo), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                            Config.getBatchServerPrivateKeyLocalPath(batchServerNo));
                } else {
                    logger.error("Connection method is not specified properly. Use 'batchServerConnectingMethod' variable"
                            + " in <this_environment>.properties file to specify this.");
                }
                nodeLoc = "NetReveal_BATCH_1";
                break;
            default:
                logger.error("No host specified");
                break;
        }
        try {
            sftpChannel = (ChannelSftp) session.openChannel("sftp");
            sftpChannel.connect();
            logger.info("Remote Server Connection: {}", "SFTP CHANNEL CONNECTED");
        } catch (JSchException e) {
            throw new RuntimeException(e);
        }
        ChannelExec channelExec = (ChannelExec) session.openChannel("exec");
        try {
            String filepathLst = getFilePathByFormat("./testFiles/scripts" + File.separator + fileName);

            putFileInRemoteDirectory(filepathLst, Config.getHomePath());
            channelExec.setCommand("/home/netreveal_user/check_swiftmt_error.log /opt/" + nodeLoc + "/logs");
            BufferedReader reader = new BufferedReader(new InputStreamReader(channelExec.getInputStream()));
            channelExec.connect();
            String line = reader.readLine();
            if (line != null) {
                if (line.length() > 0) {
                    if (line.contains("0")) {
                        return true;
                    } else {
                        return false;
                    }
                }
            }
        } catch (JSchException | IOException e) {
            throw new RuntimeException(e);
        } finally {
            if (channelExec != null) {
                channelExec.disconnect();
            }
            if (sftpChannel != null) {
                sftpChannel.disconnect();
            }
        }
        return null;
    }

    public Boolean checkIfConfigIsDeployed() throws JSchException {
        int batchServerNo = 1;
        String connectionMethod = Config.getServerConnectingMethod();
        if (connectionMethod.equals("password")) {
            setConnectionUsingPassword(Config.getBatchServerUserName(batchServerNo),
                    Config.getAppHostName(), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                    Config.getBatchServerPassword(batchServerNo));
        }
        if (connectionMethod.equals("key")) {
            setConnectionUsingSshKey(Config.getBatchServerUserName(batchServerNo),
                    Config.getAppHostName(), Integer.parseInt(Config.getBatchServerPort(batchServerNo)),
                    Config.getBatchServerPrivateKeyLocalPath(batchServerNo));
        } else {
            logger.error("Connection method is not specified properly. Use 'batchServerConnectingMethod' variable"
                    + " in <this_environment>.properties file to specify this.");
        }
        try {
            sftpChannel = (ChannelSftp) session.openChannel("sftp");
            sftpChannel.connect();
            logger.info("Remote Server Connection: {}", "SFTP CHANNEL CONNECTED");
        } catch (JSchException e) {
            throw new RuntimeException(e);
        }
        ChannelExec channelExec = (ChannelExec) session.openChannel("exec");
        try {
            String version = scenarioDataContainer.getValue("version");
            channelExec.setCommand("ls " + Config.getNdsInstallerPackagePath() + " | grep -E 'APP_CENTRAL_jboss7__.*__a9.5.0.0__enone__v" + version + ".ear' | wc -l\n");
            BufferedReader reader = new BufferedReader(new InputStreamReader(channelExec.getInputStream()));
            channelExec.connect();
            String line = reader.readLine();
            if (line != null) {
                if (line.length() > 0) {
                    if (line.contains("0")) {
                        return false;
                    }
                    if (line.contains("1")) {
                        return true;
                    }
                }
            }
        } catch (JSchException | IOException e) {
            throw new RuntimeException(e);
        } finally {
            if (channelExec != null) {
                channelExec.disconnect();
            }
            if (sftpChannel != null) {
                sftpChannel.disconnect();
            }
        }
        return null;
    }

    public boolean tryToConnectWithRemoteServerInAttempts(String username, String host, int port, String privKeyPath,
                                                          int maxAttempts) {
        for (int count = 0; count <= maxAttempts; count++) {
            try {
                if (session.isConnected()) {
                    session.disconnect();
                }
                setConnectionUsingSshKey(username, host, port, privKeyPath);
                logger.info("Remote Server Connection: {}", "Connection attempt to '" + host
                        + "' SUCCESSFULLY completed.");
                return true;
            } catch (Exception e) {
                if (count == maxAttempts) {
                    logger.warn("Remote Server Connection: {}", "Connection attempt to '"
                            + host + "' FAILED.");
                } else {
                    logger.info("Remote Server Connection: {}", "Trying to connect to the server: '"
                            + host + "' - attempt No: " + count);
                }
                utils.waitFor("1");
            }
        }
        return false;
    }

    public boolean tryToConnectWithRemoteServerWithPasswordInAttempts(String username, String host, int port, String
            password,
                                                                      int maxAttempts) {
        for (int count = 0; count <= maxAttempts; count++) {
            try {
                if (session != null && session.isConnected()) {
                    session.disconnect();
                }

                setConnectionUsingPassword(username, host, port, password);
                logger.info("Remote Server Connection: {}", "Connection attempt to '" + host
                        + "' SUCCESSFULLY completed.");
                return true;
            } catch (Exception e) {
                if (count == maxAttempts) {
                    logger.warn("Remote Server Connection: Connection attempt to '{}' FAILED. Exception: {}", host, e.getMessage(), e);
                } else {
                    logger.info("Remote Server Connection: Trying to connect to the server: '{}' - attempt No: {}. Exception: {}", host, count, e.getMessage(), e);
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


    public String getFilePathByFormat(String filePath) {
        File file = new File(filePath);
        return file.getAbsolutePath();
    }

    public String getSpecifiedRemoteServerPath(String directoryName) {
        switch (directoryName) {
            case "Waiting":
                return Config.getAcquisitionWaitingFolderOnBatchServerPath();
            case "Batchwatch":
                return Config.getBatchwatchFolderOnBatchServerPath();
            case "SMBD Config":
                return Config.getSmbdConfigFolderOnSmbdServerPath();
            case "SMBD Bin":
                return Config.getSmbdBinOnSmbdServerPath();
            default:
                return null;
        }
    }

    public String sendSshCommand(String username, String host, int port, String privateKeyPath, String command) {
        setConnectionUsingSshKey(username, host, port, privateKeyPath);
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
}