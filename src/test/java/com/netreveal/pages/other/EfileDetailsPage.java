package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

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
}
