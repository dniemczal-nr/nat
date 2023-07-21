package com.netreveal.support;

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
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.HashMap;

import static com.util.Config.getSvnPassword;
import static com.util.Config.getSvnUsername;

public class SvnClient {

    private static final String username = getSvnUsername();
    private static final String password = getSvnPassword();

    public ByteArrayOutputStream getFileByteStreamFromSvnRepository(SVNRepository repository, String fileName) {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            repository.getFile(fileName, -1, SVNProperties.wrap(new HashMap<>()), byteArrayOutputStream);
        } catch (SVNException e) {
            throw new RuntimeException(e);
        }
        return byteArrayOutputStream;
    }

    public void closeFileByteStreamFromSvnRepository(ByteArrayOutputStream byteArrayOutputStream) {
        try {
            byteArrayOutputStream.close();
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    private String getFileContentFromSvn(SVNRepository repository, String fileName) {
        ByteArrayOutputStream byteArrayOutputStream = getFileByteStreamFromSvnRepository(repository, fileName);
        String message = "";
        message = byteArrayOutputStream.toString();
        closeFileByteStreamFromSvnRepository(byteArrayOutputStream);
        return message;
    }

    public SVNRepository getRepositoryOfDirectory(String directory) {
        try {
            DAVRepositoryFactory.setup();
            SVNRepository repository = SVNRepositoryFactory.create(SVNURL.parseURIEncoded(directory));
            ISVNAuthenticationManager authManager = SVNWCUtil.createDefaultAuthenticationManager(username,
                    password.toCharArray());
            repository.setAuthenticationManager(authManager);
            return repository;
        } catch (SVNException e) {
            e.printStackTrace();
        }
        return null;
    }

    public void getFileFromSvnRepositoryAndStoreItLocally(String svnDirectory, String fileName,
                                                          String localDestinationPath) {
        SVNRepository repository = getRepositoryOfDirectory(svnDirectory);
        ByteArrayOutputStream byteArrayOutputStream = getFileByteStreamFromSvnRepository(repository, fileName);
        File outputFile = new File(localDestinationPath + File.separator + fileName);
        try {
            FileOutputStream outputStream = new FileOutputStream(outputFile);
            byteArrayOutputStream.writeTo(outputStream);
            closeFileByteStreamFromSvnRepository(byteArrayOutputStream);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }
}