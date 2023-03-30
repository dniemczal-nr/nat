package com.netreveal.support;

import com.jcraft.jsch.ChannelExec;
import com.jcraft.jsch.JSch;
import com.jcraft.jsch.JSchException;
import com.jcraft.jsch.Session;

import java.io.IOException;
import java.io.InputStream;

public class Ssh {

    public static String sendSshCommand(String username, String host, int port, String privateKeyPath, String command) {
        JSch jsch = new JSch();
        Session session = null;
        try {
            jsch.addIdentity(privateKeyPath);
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
