package com.netreveal.support;

import com.jcraft.jsch.*;

import java.util.concurrent.TimeUnit;

public class RemoteServerConnection {

    private JSch jsch = new JSch();
    private Session session = null;
    private ChannelSftp sftpChannel = null;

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
            System.out.println("SFTP CHANNEL CONNECTED");
        } catch (JSchException e) {
            throw new RuntimeException(e);
        }

    }

    public void disconnectSftpChannel() {
        sftpChannel.disconnect();
    }

    public void putFileInRemoteDirectory(String sourceFilePath, String remoteDirectoryPath) {
        try {
            sftpChannel.cd(remoteDirectoryPath);
            sftpChannel.put(sourceFilePath, remoteDirectoryPath);
            System.out.println("Put file in a remote directory - SUCCESS");
            /*
            //USEFUL - checking contents of specified path:

            Vector<ChannelSftp.LsEntry> entries = sftpChannel.ls("./");
            System.out.println("Entries in this directory:");
            for (ChannelSftp.LsEntry entry : entries) {
                System.out.println(entry.getFilename());
            }
            */
        } catch (SftpException e) {
            throw new RuntimeException(e.getMessage());
        }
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
                    throw new RuntimeException(e.getMessage());
                } else {
                    System.out.println("Checking if the file: " + fullPath + " exists - attempt No: " + count);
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
            System.out.println("File to be removed: " + fileToRemovePath);
            sftpChannel.rm(fileToRemovePath);
            System.out.println("Remove file from the remote directory - SUCCESS");
        } catch (SftpException e) {
            throw new RuntimeException(e.getMessage());
        }
    }
}

