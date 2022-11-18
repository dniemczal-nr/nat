package com.netreveal.support;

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
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardOpenOption;
import java.util.*;

import static com.google.common.truth.Truth.assertThat;
import static com.util.Config.*;

public class SvnClient {

    private static final String username = getSvnUsername();
    private static final String password = getSvnPassword();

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

    public void checkIfAtMessageFromSvnIsNotEmpty(String filename) {
        assertThat(!(getMessageFromFileFromSvn(filename)).isEmpty()).isTrue();
    }

    public String getAtMessageFromFileFromSvn(String filename) {
        DAVRepositoryFactory.setup();
        String directory = getSvnAtMessageDirectory();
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

    public void checkIfMessageFromSvnIsNotEmpty(String filename) {
        assertThat(!(getMessageFromFileFromSvn(filename)).isEmpty()).isTrue();
    }

    public String getMessageFromFileFromSvn(String filename) {
        DAVRepositoryFactory.setup();
        String directory = getSvnMessageDirectory();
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

    public String getMessageFromFileFromSvn(String filename, String directory) {
        DAVRepositoryFactory.setup();
        String content = "";
        try {
            SVNRepository repository = SVNRepositoryFactory
                    .create(SVNURL.parseURIEncoded(getSvnMessageDirectory(directory)));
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

    public List<MqMessage> getMessagesFromFileFromSvn(List<String> filenames) {
        DAVRepositoryFactory.setup();
        String directory = getSvnMessageDirectory();
        List<MqMessage> mqMessages = new LinkedList<>();
        try {
            SVNRepository repository = SVNRepositoryFactory.create(SVNURL.parseURIEncoded(directory));
            ISVNAuthenticationManager authManager = SVNWCUtil.createDefaultAuthenticationManager(username,
                    password.toCharArray());
            repository.setAuthenticationManager(authManager);
            Map fileProperties = new HashMap();
            Collection entries = repository.getDir("", -1, null, (Collection) null);
            for (String name : filenames) {
                mqMessages.add(new MqMessage(getFileContentFromSvn(entries,
                        fileProperties, repository, name + ".xml")));
            }
        } catch (SVNException | IOException e) {
            e.printStackTrace();
        }
        System.out.println(mqMessages);
        return mqMessages;
    }

    public List<MqMessage> getAtMessagesFromFileFromSvn(List<String> filenames) {
        DAVRepositoryFactory.setup();
        String directory = getSvnAtMessageDirectory();
        List<MqMessage> mqMessages = new LinkedList<>();
        try {
            SVNRepository repository = SVNRepositoryFactory.create(SVNURL.parseURIEncoded(directory));
            ISVNAuthenticationManager authManager = SVNWCUtil.createDefaultAuthenticationManager(username,
                    password.toCharArray());
            repository.setAuthenticationManager(authManager);
            Map fileProperties = new HashMap();
            Collection entries = repository.getDir("", -1, null, (Collection) null);
            for (String name : filenames) {
                MqMessage content =
                        new MqMessage(getFileContentFromSvn(entries, fileProperties, repository, name + ".xml"));
                mqMessages.add(content);
            }
        } catch (SVNException | IOException e) {
            e.printStackTrace();
        }
        System.out.println(mqMessages.get(0).toString());
        return mqMessages;
    }

    public void createTxtFileAndFillItFromSvn(String filename, Path localPath, String remoteDirectory)
            throws IOException {
        String message = getMessageFromFileFromSvn(filename, remoteDirectory);
        Path path = Paths.get(localPath + "/" + filename);
        Files.createDirectories(path.getParent());
        Files.write(path, message.getBytes(), StandardOpenOption.CREATE);
    }
}