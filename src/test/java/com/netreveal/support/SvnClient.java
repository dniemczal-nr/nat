package com.netreveal.support;

import com.util.Config;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.tmatesoft.svn.core.*;
import org.tmatesoft.svn.core.auth.ISVNAuthenticationManager;
import org.tmatesoft.svn.core.internal.io.dav.DAVRepositoryFactory;
import org.tmatesoft.svn.core.io.ISVNEditor;
import org.tmatesoft.svn.core.io.SVNRepository;
import org.tmatesoft.svn.core.io.SVNRepositoryFactory;
import org.tmatesoft.svn.core.io.diff.SVNDeltaGenerator;
import org.tmatesoft.svn.core.wc.*;

import java.io.*;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.*;

import static com.util.Config.*;

public class SvnClient {

    private static final String username = getSvnUsername();
    private static final String password = getSvnPassword();
    private static final Logger logger = LogManager.getLogger();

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
        logger.info("ByteArrayOutputStream from SVN opened");
        File outputFile = new File(localDestinationPath + File.separator + fileName);
        try {
            FileOutputStream outputStream = new FileOutputStream(outputFile);
            byteArrayOutputStream.writeTo(outputStream);
            closeFileByteStreamFromSvnRepository(byteArrayOutputStream);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    public boolean doesEntryExistInSvnRepository(String svnDirectory, String expectedEntryName) {
        Map<String, String> repoContent = getMapOfFilesThatRepositoryContains(svnDirectory);
        for (Map.Entry<String, String> entry : repoContent.entrySet()) {
            if (entry.getKey().equals(expectedEntryName)) {
                return true;
            }
        }
        return false;
    }

    public void deleteFileFromSvnRepository(String svnDirectory, String fileName, String commitMessage) {
        SVNRepository repository = getRepositoryOfDirectory(svnDirectory);
        try {
            ISVNEditor editor = repository.getCommitEditor(commitMessage, null, true, null);
            editor.openRoot(-1);
            editor.deleteEntry(fileName, -1);
            editor.closeDir();
            editor.closeEdit();
        } catch (SVNException e) {
            throw new RuntimeException(e);
        }
    }

    public void putFileOnSvnRepositoryReplacingIfExists(String svnDirectory, String fileNameToPut,
                                                        String localSourcePath, String commitMessage) {
        SVNRepository repository = getRepositoryOfDirectory(svnDirectory);
        try {
            ISVNEditor editor = repository.getCommitEditor(commitMessage, null, true, null);
            editor.openRoot(-1);
            editor.addFile(fileNameToPut, null, -1);
            editor.applyTextDelta(fileNameToPut, null);
            byte[] data = Files.readAllBytes(Path.of(localSourcePath + File.separator + fileNameToPut));

            SVNDeltaGenerator deltaGenerator = new SVNDeltaGenerator();
            String checksum = deltaGenerator.sendDelta(fileNameToPut, new ByteArrayInputStream(data), editor, true);

            editor.closeFile(fileNameToPut, checksum);
            editor.closeDir();
            editor.closeEdit();
            logger.info(" >>> File '" + fileNameToPut + "' was added to the repository");
        } catch (SVNException | IOException e) {
            if (e.getMessage().toLowerCase().contains("already exists")) {
                String message = " >>> File deleted by AutoTestFramework to replace it with new one";
                deleteFileFromSvnRepository(svnDirectory, fileNameToPut, message);
                message += "\n >>> File '" + fileNameToPut + "' was added to the repository in the second attempt by "
                        + "AutoTestFramework, after the file with the same name was removed from the repository <<< ";
                putFileOnSvnRepositoryReplacingIfExists(svnDirectory, fileNameToPut, localSourcePath, message);
                logger.info(message);
            } else {
                throw new RuntimeException(e);
            }
        }
    }

    public void putLocalFolderOnSvnRepositoryReplacingIfExists(String svnDirectory, String folderName,
                                                               String localSourcePath, String commitMessage) {
        SVNRepository repository = getRepositoryOfDirectory(svnDirectory);
        try {
            ISVNAuthenticationManager authManager = repository.getAuthenticationManager();
            ISVNOptions options = SVNWCUtil.createDefaultOptions(true);
            SVNCommitClient commitClient = new SVNCommitClient(authManager, options);
            SVNURL destinationURL = repository.getLocation();
            File localFolder = new File(localSourcePath + File.separator + folderName);
            commitClient.doImport(localFolder, destinationURL, commitMessage, null,
                    true, true, SVNDepth.INFINITY);
        } catch (SVNException e) {
            e.printStackTrace();
        }
    }

    public void createDirectoryOnSvnRepository(String svnDirectory, String newDirName, String commitMessage) {
        SVNRepository repository = getRepositoryOfDirectory(svnDirectory);
        try {
            ISVNEditor editor = repository.getCommitEditor(commitMessage, null, true, null);
            editor.openRoot(-1);
            editor.addDir(newDirName, null, -1);
            editor.applyTextDelta(newDirName, null);
            editor.closeDir();
            editor.closeEdit();
            logger.info(" >>> Directory '" + newDirName + "' was added to the repository");
        } catch (SVNException e) {
            if (e.getMessage().toLowerCase().contains("already exists")) {
                String message = " >>> Directory already exists in the repository";
                logger.info(message);
            } else {
                throw new RuntimeException(e);
            }
        }
    }

    public Map<String, String> getMapOfFilesThatRepositoryContains(String svnRepositoryDirectory) {
        SVNRepository repository = getRepositoryOfDirectory(svnRepositoryDirectory);

        Map<String, String> repoContentMap = new HashMap<>();
        Collection entries = null;
        try {
            entries = repository.getDir("", -1, null, (Collection) null);
        } catch (SVNException e) {
            throw new RuntimeException(e);
        }
        Iterator iterator = entries.iterator();
        while (iterator.hasNext()) {
            SVNDirEntry entry = (SVNDirEntry) iterator.next();
            if (entry.getKind() == SVNNodeKind.DIR) {
                repoContentMap.put(entry.getName(), "DIR");
            } else {
                repoContentMap.put(entry.getName(), "FILE");
            }
        }
        return repoContentMap;
    }

    public String getFileNameThatContainsStringFromSvnRepo(String str, String repoSvnDirectory) {
        Map<String, String> repoContent = getMapOfFilesThatRepositoryContains(repoSvnDirectory);
        String result = null;
        for (Map.Entry<String, String> entry : repoContent.entrySet()) {
            result = entry.getKey().contains(str) ? entry.getKey() : result;
        }
        return result;
    }

    public ArrayList<String> getListOfFileNamesThatContainStringFromSvnRepo(String str, String repoSvnDirectory) {
        Map<String, String> repoContent = getMapOfFilesThatRepositoryContains(repoSvnDirectory);
        ArrayList<String> fileNames = new ArrayList<>();
        String result = null;
        for (Map.Entry<String, String> entry : repoContent.entrySet()) {
            result = entry.getKey().contains(str) ? entry.getKey() : result;
            if (result != null) {
                fileNames.add(result);
            }
        }
        return fileNames;
    }

    public String getSpecifiedTestFilesSvnPath(String svnTestFilesName) {
        switch (svnTestFilesName) {
            case "CUSTOMERS":
                return Config.getSvnCustomersFileDirectory();
            case "Test Data":
                return Config.getSvnTestDataDirectory();
            case "Automation Tests Workspace":
                return Config.getSvnAutomationTestsWorkspaceDirectory();
            case "Automation Tests Environment Workspace":
                return Config.getSvnAutomationTestsEnvironmentWorkspaceDirectory();
            case "SQL queries":
                return Config.getSvnSqlFilesDirectory();
            case "Batchwatch CUSTOMERS":
                return Config.getSvnBatchwatchCustomersFileDirectory();
            case "WATCHLIST":
                return Config.getSvnWatchlistFileDirectory();
            case "Batch Alerts History":
                return Config.getSvnBatchAlertsHistoryFileDirectory();
            case "Batch Acquisition":
                return Config.getSvnBatchAcquisitionFileDirectory();
            case "Batchwatch Alerts History":
                return Config.getSvnBatchwatchAlertsHistoryFileDirectory();
            case "RT Alerts History":
                return Config.getSvnRtAlertsHistoryFileDirectory();
            case "Screenshots":
                return Config.getSvnScreenshotsDirectory();
            case "Run AML script":
                return Config.getSvnRunAmlScriptDirectory();
            case "Version Properties":
                return Config.getSvnVersionPropertiesDirectory();
            default:
                return null;
        }
    }
}