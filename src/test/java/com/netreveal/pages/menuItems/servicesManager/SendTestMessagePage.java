package com.netreveal.pages.menuItems.servicesManager;

import com.netreveal.pages.CommonNetRevealPage;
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

import java.awt.*;
import java.awt.datatransfer.Clipboard;
import java.awt.datatransfer.StringSelection;
import java.io.*;
import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

import static com.util.Config.*;

public class SendTestMessagePage extends CommonNetRevealPage<SendTestMessagePage> {

    @FindBy(xpath = "//textarea[@name=\"MESSAGE_TEXT\"]")
    private WebElement messageTextField;

    @FindBy(xpath = "//input[contains(@name,'JMS_TEMPLATE_NAME')]")
    private WebElement jmsTemplateNameField;

    @FindBy(id = "Send_spanicon")
    private WebElement send;

    @FindBy(css = ".success")
    private WebElement successMessage;

    @FindBy(xpath = "//div[@class='success' and contains(text(), 'Action completed successfully.')]")
    private WebElement messageSentSuccessfullyNotification;

    public static SendTestMessagePage initSendTestMessagePage() {
        return new SendTestMessagePage().get();
    }

    public void fillMessageFieldHardcoded() {
        String hardcodedMessage = "test";
        messageTextField.sendKeys(hardcodedMessage);
    }

    private void fillMessageField(String message) {
        waits.waitForElementToBeClickable(messageTextField);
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
        String username = getSvnUsername();
        String password = getSvnPassword();
        String directory = getSvnMessageDirectory();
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

    public boolean checkIfMessageWasSuccessfullySent() {
        waits.waitForElementVisibility(messageTextField);
        return utils.isElementPresent(messageSentSuccessfullyNotification);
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

    public String getMessageFromFileFromSvn(String filename) {
        DAVRepositoryFactory.setup();
        String username = getSvnUsername();
        String password = getSvnPassword();
        String directory = getSvnMessageDirectory();
        String message = "";
        try {
            SVNRepository repository = SVNRepositoryFactory.create(SVNURL.parseURIEncoded(directory));
            ISVNAuthenticationManager authManager = SVNWCUtil.createDefaultAuthenticationManager(username,
                    password.toCharArray());
            repository.setAuthenticationManager(authManager);
            Map fileProperties = new HashMap();
            Collection entries = repository.getDir("", -1, null, (Collection) null);
            message = getFileContentFromSvn(entries, fileProperties, repository, filename);
        } catch (SVNException | IOException e) {
            e.printStackTrace();
        }
        return message;
    }

    public String getMessageFromFileFromSvn(String filename, String directory) {
        DAVRepositoryFactory.setup();
        String username = getSvnUsername();
        String password = getSvnPassword();
        String message = "";
        try {
            SVNRepository repository = SVNRepositoryFactory
                    .create(SVNURL.parseURIEncoded(getSvnMessageDirectory(directory)));
            ISVNAuthenticationManager authManager = SVNWCUtil.createDefaultAuthenticationManager(username,
                    password.toCharArray());
            repository.setAuthenticationManager(authManager);
            Map fileProperties = new HashMap();
            Collection entries = repository.getDir("", -1, null, (Collection) null);
            message = getFileContentFromSvn(entries, fileProperties, repository, filename);
        } catch (SVNException | IOException e) {
            e.printStackTrace();
        }
        return message;
    }

    public void sendRealTimeMessageFromFileFromSvn(String filename) {
        String message = getMessageFromFileFromSvn(filename);
        message = message.replace("\n", "").replace("\r", "")
                .replace(" ", "").replace("\t", "");
        sendRealTimeMessage(message);
    }

    public void sendRealTimeMessageFromFileFromSvn(String filename, String directory) {
        String message = getMessageFromFileFromSvn(filename, directory);
        sendRealTimeMessage(message);
    }

    public void sendRealTimeMessage(String message) {
        Toolkit toolkit = Toolkit.getDefaultToolkit();
        Clipboard clipboard = toolkit.getSystemClipboard();
        StringSelection copiedString = new StringSelection(message);
        clipboard.setContents(copiedString, null);
        jmsTemplateNameField.clear();
        jmsTemplateNameField.sendKeys("mqIsp2FacpPaymentScreeningFiReqBean");
        messageTextField.sendKeys(message);
        send.click();
    }
}