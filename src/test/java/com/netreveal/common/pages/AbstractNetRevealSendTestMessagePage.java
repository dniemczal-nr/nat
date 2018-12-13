package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.io.*;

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

    public void checkSuccessMessageForAllFilesInDirectory(String directory) {
        File dir = new File(directory);
        File[] directoryListing = dir.listFiles();

        if (directoryListing != null) {
            for (File child : directoryListing) {
                String fileContent = readFileContent(child);
                fillMessageField(fileContent);
                clickOnSend();
                assert (getSuccessMessage().contains("Action completed successfully"));
            }
        }
    }
}