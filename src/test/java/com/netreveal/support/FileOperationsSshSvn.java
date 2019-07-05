package com.netreveal.support;

import net.schmizz.sshj.SSHClient;
import net.schmizz.sshj.common.IOUtils;
import net.schmizz.sshj.connection.channel.direct.Session;
import net.schmizz.sshj.sftp.RemoteResourceInfo;
import net.schmizz.sshj.sftp.SFTPClient;
import net.schmizz.sshj.transport.verification.PromiscuousVerifier;
import org.tmatesoft.svn.core.SVNDirEntry;
import org.tmatesoft.svn.core.SVNException;
import org.tmatesoft.svn.core.SVNProperties;
import org.tmatesoft.svn.core.SVNURL;
import org.tmatesoft.svn.core.auth.ISVNAuthenticationManager;
import org.tmatesoft.svn.core.internal.io.dav.DAVRepositoryFactory;
import org.tmatesoft.svn.core.io.SVNRepository;
import org.tmatesoft.svn.core.io.SVNRepositoryFactory;
import org.tmatesoft.svn.core.wc.SVNWCUtil;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardOpenOption;
import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;

import static com.util.Config.*;

public class FileOperationsSshSvn {

    public void uploadFileToTheServer(String hostname, String username, String password, String filename,
                                      String localDirectory, String remoteDirectory) throws IOException {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        try {
            ssh.authPassword(username, password);
            ssh.newSCPFileTransfer().upload(localDirectory + "/" + filename,
                    remoteDirectory + "/" + filename);
        } finally {
            ssh.disconnect();
            ssh.close();
        }
    }

    private void waitForFileToBeProcessed(SSHClient ssh, String filename, String remoteDirectory) throws IOException {
        SFTPClient sftpClient = ssh.newSFTPClient();
        long waitTime = 3600000;
        long timeout = System.currentTimeMillis() + waitTime;
        while (System.currentTimeMillis() < timeout) {
            List<RemoteResourceInfo> files =
                    sftpClient.ls(remoteDirectory, (resource) -> resource.getName()
                            .contains(filename));
            if (files.isEmpty()) {
                break;
            }
        }
    }

    public File createFolder(String localDirectory) {
        File dir = new File(localDirectory);
        dir.mkdir();
        return dir;
    }

    public File createTxtFileAndFillItWithTextFromFileFromSvn(
            String filename, String localDirectory) throws IOException {
        String absoluteTempFilenamePath = localDirectory + "/" + filename;
        File txtFile = new File(absoluteTempFilenamePath);
        txtFile.createNewFile();
        String message = getContentFromFileFromSvn(filename);
        Files.write(Paths.get(txtFile.toURI()), message.getBytes(), StandardOpenOption.APPEND);
        return txtFile;
    }

    public void deleteFile(String filename) {
        File file = new File(filename);
        file.delete();
    }

    private String getFileContentFromSvn(Collection entries, Map fileProperties,
                                         SVNRepository repository, String filename) throws IOException, SVNException {
        String message = "";
        for (Object entry : entries) {
            SVNDirEntry file = (SVNDirEntry) entry;
            if (file.getName().equals(filename)) {
                ByteArrayOutputStream baos = new ByteArrayOutputStream();
                repository.getFile(file.getName(), -1, SVNProperties.wrap(fileProperties), baos);
                message = baos.toString();
                baos.close();
                return message;
            }
        }
        return message;
    }

    public String getContentFromFileFromSvn(String filename) {
        DAVRepositoryFactory.setup();
        String username = getSvnUsername();
        String password = getSvnPassword();
        String directory = getSvnSmbdTestdataDirectory();
        String content = "";
        try {
            SVNRepository repository = SVNRepositoryFactory.create(SVNURL.parseURIEncoded(directory));
            ISVNAuthenticationManager authManager = SVNWCUtil.createDefaultAuthenticationManager(username,
                    password.toCharArray());
            repository.setAuthenticationManager(authManager);
            Map fileProperties = new HashMap();
            Collection entries = repository.getDir("", -1, null, (Collection) null);
            content = getFileContentFromSvn(entries, fileProperties, repository, filename);
        } catch (SVNException | IOException e) {
            e.printStackTrace();
        }
        return content;
    }

    public String getContentFromFileFromSvn(String filename, String directory) {
        DAVRepositoryFactory.setup();
        String username = getSvnUsername();
        String password = getSvnPassword();
        String content = "";
        try {
            SVNRepository repository = SVNRepositoryFactory.create(SVNURL.parseURIEncoded(directory));
            ISVNAuthenticationManager authManager = SVNWCUtil.createDefaultAuthenticationManager(username,
                    password.toCharArray());
            repository.setAuthenticationManager(authManager);
            Map fileProperties = new HashMap();
            Collection entries = repository.getDir("", -1, null, (Collection) null);
            content = getFileContentFromSvn(entries, fileProperties, repository, filename);
        } catch (SVNException | IOException e) {
            e.printStackTrace();
        }
        return content;
    }

    private void runScript(SSHClient ssh, String scriptname) throws IOException {
        Session session = ssh.startSession();
        Session.Command makeFileExecutable = session.exec("chmod +x " + getNordeaSmbdBinDirectory() + "/" + scriptname);
        System.out.println(IOUtils.readFully(makeFileExecutable.getInputStream()).toString());
        makeFileExecutable.join(10, TimeUnit.SECONDS);
        session = ssh.startSession();
        Session.Command runScript = session.exec(  "nohup cd " + getNordeaSmbdBinDirectory() + " | ./" + scriptname);
        System.out.println(IOUtils.readFully(runScript.getInputStream()).toString());
    }

    public void loginToRemoteServerAndRunCommand(String hostname, String username, String password, String scriptname)
            throws IOException {
        SSHClient ssh = new SSHClient();
        ssh.addHostKeyVerifier(new PromiscuousVerifier());
        ssh.connect(hostname);
        try {
            ssh.authPassword(username, password);
            runScript(ssh, scriptname);
        } finally {
            ssh.disconnect();
            ssh.close();
        }
    }
}
