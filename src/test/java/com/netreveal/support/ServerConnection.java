package com.netreveal.support;

import com.util.Config;
import net.schmizz.sshj.SSHClient;
import net.schmizz.sshj.sftp.SFTPClient;
import net.schmizz.sshj.transport.verification.PromiscuousVerifier;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Collections;
import java.util.List;

public class ServerConnection {

    public void startBatchProcessingForExternalAlerts(boolean isFileCorrect) throws Exception {
        SSHClient ssh = new SSHClient();
        SFTPClient sftp = null;
        try {
            ssh.addHostKeyVerifier(new PromiscuousVerifier());
            ssh.connect(Config.getServerIp());
            ssh.authPublickey("centos", "./src/test/resources/config/PRJ-BGL-KEY.ppk");
            sftp = ssh.newSFTPClient();
            downloadEndOfDayFileFromServer(sftp);
            String endOfDay = getEndOfDayValueFromFile();
            String newEndOfDay = getNewEndOfDateValue(endOfDay);
            pushExternalAlertsFileToServer(sftp, isFileCorrect, newEndOfDay);
            updateEndOfDayFile(newEndOfDay);
            pushEndOfDayFileToServer(sftp);
        } finally {
            if (sftp != null) {
                sftp.close();
            }
            ssh.disconnect();
        }
    }

    private void downloadEndOfDayFileFromServer(SFTPClient sftp) throws IOException {
        sftp.get("/opt/BGL_FRONT/data/acquisition/endofday.txt",
                "./target");
    }

    private String getEndOfDayValueFromFile() throws Exception {
        List<String> lines = Collections.emptyList();
        try {
            lines = Files.readAllLines(Paths.get("target/endofday.txt"), StandardCharsets.UTF_8);
        } catch (IOException e) {
            e.printStackTrace();
        }
        if (lines.size() < 1) {
            throw new Exception("The endofday.txt file contains not lines!");
        }
        return lines.get(0);
    }

    private String getNewEndOfDateValue(String endOfDay) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyyMMdd");
        Calendar calendar = Calendar.getInstance();
        try {
            calendar.setTime(simpleDateFormat.parse(endOfDay));
        } catch (ParseException e) {
            e.printStackTrace();
        }
        calendar.add(Calendar.DATE, 1);
        return simpleDateFormat.format(calendar.getTime());
    }

    private void updateEndOfDayFile(String endOfDay) throws IOException {
        Files.write(Paths.get("target/endofday.txt"), (endOfDay + "\n").getBytes());
    }

    private void pushExternalAlertsFileToServer(SFTPClient sftp, boolean isFileCorrect, String endOfDay)
            throws IOException {
        if (isFileCorrect) {
            sftp.put("./src/test/resources/testFiles/EXTERNAL_ALERT_OK.txt",
                    "/opt/BGL_FRONT/data/acquisition/waiting/EXTERNAL_ALERT_" + endOfDay + ".txt");
        } else {
            sftp.put("./src/test/resources/testFiles/EXTERNAL_ALERT_BAD.txt",
                    "/opt/BGL_FRONT/data/acquisition/waiting/EXTERNAL_ALERT_" + endOfDay + ".txt");
        }
    }

    private void pushEndOfDayFileToServer(SFTPClient sftp) throws IOException {
        sftp.put("./target/endofday.txt",
                "/opt/BGL_FRONT/data/acquisition/endofday.txt");
    }

    public boolean isFileProcessedCorrectly() throws Exception {
        boolean isProcessedCorrectly = false;
        String endOfDay = getEndOfDayValueFromFile();
        SSHClient ssh = new SSHClient();
        SFTPClient sftp = null;
        try {
            ssh.addHostKeyVerifier(new PromiscuousVerifier());
            ssh.connect(Config.getServerIp());
            ssh.authPublickey("centos", "./src/test/resources/config/PRJ-BGL-KEY.ppk");
            sftp = ssh.newSFTPClient();
            isProcessedCorrectly = !isFileVisibleInWaitingDirectory(sftp, endOfDay)
                    && isFileVisibleInDoneDirectory(sftp, endOfDay)
                    && !isFileVisibleInBadDirectory(sftp, endOfDay);
        } finally {
            if (sftp != null) {
                sftp.close();
            }
            ssh.disconnect();
        }
        return isProcessedCorrectly;
    }

    private boolean isFileVisibleInDoneDirectory(SFTPClient sftp, String endOfDay) {
        try {
            sftp.get("/opt/BGL_FRONT/data/acquisition/dome/EXTERNAL_ALERT_" + endOfDay + ".txt",
                    "./target");
            return true;
        } catch (IOException e) {
            return false;
        }
    }

    private boolean isFileVisibleInWaitingDirectory(SFTPClient sftp, String endOfDay) {
        try {
            sftp.get("/opt/BGL_FRONT/data/acquisition/waiting/EXTERNAL_ALERT_" + endOfDay + ".txt",
                    "./target");
            return true;
        } catch (IOException e) {
            return false;
        }
    }

    private boolean isFileVisibleInBadDirectory(SFTPClient sftp, String endOfDay) {
        try {
            sftp.get("/opt/BGL_FRONT/data/acquisition/bad/EXTERNAL_ALERT_" + endOfDay + ".txt",
                    "./target");
            sftp.get("/opt/BGL_FRONT/data/acquisition/bad/EXTERNAL_ALERT_" + endOfDay + ".txt_reason",
                    "./target");
            return true;
        } catch (IOException e) {
            return false;
        }
    }
}
