package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.io.File;

public class EfileDetailsPage extends CommonNetRevealPage<EfileDetailsPage> {

    public static EfileDetailsPage initEfileDetailsPage() {
        return new EfileDetailsPage().get();
    }

    @FindBy(xpath = "//h1")
    private WebElement efileId;

    @FindBy(id = "DFIN_EFILE_Detailstab")
    private WebElement efileDetailsTab;

    @FindBy(xpath = "//a[contains(@title,'Reject E-File')]")
    private WebElement rejectEFileButton;

    @FindBy(xpath = "//a[contains(@id,'AuditLogtab')]")
    private WebElement auditLogTab;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan_DFIN_EFILE_Status')]")
    private WebElement efileStatus;

    @FindBy(xpath = "//a[contains(@id,'AddCommenttab')]")
    private WebElement addCommentTab;

    @FindBy(xpath = "//textarea[contains(@id,'EFileComment')]")
    private WebElement efileCommentTextarea;

    @FindBy(xpath = "//a[contains(@id, 'SAVE')]")
    private WebElement saveCommentButton;

    @FindBy(xpath = "//input[@name='BSA_Tracking_ID']")
    private WebElement bsaTrackingId;

    @FindBy(xpath = "//a[@title='Add BSA Tracking ID']")
    private WebElement addBSATrackingIdButton;

    @FindBy(xpath = "//a[contains(@id,'EFILE_Details_Uploadtab')]")
    private WebElement efileDetailsUploadTab;

    public void getEfileId() {
        waits.waitForElementVisibility(efileId);
        String text = efileId.getText().trim();
        String efileId = text.split(" ")[1];
        scenarioDataContainer.putValue("eFileIdRTM", efileId);
    }

    public void validateUserPresentOnEfileDetailsPage() {
        waits.waitForElementVisibility(efileDetailsTab);
    }

    public void iClickRejectEFileButton() {
        waits.waitForElementToBeClickableAndClick(rejectEFileButton);
    }

    public void iClickOnAuditLogTab() {
        waits.waitForElementToBeClickableAndClick(auditLogTab);
    }

    public void validateEFileStatus(String status) {
        waits.waitForElementVisibility(efileStatus);
        String actualStatus = efileStatus.getText().trim();
        if (!actualStatus.equalsIgnoreCase(status)) {
            throw new RuntimeException("E-File status is: " + actualStatus + ". It does not match expected status: " + status);
        }
    }

    public void iClickOnAddCommentTab() {
        waits.waitForElementToBeClickableAndClick(addCommentTab);
        waits.waitForElementVisibility(efileCommentTextarea);
    }

    public void addCommentToEFile(String comment) {
        waits.waitForElementVisibility(efileCommentTextarea);
        efileCommentTextarea.sendKeys(comment);
    }

    public void iClickOnSaveCommentButton() {
        waits.waitForElementToBeClickableAndClick(saveCommentButton);
    }

    public void getAckFileName() {
        File folder = new File("testFiles/eFile");
        File[] files = folder.listFiles();
        if (files == null || files.length == 0) {
            throw new IllegalArgumentException("No files found in: testFiles/eFile");
        }
        String ackFileName = files[0].getName();
        scenarioDataContainer.putValue("ackFilenameRTM", ackFileName);
    }

    public void incrementAckFilenameAndSave() {
        String fileName = scenarioDataContainer.getValue("ackFilenameRTM");
        String fileNameWithoutExt = fileName.substring(0, fileName.lastIndexOf('.'));
        String[] parts = fileNameWithoutExt.split("-");
        String numberStr = parts[parts.length - 1];
        String uniqueNumber = String.valueOf(System.currentTimeMillis());
        String newFileNameWithoutExt = fileNameWithoutExt.replace(numberStr, uniqueNumber);
        scenarioDataContainer.putValue("ackFilenameWithoutExtRTM", newFileNameWithoutExt);
        String newFileName = newFileNameWithoutExt + ".xml";
        scenarioDataContainer.putValue("newAckFilenameRTM", newFileName);
        File sourceFile = new File("testFiles/eFile/" + fileName);
        File destFile = new File("testFiles/eFile/" + newFileName);
        if (!sourceFile.exists()) {
            throw new IllegalStateException("Source ACK file does not exist: " + sourceFile.getPath());
        }
        if (destFile.exists()) {
            throw new IllegalStateException("Destination file already exists: " + destFile.getPath());
        }
        if (!sourceFile.renameTo(destFile)) {
            throw new IllegalStateException("Failed to rename file from " + fileName + " to " + newFileName);
        }
        if (sourceFile.exists() || !destFile.exists()) {
            throw new IllegalStateException("File rename verification failed. Source exists: " + sourceFile.exists() + ", destination exists: " + destFile.exists()
            );
        }
    }

    public void enterBsaTrackingId(String trackingId) {
        bsaTrackingId.sendKeys(trackingId);
    }

    public void clickAddBSATrackingIdButton() {
        waits.waitForElementToBeClickableAndClick(addBSATrackingIdButton);
    }

    public void uploadAckFile() {
        String fileName = scenarioDataContainer.getValue("newAckFilenameRTM");
        String filePath = System.getProperty("user.dir") + "/testFiles/eFile/" + fileName;
        WebElement uploadElement = driver.findElement(By.id("DFIN_EFILE_Details_Upload__DFIN_EFILE_AckFileUpload_Upload"));
        uploadElement.sendKeys(filePath);
    }

    public void iClickOnEFileDetailsTab() {
        waits.waitForElementToBeClickableAndClick(efileDetailsUploadTab);
        waits.waitForElementVisibility(efileStatus);
    }
}
