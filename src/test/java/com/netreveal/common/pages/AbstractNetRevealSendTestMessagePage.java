package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.utilities.PropertyManager;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.tmatesoft.svn.core.SVNDirEntry;
import org.tmatesoft.svn.core.SVNException;
import org.tmatesoft.svn.core.SVNProperties;
import org.tmatesoft.svn.core.SVNURL;
import org.tmatesoft.svn.core.auth.ISVNAuthenticationManager;
import org.tmatesoft.svn.core.internal.io.dav.DAVRepositoryFactory;
import org.tmatesoft.svn.core.io.SVNRepository;
import org.tmatesoft.svn.core.io.SVNRepositoryFactory;
import org.tmatesoft.svn.core.wc.SVNWCUtil;

import java.io.*;
import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

public abstract class AbstractNetRevealSendTestMessagePage extends BasePage<AbstractNetRevealSendTestMessagePage> {

    @FindBy(id = "acq_send_realtime_message_section__acq_message_text")
    private WebElement messageTextField;

    @FindBy(id = "Send_spanicon")
    private WebElement send;

    @FindBy(css = ".success")
    private WebElement successMessage;

    private void fillMessageField(String message) {
        messageTextField.clear();
        messageTextField.sendKeys(message);
    }

    private String readFileContent(File file) {
        StringBuilder fileContent = new StringBuilder();
        try {
            BufferedReader br = new BufferedReader(new FileReader(file));
            String line;
            while ((line = br.readLine()) != null) {
                fileContent.append(line).append("\n");
            }
        } catch (FileNotFoundException e) {
            System.out.println("NO such file");
        } catch (IOException e) {
            System.out.println("IO excetion");
        }
        return fileContent.toString();
    }

    public void fillMessageFieldHardcoded() {
        String hardcodedMessage = "Test";
        messageTextField.sendKeys(hardcodedMessage);
    }

    public void clickOnSend() {
        send.click();
    }

    public String getSuccessMessage() {
        return successMessage.getText();
    }

    private void iterateOverFilesInSvn(Collection entries, Map fileProperties, SVNRepository repository)
            throws IOException, SVNException {
        for (Object entry : entries) {
            SVNDirEntry file = (SVNDirEntry) entry;
            if (file.getName().endsWith(".xml")) {
                ByteArrayOutputStream baos = new ByteArrayOutputStream();
                repository.getFile(file.getName(), -1, SVNProperties.wrap(fileProperties), baos);
                fillMessageField(baos.toString());
                clickOnSend();
                assert (getSuccessMessage().contains("Action completed successfully"));
                baos.close();
            }
        }
    }

    public void checkSuccessMessageForAllFilesInSvnMessageDirectory() {
        DAVRepositoryFactory.setup();
        String username = PropertyManager.getInstance().properties.getProperty("svnUsername");
        String password = PropertyManager.getInstance().properties.getProperty("svnPassword");
        String directory = PropertyManager.getInstance().properties.getProperty("svnMessageDirectory");
        try {
            SVNRepository repository = SVNRepositoryFactory.create(SVNURL.parseURIEncoded(directory));
            ISVNAuthenticationManager authManager = SVNWCUtil.createDefaultAuthenticationManager(username,
                    password.toCharArray());
            repository.setAuthenticationManager(authManager);
            Map fileProperties = new HashMap();
            Collection entries = repository.getDir("", -1, null, (Collection) null);
            iterateOverFilesInSvn(entries, fileProperties, repository);
            repository.closeSession();
        } catch (SVNException | IOException e) {
            e.printStackTrace();
        }
    }
}