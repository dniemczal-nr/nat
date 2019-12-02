package com.netreveal.support;

import com.jcraft.jsch.*;

public class ServerOperations {
    public Session configureAuthentication(String username, String host, int port) {
        JSch jsch = new JSch();
        Session session = null;
        String privateKeyPath = "certs\\PRJ-AXAGC-keypair.ppk";
        try {
            jsch.addIdentity(privateKeyPath);
            session = jsch.getSession(username, host, port);
            session.setConfig("PreferredAuthentications", "publickey,keyboard-interactive,password");
            java.util.Properties config = new java.util.Properties();
            config.put("StrictHostKeyChecking", "yes");
            session.setConfig(config);
            return session;
        } catch (JSchException e) {
            throw new RuntimeException("Failed to create Jsch Session object.", e);
        }
    }

    public void connectToRemoteHostAndExecuteCommand(Session session) {
        String command = "echo \"Sit down, relax, mix yourself a drink and enjoy the show...\" >> /tmp/test.out";
        try {
            session.connect();
            Channel channel = session.openChannel("exec");
            ((ChannelExec) channel).setCommand(command);
            ((ChannelExec) channel).setPty(false);
            channel.connect();
            channel.disconnect();
            session.disconnect();
        } catch (JSchException e) {
            throw new RuntimeException("Error during SSH command execution. Command: " + command);
        }
    }
}
