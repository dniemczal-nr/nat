package com.netreveal.support;

import net.schmizz.sshj.sftp.RemoteResourceInfo;
import net.schmizz.sshj.sftp.SFTPClient;

import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class NorkomlogUtils {

    private static final Pattern Startp = Pattern.compile(".*INFO + .*Record 0: *");
    private static final Pattern NewSeq = Pattern.compile(".*INFO + .*Record \\d+: *");
    private static final Pattern Endp = Pattern.compile(".*reserved.messageId = (.*)");
    private static final Pattern Ignorep = Pattern.compile(
            "((\\d+)-)+\\d\\d ((\\d){2}:)*\\d\\d,\\d{3} * " + "[A-Z]{2,12} .*");
    private static final Pattern NewDsfp = Pattern.compile(" *(.+) = (.*|\\n)");
    private static List<TransformedSwiftMessage> TransformedSwiftMessages = new ArrayList<>();
    private String logFileName;
    private String messageName;
    private List<String> messagesFilesNames;
    private SshClient sshClient;

    public List<String> getMessagesFilesNames() {
        return messagesFilesNames;
    }

    public void setMessagesFilesNames(List<String> messagesFilesNames) {
        this.messagesFilesNames = messagesFilesNames;
    }

    public void setMessageName(String msgName) {
        messageName = msgName;
    }

    public String getLogFileName() {
        return logFileName;
    }

    public void setLogFileName(String logFileName) {
        this.logFileName = logFileName;
    }

    public void getLogFromServer(String saveTo) throws IOException {
        sshClient.downloadFileFromTheServer("norkom.log", saveTo, "/opt/NorkomConfig_QA_CM_version/logs");
        //        SSHClient ssh = new SSHClient();
        //        SFTPClient sftp = null;
        //        try {
        //            ssh.addHostKeyVerifier(new PromiscuousVerifier());
        //            ssh.connect(Config.getMqHostName());
        //            ssh.authPassword("weblogic", "weblogic");
        //            sftp = ssh.newSFTPClient();
        //            if (Config.getAppHostName().equals("vml-0224")) {
        //                String logPath = getQALogPath(sftp);
        //                sftp.get(logPath, saveTo);
        //            } else {
        //                sftp.get(Config.getNorkomLogPath() + "/norkom.log", saveTo);
        //            }
        //        } finally {
        //            if (sftp != null) {
        //                sftp.close();
        //            }
        //            ssh.disconnect();
        //        }
    }

    private String getQALogPath(SFTPClient sftp) throws IOException {
        String configDirectory = sftp.ls("/opt", (resource) -> resource.getName().contains("NorkomConfig_QA")).stream()
                .map(RemoteResourceInfo::getName).sorted(Comparator.comparingInt(this::extractInt))
                .reduce((__, result) -> result).orElse("");
        return "/opt/" + configDirectory + "/logs/norkom.log";
    }

    private int extractInt(String s) {
        String num = s.replaceAll("\\D", "");
        return num.isEmpty() ? 0 : Integer.parseInt(num);
    }

    public void setTransformedSwiftMessagesFromFile() throws IOException {
        Action lastAction = Action.End;
        BufferedReader reader = new BufferedReader(new FileReader(logFileName));
        String line = reader.readLine();
        String dsField = "";
        int seq = 0;
        while (line != null) {
            Matcher m = Startp.matcher(line);
            if (m.matches() && lastAction == Action.End) {
                TransformedSwiftMessages.add(0, new TransformedSwiftMessage());
                TransformedSwiftMessages.get(0).addNewSequence();
                lastAction = Action.Start;
                m.reset();
            } else if (m.usePattern(NewSeq).matches() && lastAction != Action.End) {
                TransformedSwiftMessages.get(0).addNewSequence();
                lastAction = Action.NewSeq;
                m.reset();
                seq++;
            } else if (m.usePattern(Ignorep).matches()) {
                m.reset();
            } else if (m.usePattern(Endp).matches() && lastAction != Action.End) {
                TransformedSwiftMessages.get(0).setMsgID(m.group(1));
                lastAction = Action.End;
                m.reset();
                seq = 0;
            } else if (m.usePattern(NewDsfp).matches() && lastAction != Action.End) {
                TransformedSwiftMessages.get(0).setDataSourceFieldValue(seq, m.group(1), m.group(2));
                lastAction = Action.NewDsf;
                dsField = m.group(1);
                m.reset();
            } else if (lastAction == Action.NewDsf) {
                TransformedSwiftMessages.get(0).setDataSourceFieldValue(seq, dsField, line);
            }
            line = reader.readLine();
        }
    }

    private TransformedSwiftMessage getSwiftMsgByID(String msgID) {
        for (TransformedSwiftMessage msg : TransformedSwiftMessages) {
            if (msg.getMsgID().equals(msgID)) {
                return msg;
            }
        }
        return null;
    }

    public boolean checkIfMessagesAreOnTheList(List<String> list) {
        boolean trigger = true;
        for (String msgID : list) {
            if (getSwiftMsgByID(msgID) == null) {
                trigger = false;
                System.out.println("Message with ID: " + msgID + " is not on the list");
            }
        }
        return trigger;
    }

    public boolean checkTransformationOfMessage(List<Map<String, String>> list) {
        boolean trigger = true;
        for (Map<String, String> row : list) {
            String msgDataSourceValue = "";
            String msgID = Optional.ofNullable(messageName).orElse("") + row.get("msgID");
            String dsField = row.get("data source field");
            String dsValue = Optional.ofNullable(row.get("data source value")).orElse("").trim();
            String tag = row.get("tag and option");
            int seq = Integer.parseInt(row.get("seq"));
            TransformedSwiftMessage msg = getSwiftMsgByID(msgID);
            if (msg != null) {
                msgDataSourceValue = msg.getValueOfDataSourceField(seq, dsField).trim();
            }
            if (!msgDataSourceValue.equals(dsValue)) {
                trigger = false;
                System.out.println(msgID + " | " + tag + " | " + dsField + " have wrong value: " + msgDataSourceValue);
                System.out.println("Proper Value: " + dsValue);
            }
        }
        return trigger;
    }

    public enum Action {
        Start, NewDsf, End, NewSeq
    }
}