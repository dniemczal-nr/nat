package com.netreveal.pages.menuItems.ServicesManager;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.Config;
import org.openqa.selenium.Keys;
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
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

import static com.util.Config.getSvnMessageDirectory;
import static com.util.Config.getSvnPassword;
import static com.util.Config.getSvnUsername;

public class SendTestMessagePage extends CommonNetRevealPage<SendTestMessagePage> {

    public static SendTestMessagePage initSendTestMessagePage() {
        return new SendTestMessagePage().get();
    }

    @FindBy(id = "acq_send_realtime_message_section__acq_message_text")
    private WebElement messageTextField;

    @FindBy(id = "Send_spanicon")
    private WebElement send;

    @FindBy(css = ".success")
    private WebElement successMessage;

    @FindBy(xpath = "//div[@class='success' and contains(text(), 'Action completed successfully.')]")
    private WebElement messageSentSuccesfullyNotification;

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

    public void sendTestMessageFromFile(String message) throws IOException {
        String testMessageText = new String(Files.readAllBytes(Paths.get(message)));
        Toolkit toolkit = Toolkit.getDefaultToolkit();
        Clipboard clipboard = toolkit.getSystemClipboard();
        StringSelection copiedString = new StringSelection(testMessageText);
        clipboard.setContents(copiedString, null);
        messageTextField.sendKeys(Keys.LEFT_CONTROL + "v");
        messageTextField.sendKeys(Keys.CLEAR);
        send.click();
    }

    public void checkIfMessageWasSuccesfullySent() {
        waits.waitForElementVisibility(messageSentSuccesfullyNotification);
    }

    private String getFileContentFromSvn(Collection entries, Map fileProperties,
                                         SVNRepository repository, String filename)
            throws IOException, SVNException {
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
        String directory = Config.getSvnMessageDirectory();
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

    public void sendTestMessageFromFileSVN(String filename) throws IOException {
        String messageDirectory = Config.getSvnMessageDirectory() + "/" + filename + ".txt";
        // String testMessageText = new String(Files.readAllBytes(Paths.get(messageDirectory)));
        System.out.println(messageDirectory);
        /*
        Toolkit toolkit = Toolkit.getDefaultToolkit();
        Clipboard clipboard = toolkit.getSystemClipboard();
        StringSelection copiedString = new StringSelection(testMessageText);
        clipboard.setContents(copiedString, null);
        messageTextField.sendKeys(Keys.LEFT_CONTROL + "v");
        messageTextField.sendKeys(Keys.CLEAR);
        send.click();
        */
    }
}