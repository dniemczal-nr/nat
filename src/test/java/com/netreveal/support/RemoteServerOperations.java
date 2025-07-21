package com.netreveal.support;

import com.jcraft.jsch.*;
import com.util.Config;
import org.apache.commons.io.FileUtils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.*;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;
import java.util.Vector;
import java.util.concurrent.TimeUnit;

public class RemoteServerOperations {

    private final JSch jsch = new JSch();
    private static final Logger logger = LogManager.getLogger();
    private Session session = null;
    private ChannelSftp sftpChannel = null;
    private TestDataHandler testDataHandler = TestDataHandler.getInstance();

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
            e.printStackTrace();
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

    public void executeBashScript(String dbUsername, int part) throws JSchException {
        ChannelExec channelExec = (ChannelExec) session.openChannel("exec");
        try {
            channelExec.setCommand("bash " + "/home/ec2-user/Execute_Beast_SQL.sh " + dbUsername + " " + part);
            InputStream output = channelExec.getInputStream();
            BufferedReader reader = new BufferedReader(new InputStreamReader(output));
            channelExec.connect();
            System.out.print(reader.readLine());
            System.out.print(reader.readLine());
            System.out.print(reader.readLine());
        } catch (Exception e) {
            throw new RuntimeException(e);
        } finally {
            if (channelExec != null) {
                channelExec.disconnect();
            }
        }
    }

    public String readTokenForPulsarConsumer() throws JSchException {
        setConnection(Config.getAppServerUserName(),
                Config.getBatchServerHost(1), Integer.parseInt(Config.getAppServerPort()),
                Config.getBatchServerPrivateKeyLocalPath(1));
        try {
            sftpChannel = (ChannelSftp) session.openChannel("sftp");
            sftpChannel.connect();
            logger.info("Remote Server Connection: {}", "SFTP CHANNEL CONNECTED");
        } catch (JSchException e) {
            throw new RuntimeException(e);
        }
        ChannelExec channelExec = (ChannelExec) session.openChannel("exec");
        try {

            // Open an exec channel
            channelExec = (ChannelExec) session.openChannel("exec");

            // Set the command to read the file
            channelExec.setCommand("cat /opt/wlm24_7_shared/pulsar_token.txt");
            channelExec.setErrStream(System.err);

            // Get the input stream for the command output
            InputStream in = channelExec.getInputStream();
            channelExec.connect();

            // Read the command output
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(in))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    System.out.println("token is :" + line);
                    return line;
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

    public void executeCommand(String command) throws JSchException {
        setConnection(Config.getAppServerUserName(),
                Config.getBatchServerHost(1), Integer.parseInt(Config.getAppServerPort()),
                Config.getBatchServerPrivateKeyLocalPath(1));
        try {
            sftpChannel = (ChannelSftp) session.openChannel("sftp");
            sftpChannel.connect();
            logger.info("Remote Server Connection: {}", "SFTP CHANNEL CONNECTED");
        } catch (JSchException e) {
            throw new RuntimeException(e);
        }
        ChannelExec channelExec = (ChannelExec) session.openChannel("exec");
        try {

            // Open an exec channel
            channelExec = (ChannelExec) session.openChannel("exec");

            // Set the command to read the file
            channelExec.setCommand(command);
            channelExec.setErrStream(System.err);

            // Get the input stream for the command output
            InputStream in = channelExec.getInputStream();
            channelExec.connect();

            // Read the command output
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(in))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    System.out.println("RESULT :" + line);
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
    }

    public StringBuilder readCertForPulsarConsumer() throws JSchException {
        setConnection(Config.getAppServerUserName(),
                Config.getAppServerHost(), Integer.parseInt(Config.getAppServerPort()),
                Config.getBatchServerPrivateKeyLocalPath(1));
        try {
            sftpChannel = (ChannelSftp) session.openChannel("sftp");
            sftpChannel.connect();
            logger.info("Remote Server Connection: {}", "SFTP CHANNEL CONNECTED");
        } catch (JSchException e) {
            throw new RuntimeException(e);
        }
        ChannelExec channelExec = (ChannelExec) session.openChannel("exec");
        try {

            // Open an exec channel
            channelExec = (ChannelExec) session.openChannel("exec");

            // Set the command to read the file
            channelExec.setCommand("cat /opt/pulsar/conf/certs/ca.cert.pem");
            channelExec.setErrStream(System.err);

            // Get the input stream for the command output
            InputStream in = channelExec.getInputStream();
            channelExec.connect();

            // Read the command output
            StringBuilder certContent = new StringBuilder();
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(in))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    System.out.println(line);
                    certContent.append(line).append("\n");
                }
            }
            System.out.println("Certificate content read from remote server:");
            System.out.println(certContent);

            return  certContent;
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
    }

    public Boolean checkifIgsWorks() throws JSchException {
        setConnection(Config.getAppServerUserName(),
                Config.getBatchServerHost(1), Integer.parseInt(Config.getAppServerPort()),
                Config.getBatchServerPrivateKeyLocalPath(1));
        try {
            sftpChannel = (ChannelSftp) session.openChannel("sftp");
            sftpChannel.connect();
            logger.info("Remote Server Connection: {}", "SFTP CHANNEL CONNECTED");
        } catch (JSchException e) {
            throw new RuntimeException(e);
        }
        ChannelExec channelExec = (ChannelExec) session.openChannel("exec");
        try {

            channelExec.setCommand("ps -ef | grep 'NetReveal_IGS_1' | wc -l\n");
            BufferedReader reader = new BufferedReader(new InputStreamReader(channelExec.getInputStream()));
            channelExec.connect();
            String line = reader.readLine();
            if (line != null) {
                if (line.length() > 0) {

                    if (line.contains("4")) {
                        return true;
                    }
                    return false;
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

    public Boolean checkifNPulsarWorks() throws JSchException {
        setConnection(Config.getAppServerUserName(),
                Config.getBatchServerHost(1), Integer.parseInt(Config.getAppServerPort()),
                Config.getBatchServerPrivateKeyLocalPath(1));
        try {
            sftpChannel = (ChannelSftp) session.openChannel("sftp");
            sftpChannel.connect();
            logger.info("Remote Server Connection: {}", "SFTP CHANNEL CONNECTED");
        } catch (JSchException e) {
            throw new RuntimeException(e);
        }
        ChannelExec channelExec = (ChannelExec) session.openChannel("exec");
        try {

            channelExec.setCommand("ps -ef | grep 'pulsar' | wc -l\n");
            BufferedReader reader = new BufferedReader(new InputStreamReader(channelExec.getInputStream()));
            channelExec.connect();
            String line = reader.readLine();
            if (line != null) {
                if (line.length() > 0) {

                    if (line.contains("16")) {
                        return true;
                    }
                    return false;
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

    public Boolean checkifKafkaWorks() throws JSchException {
        setConnection(Config.getAppServerUserName(),
                Config.getBatchServerHost(1), Integer.parseInt(Config.getAppServerPort()),
                Config.getBatchServerPrivateKeyLocalPath(1));
        try {
            sftpChannel = (ChannelSftp) session.openChannel("sftp");
            sftpChannel.connect();
            logger.info("Remote Server Connection: {}", "SFTP CHANNEL CONNECTED");
        } catch (JSchException e) {
            throw new RuntimeException(e);
        }
        ChannelExec channelExec = (ChannelExec) session.openChannel("exec");
        try {

            channelExec.setCommand("ps -ef | grep 'kafka' | wc -l\n");
            BufferedReader reader = new BufferedReader(new InputStreamReader(channelExec.getInputStream()));
            channelExec.connect();
            String line = reader.readLine();
            if (line != null) {
                if (line.length() > 0) {

                    if (line.contains("4")) {
                        return true;
                    }
                    return false;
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

    public Boolean checkifNorkomWorks() throws JSchException {
        setConnection(Config.getAppServerUserName(),
                Config.getBatchServerHost(1), Integer.parseInt(Config.getAppServerPort()),
                Config.getBatchServerPrivateKeyLocalPath(1));
        try {
            sftpChannel = (ChannelSftp) session.openChannel("sftp");
            sftpChannel.connect();
            logger.info("Remote Server Connection: {}", "SFTP CHANNEL CONNECTED");
        } catch (JSchException e) {
            throw new RuntimeException(e);
        }
        ChannelExec channelExec = (ChannelExec) session.openChannel("exec");
        try {

            channelExec.setCommand("ps -ef | grep 'norkom' | wc -l\n");
            BufferedReader reader = new BufferedReader(new InputStreamReader(channelExec.getInputStream()));
            channelExec.connect();
            String line = reader.readLine();
            if (line != null) {
                if (line.length() > 0) {

                    if (line.contains("3")) {
                        return true;
                    }
                    return false;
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

    public Boolean checkifConfigIsDeployed() throws JSchException {
        setConnection(Config.getAppServerUserName(),
                Config.getAppServerHost(), Integer.parseInt(Config.getAppServerPort()),
                Config.getBatchServerPrivateKeyLocalPath(1));
        try {
            sftpChannel = (ChannelSftp) session.openChannel("sftp");
            sftpChannel.connect();
            logger.info("Remote Server Connection: {}", "SFTP CHANNEL CONNECTED");
        } catch (JSchException e) {
            throw new RuntimeException(e);
        }
        ChannelExec channelExec = (ChannelExec) session.openChannel("exec");
        try {

            channelExec.setCommand("ls /opt/wildfly_UI_1/standalone/deployments/| grep -E 'APP_CENTRAL_jboss7__.*__a9.2.0.0__enone__v9.2.0.28.ear.deployed|wmq.jmsra.rar.deployed' | wc -l\n");
            BufferedReader reader = new BufferedReader(new InputStreamReader(channelExec.getInputStream()));
            channelExec.connect();
            String line = reader.readLine();
            if (line != null) {
                if (line.length() > 0) {

                    if (line.contains("0")) {
                        return false;
                    }
                    if (line.contains("1")) {
                        return false;
                    }
                    if (line.contains("2")) {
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

    public Boolean checkWlmShared(String nodename) throws JSchException {
        switch (nodename) {
            case "UI":
                setConnection(Config.getAppServerUserName(),
                        Config.getAppServerHost(), Integer.parseInt(Config.getAppServerPort()),
                        Config.getBatchServerPrivateKeyLocalPath(1));
                break;
            case "RT":
                setConnection(Config.getAppServerUserName(),
                        Config.getRtServerHost(), Integer.parseInt(Config.getAppServerPort()),
                        Config.getBatchServerPrivateKeyLocalPath(1));
                break;
            case "PROC":
                setConnection(Config.getAppServerUserName(),
                        Config.getProcServerHost(), Integer.parseInt(Config.getAppServerPort()),
                        Config.getBatchServerPrivateKeyLocalPath(1));
                break;
            case "BATCH":
                setConnection(Config.getAppServerUserName(),
                        Config.getBatchServerHost(1), Integer.parseInt(Config.getAppServerPort()),
                        Config.getBatchServerPrivateKeyLocalPath(1));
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

    public Boolean checkWlmImportSuccess() throws JSchException, InterruptedException {
        boolean foundSucces = false;
        int timeout = 0;
        while (!foundSucces) {
            setConnection(Config.getAppServerUserName(),
                    Config.getAppServerHost(), Integer.parseInt(Config.getAppServerPort()),
                    Config.getBatchServerPrivateKeyLocalPath(1));
            try {
                sftpChannel = (ChannelSftp) session.openChannel("sftp");
                sftpChannel.connect();
                logger.info("Remote Server Connection: {}", "SFTP CHANNEL CONNECTED");
            } catch (JSchException e) {
                throw new RuntimeException(e);
            }
            ChannelExec channelExec = (ChannelExec) session.openChannel("exec");
            try {

                channelExec.setCommand("grep -E 'WlmImport.lst processed successfully|error' /opt/NetReveal_UI_1/logs/importexport.log");
                BufferedReader reader = new BufferedReader(new InputStreamReader(channelExec.getInputStream()));
                channelExec.connect();
                String line = reader.readLine();
                System.out.println("Waiting for process to finish ...");
                if (line != null) {
                    if (line.length() > 0) {
                        foundSucces = line.contains("WlmImport.lst processed successfully");
                        if (line.contains("error")) {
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
            if (timeout >= 135) {
                return false;
            }
            Thread.sleep(1000 * 120);
            timeout++;
        }
        return true;
    }

    public void disconnectSftpChannel() {
        sftpChannel.disconnect();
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

    public String getSpecifiedRemoteServerPath(String directoryName) {
        switch (directoryName) {
            case "Batchwatch":
                return Config.getBatchwatchFolderOnBatchServerPath();
            default:
                return null;
        }
    }
}