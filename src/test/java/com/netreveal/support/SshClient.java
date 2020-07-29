package com.netreveal.support;

import net.schmizz.sshj.SSHClient;
import net.schmizz.sshj.common.IOUtils;
import net.schmizz.sshj.connection.channel.direct.Session;
import net.schmizz.sshj.sftp.SFTPClient;
import net.schmizz.sshj.transport.verification.PromiscuousVerifier;
import net.schmizz.sshj.userauth.password.PasswordUtils;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.ss.usermodel.WorkbookFactory;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;
import java.util.stream.Stream;

import static com.netreveal.support.Utils.readFileAsString;
import static com.util.Config.*;
import static org.awaitility.Awaitility.await;

public class SshClient {
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();

    private String hostname;
    private String username;
    private String password;
    private String publicKey;

    public SshClient(String hostname, String username, String password, String publicKey) {
        this.hostname = hostname;
        this.username = username;
        this.password = password;
        this.publicKey = publicKey;
    }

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
        ssh.authPublickey(username,
                ssh.loadKeys(publicKey, PasswordUtils.createOneOff(password.toCharArray())));
        try {
            ssh.newSCPFileTransfer().upload(localDirectory + "/" + filename,
                    remoteDirectory + "/" + filename);
        } finally {
            Files.deleteIfExists(Paths.get(localDirectory + "/" + filename));
            ssh.disconnect();
            ssh.close();
        }
    }

    public void waitForFilesToBeProcessed(String pathToFolder, String batchDirectory) throws IOException {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        ssh.authPublickey(username,
                ssh.loadKeys(publicKey, PasswordUtils.createOneOff(password.toCharArray())));
        List<String> folder = getAllFilenamesFromFolder(pathToFolder);
        assert folder != null;
        for (String file : folder) {
            System.out.println("waiting");
            String name = file.substring(file.lastIndexOf("\\") + 1);
            System.out.println(name);
            SFTPClient sftpClient = ssh.newSFTPClient();
            System.out.println(sftpClient.ls(batchDirectory));
            await()
                    .atMost(10, TimeUnit.MINUTES)
                    .pollDelay(30, TimeUnit.SECONDS)
                    .until(() -> sftpClient.ls(batchDirectory, (resource) -> resource.getName().contains(name))
                            .isEmpty());
        }
        ssh.disconnect();
        ssh.close();
    }

    private void makeFileExecutable(SSHClient ssh, String dir, String scriptName) throws IOException {
        Session session = ssh.startSession();
        Session.Command changePermission = session.exec("chmod +x " + dir + "/"
                + scriptName);
        System.out.println(IOUtils.readFully(changePermission.getInputStream()).toString());
    }

    public void loginToRemoteServerAndRunScript(String scriptName, String dir)
            throws IOException {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        ssh.authPublickey(username,
                ssh.loadKeys(publicKey, PasswordUtils.createOneOff(password.toCharArray())));
        try {
            runCommandOnRemoteServer(ssh, dir, scriptName);
        } finally {
            ssh.disconnect();
            ssh.close();
        }
    }

    private void runCommandOnRemoteServer(SSHClient ssh, String dir, String scriptName) throws IOException {
        Session session = ssh.startSession();
        System.out.println(session.isOpen());
        System.out.println("cd " + dir + " && ./" + scriptName);
        Session.Command runScript = session.exec("cd " + dir + " && ./" + scriptName);
        runScript.setAutoExpand(true);
        //Session.Command runScript = session.exec("cd " + dir + " && nohup ./" + scriptName + " &");
        System.out.println(IOUtils.readFully(runScript.getInputStream()).toString());
        runScript.join(5, TimeUnit.SECONDS);
        System.out.println("\n** exit status: " + runScript.getExitStatus());
    }

    private void runCmdOnRemoteServer(SSHClient ssh, String cmd) throws IOException {
        Session session = ssh.startSession();
        System.out.println(cmd);
        Session.Command runScript = session
                .exec(cmd);
        System.out.println(runScript);
        System.out.println(IOUtils.readFully(runScript.getInputStream()).toString());
    }

    public void runAllGeneratedFiles(String scriptsRemoteFolder) throws Exception {
        FileInputStream inputStream = new FileInputStream(getInputExcelFile("CB"));
        Workbook workbook = WorkbookFactory.create(inputStream);
        String orgunit = workbook.getSheetAt(0).getRow(10).getCell(1).getStringCellValue();
        String modelId = workbook.getSheetAt(0).getRow(9)
                .getCell(1, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK).getStringCellValue();

        List<String> timestampsList = (DataGeneration.getColumnFromExcelFile(workbook, 1, 12));
        timestampsList.sort(Comparator.comparing(String::toString));
        Set<String> timestampUnique = new HashSet<String>(timestampsList);
        timestampUnique = timestampUnique.stream().sorted().collect(Collectors.toCollection(LinkedHashSet::new));
        inputStream.close();
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        ssh.authPublickey(username,
                ssh.loadKeys(publicKey, PasswordUtils.createOneOff(password.toCharArray())));
        for (String unique : timestampUnique) {
            System.out.println(unique);
            String trimmedUnique = unique.substring(0, 8);
            LocalDate date = LocalDate.parse(trimmedUnique, DateTimeFormatter.ofPattern("yyyyMMdd"));
            LocalDate lastDayOfMonth = date.withDayOfMonth(
                    date.getMonth().length(date.isLeapYear()));
            System.out.println(date.toString().replace("-", ""));
            System.out.println(lastDayOfMonth.toString().replace("-", ""));

            if (!modelId.equals("")) {
                runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_profiling.sh -processing_date "
                        + date.toString().replace("-", "") + " -output_mode parquet "
                        + "-profile_period all -domain \"AML_CB\" -data_source Transaction "
                        + "-orgUnit " + orgunit + " -modelID " + modelId + " -appConfigFile ./application.conf ");

                runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_detection.sh "
                        + "-beginDate " + date.toString() + " "
                        + "-endDate " + date.toString() + " -domain \"AML_CB\" "
                        + "-orgUnit " + orgunit + " -modelID " + modelId + " -appConfigFile ./application.conf");

                if (!(date == lastDayOfMonth)) {
                    runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_profiling.sh -processing_date "
                            + lastDayOfMonth.toString().replace("-", "") + " -output_mode parquet "
                            + "-profile_period all -domain \"AML_CB\" -data_source Transaction "
                            + "-orgUnit " + orgunit + " -modelID " + modelId + " -appConfigFile ./application.conf");

                    runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_detection.sh "
                            + "-beginDate " + lastDayOfMonth.toString() + " "
                            + "-endDate " + lastDayOfMonth.toString() + " -domain \"AML_CB\" "
                            + "-orgUnit " + orgunit + " -modelID " + modelId + " -appConfigFile ./application.conf");
                }
            } else {
                runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_profiling.sh -processing_date "
                        + date.toString().replace("-", "") + " -output_mode parquet "
                        + "-profile_period all -domain \"AML_CB\" -data_source Transaction "
                        + "-orgUnit " + orgunit + " -appConfigFile ./application.conf ");

                runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_detection.sh "
                        + "-beginDate " + date.toString() + " "
                        + "-endDate " + date.toString() + " -domain \"AML_CB\" "
                        + "-orgUnit " + orgunit + " -appConfigFile ./application.conf");

                if (!(date == lastDayOfMonth)) {
                    runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_profiling.sh -processing_date "
                            + lastDayOfMonth.toString().replace("-", "") + " -output_mode parquet "
                            + "-profile_period all -domain \"AML_CB\" -data_source Transaction "
                            + "-orgUnit " + orgunit + " -appConfigFile ./application.conf");

                    runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_detection.sh "
                            + "-beginDate " + lastDayOfMonth.toString() + " "
                            + "-endDate " + lastDayOfMonth.toString() + " -domain \"AML_CB\" "
                            + "-orgUnit " + orgunit + " -appConfigFile ./application.conf");
                }
            }
        }
        runCommandOnRemoteServer(ssh, scriptsRemoteFolder,
                "run_transaction_tagging.sh -orgUnit " + orgunit + " -appConfigFile ./application.conf ");

    }


    public void runAllGeneratedDsFiles(String scriptsRemoteFolder) throws Exception {
        FileInputStream inputStream = new FileInputStream(getInputExcelFile("DS"));
        Workbook workbook = WorkbookFactory.create(inputStream);
        String orgunit = workbook.getSheetAt(0).getRow(10).getCell(1).getStringCellValue();
        String modelId = workbook.getSheetAt(0).getRow(9)
                .getCell(1, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK).getStringCellValue();

        List<String> timestampsList = (DataGeneration.getColumnFromExcelFile(workbook, 1, 12));
        timestampsList.sort(Comparator.comparing(String::toString));
        Set<String> timestampUnique = new HashSet<String>(timestampsList);
        timestampUnique = timestampUnique.stream().sorted().collect(Collectors.toCollection(LinkedHashSet::new));
        inputStream.close();
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        ssh.authPublickey(username,
                ssh.loadKeys(publicKey, PasswordUtils.createOneOff(password.toCharArray())));
        for (String unique : timestampUnique) {
            System.out.println(unique);
            String trimmedUnique = unique.substring(0, 8);
            LocalDate date = LocalDate.parse(trimmedUnique, DateTimeFormatter.ofPattern("yyyyMMdd"));
            LocalDate lastDayOfMonth = date.withDayOfMonth(
                    date.getMonth().length(date.isLeapYear()));
            System.out.println(date.toString().replace("-", ""));
            System.out.println(lastDayOfMonth.toString().replace("-", ""));
            if (!modelId.equals("")) {
                runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_profiling.sh -processing_date "
                        + date.toString().replace("-", "") + " -output_mode parquet "
                        + "-profile_period all -domain \"SUSPICIOUS_ACTIVITY\" -data_source Transaction "
                        + "-orgUnit " + orgunit + " -modelID " + modelId + " -appConfigFile ./application.conf ");

                runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_detection.sh "
                        + "-beginDate " + date.toString() + " "
                        + "-endDate " + date.toString() + " -domain \"SUSPICIOUS_ACTIVITY\" "
                        + "-orgUnit " + orgunit + " -modelID " + modelId + " -appConfigFile ./application.conf");

                if (!(date == lastDayOfMonth)) {
                    runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_profiling.sh -processing_date "
                            + lastDayOfMonth.toString().replace("-", "") + " -output_mode parquet "
                            + "-profile_period all -domain \"SUSPICIOUS_ACTIVITY\" -data_source Transaction "
                            + "-orgUnit " + orgunit + " -modelID " + modelId + " -appConfigFile ./application.conf");

                    runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_detection.sh "
                            + "-beginDate " + lastDayOfMonth.toString() + " "
                            + "-endDate " + lastDayOfMonth.toString() + " -domain \"SUSPICIOUS_ACTIVITY\" "
                            + "-orgUnit " + orgunit + " -modelID " + modelId + " -appConfigFile ./application.conf");
                }
            } else {
                runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_profiling.sh -processing_date "
                        + date.toString().replace("-", "") + " -output_mode parquet "
                        + "-profile_period all -domain \"SUSPICIOUS_ACTIVITY\" -data_source Transaction "
                        + "-orgUnit " + orgunit + " -appConfigFile ./application.conf ");

                runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_detection.sh "
                        + "-beginDate " + date.toString() + " "
                        + "-endDate " + date.toString() + " -domain \"SUSPICIOUS_ACTIVITY\" "
                        + "-orgUnit " + orgunit + " -appConfigFile ./application.conf");

                if (!(date == lastDayOfMonth)) {
                    runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_profiling.sh -processing_date "
                            + lastDayOfMonth.toString().replace("-", "") + " -output_mode parquet "
                            + "-profile_period all -domain \"SUSPICIOUS_ACTIVITY\" -data_source Transaction "
                            + "-orgUnit " + orgunit + " -appConfigFile ./application.conf");

                    runCommandOnRemoteServer(ssh, scriptsRemoteFolder, "run_detection.sh "
                            + "-beginDate " + lastDayOfMonth.toString() + " "
                            + "-endDate " + lastDayOfMonth.toString() + " -domain \"SUSPICIOUS_ACTIVITY\" "
                            + "-orgUnit " + orgunit + " -appConfigFile ./application.conf");
                }
            }
        }
        runCommandOnRemoteServer(ssh, scriptsRemoteFolder,
                "run_transaction_tagging.sh -orgUnit " + orgunit + " -appConfigFile ./application.conf ");

    }

    String getFileContentFromSstp() throws Exception {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        ssh.authPublickey(username,
                ssh.loadKeys(publicKey, PasswordUtils.createOneOff(password.toCharArray())));
        String localPath = getLocalDataGenerationPath();
        FileInputStream inputStream = new FileInputStream(getInputExcelFile("CB"));
        Workbook workbook = WorkbookFactory.create(inputStream);
        String orgunit = workbook.getSheetAt(0).getRow(10).getCell(1).getStringCellValue();
        inputStream.close();
        ssh.newSCPFileTransfer()
                .download("/opt/netrevealHome/data/acquisition" + orgunit + "/endofday" + orgunit + ".txt",
                        localPath);
        final String data = readFileAsString(localPath + "endofday" + orgunit + ".txt");
        File file = new File(localPath + "endofday" + orgunit + ".txt");
        if (file.delete()) {
            System.out.println(file.getName() + " deleted");
        } else {
            System.out.println(file.getName() + " delete Failed");
        }
        ssh.disconnect();
        ssh.close();
        return data;
    }

    String getDsFileContentFromSstp() throws Exception {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        ssh.authPublickey(username,
                ssh.loadKeys(publicKey, PasswordUtils.createOneOff(password.toCharArray())));
        String localPath = getLocalDataGenerationPath();
        FileInputStream inputStream = new FileInputStream(getInputExcelFile("DS"));
        Workbook workbook = WorkbookFactory.create(inputStream);
        String orgunit = workbook.getSheetAt(0).getRow(10).getCell(1).getStringCellValue();
        inputStream.close();
        ssh.newSCPFileTransfer()
                .download("/opt/netrevealHome/data/acquisition" + orgunit + "/endofday" + orgunit + ".txt",
                        localPath);
        final String data = readFileAsString(localPath + "endofday" + orgunit + ".txt");
        File file = new File(localPath + "endofday" + orgunit + ".txt");
        if (file.delete()) {
            System.out.println(file.getName() + " deleted");
        } else {
            System.out.println(file.getName() + " delete Failed");
        }
        ssh.disconnect();
        ssh.close();
        return data;
    }

    public void uploadFileToWaitingFolderAndWaitForProcessToFinish(String localDirectory,
                                                                   String uploadDir) throws Exception {
        FileInputStream inputStream = new FileInputStream(getInputExcelFile("CB"));
        Workbook workbook = WorkbookFactory.create(inputStream);
        final String orgunit = workbook.getSheetAt(0).getRow(10).getCell(1).getStringCellValue();
        inputStream.close();
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        ssh.authPublickey(username,
                ssh.loadKeys(publicKey, PasswordUtils.createOneOff(password.toCharArray())));
        SFTPClient sftp = (ssh.newSFTPClient());
        sftp.getFileTransfer().setPreserveAttributes(false);
        sftp.put(
                localDirectory + "/" + scenarioDataContainer.getValue("CbTransactionsFileName"),
                uploadDir + "/" + scenarioDataContainer.getValue("CbTransactionsFileName"));
        sftp.put(
                localDirectory + "/endofday" + orgunit + ".txt",
                getIspSmbdAcquisitionFolder() + "/endofday" + orgunit + ".txt");
        File fileInDoneFolder = new File(getDoneFolderPath() + "/"
                + scenarioDataContainer.getValue("CbTransactionsFileName"));
        waitForFileToExist(fileInDoneFolder, 120);
        File fileInBadFolder = new File(getIspBadFolderPath() + "/"
                + scenarioDataContainer.getValue("CbTransactionsFileName"));
        if (fileInBadFolder.exists()) {
            throw new Exception();
        }
        Files.deleteIfExists(Paths.get(
                localDirectory + "/" + scenarioDataContainer.getValue("CbTransactionsFileName")));
        ssh.disconnect();
        ssh.close();
    }

    private void waitForFileToExist(File file, int timeout) throws InterruptedException {
        int i = 0;
        while (!file.exists() && i < timeout) {
            Thread.sleep(1000);
            i++;
        }
    }

    private String getInputExcelFile(String type){
        String downloadDirectory = System.getProperty("user.dir")
                + File.separator + "TestFiles\\DataAquisition\\temp\\" + type;
        File[] directory = new File(downloadDirectory).listFiles();
        String filename = "";
        assert directory != null;
        for (File file : directory) {
            if (file.isFile()) {
                filename = (file.getName());
            }
        }
        return (System.getProperty("user.dir")
                + File.separator + "TestFiles\\DataAquisition\\temp\\" + type + File.separator + filename);
    }

    public void uploadFileToWaitingFolder(String localDirectory, String uploadDir) throws Exception {
        FileInputStream inputStream = new FileInputStream(getInputExcelFile("CB"));
        Workbook workbook = WorkbookFactory.create(inputStream);
        final String orgunit = workbook.getSheetAt(0).getRow(10).getCell(1).getStringCellValue();
        inputStream.close();
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        ssh.authPublickey(username,
                ssh.loadKeys(publicKey, PasswordUtils.createOneOff(password.toCharArray())));
        SFTPClient sftp = (ssh.newSFTPClient());
        sftp.getFileTransfer().setPreserveAttributes(false);
        uploadAllFilesFromFolderToSsh((localDirectory + "/temp/batch/"), uploadDir);
        sftp.put(
                localDirectory + "/endofday" + orgunit + ".txt",
                getIspSmbdAcquisitionFolder() + orgunit + "/endofday" + orgunit + ".txt");
        ssh.disconnect();
        ssh.close();
    }

    public void uploadDsFileToWaitingFolder(String localDirectory, String uploadDir) throws Exception {
        FileInputStream inputStream = new FileInputStream(getInputExcelFile("DS"));
        Workbook workbook = WorkbookFactory.create(inputStream);
        final String orgunit = workbook.getSheetAt(0).getRow(10).getCell(1).getStringCellValue();
        inputStream.close();
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        ssh.authPublickey(username,
                ssh.loadKeys(publicKey, PasswordUtils.createOneOff(password.toCharArray())));
        SFTPClient sftp = (ssh.newSFTPClient());
        sftp.getFileTransfer().setPreserveAttributes(false);
        uploadAllFilesFromFolderToSsh((localDirectory + "/temp/batch/"), uploadDir);
        System.out.println(localDirectory + "/endofday" + orgunit + ".txt");
        System.out.println(getIspSmbdAcquisitionFolder() + orgunit + "/endofday" + orgunit + ".txt");
        sftp.put(
                localDirectory + "/endofday" + orgunit + ".txt",
                getIspSmbdAcquisitionFolder() + orgunit + "/endofday" + orgunit + ".txt");
        ssh.disconnect();
        ssh.close();
    }

    private List<String> getAllFilenamesFromFolder(String pathToFolder) {

        try (Stream<Path> walk = Files.walk(Paths.get(pathToFolder))) {

            return walk.map(Path::toString)
                    .filter(f -> f.endsWith(".txt")).collect(Collectors.toList());

        } catch (IOException e) {
            e.printStackTrace();
        }
        return null;
    }

    private void uploadAllFilesFromFolderToSsh(String pathToFolder, String uploadDir) throws IOException {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        ssh.authPublickey(username,
                ssh.loadKeys(publicKey, PasswordUtils.createOneOff(password.toCharArray())));
        SFTPClient sftp = (ssh.newSFTPClient());
        sftp.getFileTransfer().setPreserveAttributes(false);
        List<String> folder = getAllFilenamesFromFolder(pathToFolder);
        assert folder != null;
        System.out.println("Upload Start");
        for (String file : folder) {
            String filename = file.substring(file.lastIndexOf("\\"));
            System.out.println((uploadDir + filename).replace("\\", "/"));
            sftp.put((file),
                    (uploadDir + filename).replace("\\", "/"));
        }
        ssh.disconnect();
        ssh.close();
    }

    public void uploadFileToHortonworksFolder(String localPath, String uploadDir) throws IOException {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        ssh.authPublickey(username,
                ssh.loadKeys(publicKey, PasswordUtils.createOneOff(password.toCharArray())));
        SFTPClient sftp = (ssh.newSFTPClient());
        sftp.getFileTransfer().setPreserveAttributes(false);
        System.out.println("HORTON");
        FileInputStream inputStream = new FileInputStream(getInputExcelFile("CB"));
        Workbook workbook = WorkbookFactory.create(inputStream);
        String orgunit = workbook.getSheetAt(0).getRow(10).getCell(1).getStringCellValue();
        uploadDir = uploadDir + "/data_" + orgunit;
        inputStream.close();
        uploadAllFilesFromFolderToSsh((localPath), uploadDir);

        List<String> folder = getAllFilenamesFromFolder(localPath);
        assert folder != null;
        for (String file : folder) {
            String filename = file.substring(file.lastIndexOf("\\")).replace("\\", "");
            runCmdOnRemoteServer(ssh,
                    "hdfs dfs -put " + filename + " /data/GN/GNET0/spark/conf/cb/transactions/data_" + orgunit);
            runCmdOnRemoteServer(ssh,
                    "cd /sparkapp/GNET0/smbd/smbdcb/conf/cb/transactions/data_" + orgunit + " && nohup hdfs dfs "
                            + "-put " + filename
                            + " /data/GN/GNET0/spark/conf/cb/transactions/data_" + orgunit + " &");
            runCmdOnRemoteServer(ssh,
                    "hdfs dfs -ls /data/GN/GNET0/spark/conf/cb/transactions/data_" + orgunit);
        }
        ssh.disconnect();
        ssh.close();
    }

    public void uploadDsFileToHortonworksFolder(String localPath, String uploadDir) throws IOException {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        ssh.authPublickey(username,
                ssh.loadKeys(publicKey, PasswordUtils.createOneOff(password.toCharArray())));
        SFTPClient sftp = (ssh.newSFTPClient());
        sftp.getFileTransfer().setPreserveAttributes(false);
        System.out.println("HORTON");
        FileInputStream inputStream = new FileInputStream(getInputExcelFile("DS"));
        Workbook workbook = WorkbookFactory.create(inputStream);
        String orgunit = workbook.getSheetAt(0).getRow(10).getCell(1).getStringCellValue();
        uploadDir = uploadDir + "/data_" + orgunit;
        inputStream.close();
        uploadAllFilesFromFolderToSsh((localPath), uploadDir);

        List<String> folder = getAllFilenamesFromFolder(localPath);
        assert folder != null;
        for (String file : folder) {
            String filename = file.substring(file.lastIndexOf("\\")).replace("\\", "");
            runCmdOnRemoteServer(ssh,
                    "hdfs dfs -put " + filename + " /data/GN/GNET0/spark/conf/aml/transactions/data_" + orgunit);
            runCmdOnRemoteServer(ssh,
                    "cd /sparkapp/GNET0/smbd/smbd/conf/aml/transactions/data_" + orgunit + " && nohup hdfs dfs "
                            + "-put " + filename
                            + " /data/GN/GNET0/spark/conf/aml/transactions/data_" + orgunit + " &");
            runCmdOnRemoteServer(ssh,
                    "hdfs dfs -ls /data/GN/GNET0/spark/conf/aml/transactions/data_" + orgunit);
        }
        ssh.disconnect();
        ssh.close();
    }
}