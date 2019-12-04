package com.netreveal.support;

import com.jcraft.jsch.*;
import com.util.Config;

import java.io.File;
import java.io.InputStream;

public class ServerOperations {
    public Session configureAuthentication() {
        JSch jsch = new JSch();
        Session session = null;
        String privateKeyPath = new File("src/test/resources/certs/PRJ-AXAGC-keypair.ppk").getAbsolutePath();
        System.out.println(privateKeyPath);
        try {
            jsch.addIdentity(privateKeyPath);
            String path = new File("src/test/resources/config/known_hosts").getAbsolutePath();
            System.out.println(path);
            jsch.setKnownHosts(path);
            session = jsch.getSession(Config.getServerQAUserName(), Config.getServerQAHostName());
            session.setPassword(Config.getServerQAPassword());
            session.setConfig("PreferredAuthentications", "publickey,password");
            java.util.Properties config = new java.util.Properties();
            config.put("StrictHostKeyChecking", "yes");
            session.setConfig(config);
            return session;
        } catch (JSchException e) {
            throw new RuntimeException("Failed to create Jsch Session object.", e);
        }
    }

    public void connectToRemoteHostAndExecuteCommand(Session session) {
        String command = "touch /tmp/qatest.out";
        try {
            session.connect();
            Channel channel = session.openChannel("exec");
            ((ChannelExec) channel).setCommand(command);
            ((ChannelExec) channel).setPty(false);
            channel.setInputStream(null);
            ((ChannelExec) channel).setErrStream(System.err);
            InputStream in = channel.getInputStream();
            channel.connect();

            byte[] tmp = new byte[1024];
            while (true) {
                while (in.available() > 0) {
                    int i = in.read(tmp, 0, 1024);
                    if (i < 0) {
                        break;
                    }
                    System.out.print(new String(tmp, 0, i));
                }
                if (channel.isClosed()) {
                    if (in.available() > 0) {
                        continue;
                    }
                    System.out.println("exit-status: " + channel.getExitStatus());
                    break;
                }
                try {
                    Thread.sleep(1000);
                } catch (Exception ee) {
                    System.out.println(ee.toString());
                }
            }
            channel.disconnect();
            session.disconnect();
        } catch (Exception e) {
            System.out.println(e.toString());
        }
    }
}
