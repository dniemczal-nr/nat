package com.netreveal.support;

import com.jcraft.jsch.*;

public class RemoteServerConnection {

    JSch jsch = new JSch();
    Session session = null;

    public Session setConnection(String username, String host, int port, String privKeyPath) {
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
            return session;
        } catch (JSchException e) {
            throw new RuntimeException(e.getMessage());
        }
    }

    public void putFileInRemoteDirectory(String sourceFilePath, String remoteDirectoryPath) {
        try {
            ChannelSftp sftpChannel = (ChannelSftp) session.openChannel("sftp");
            sftpChannel.connect();
            System.out.println("SFTP CHANNEL CONNECTED");
            sftpChannel.cd(remoteDirectoryPath);
            sftpChannel.put(sourceFilePath, remoteDirectoryPath);
            System.out.println("File properly put in a remote directory.");
            /*
            //USEFUL - checking contents of specified path:

            Vector<ChannelSftp.LsEntry> entries = sftpChannel.ls("./");
            System.out.println("Entries in this directory:");
            for (ChannelSftp.LsEntry entry : entries) {
                System.out.println(entry.getFilename());
            }
            */
            sftpChannel.disconnect();
            session.disconnect();
        } catch (JSchException e) {
            throw new RuntimeException(e.getMessage());
        } catch (SftpException e) {
            throw new RuntimeException(e.getMessage());
        }
    }
}
