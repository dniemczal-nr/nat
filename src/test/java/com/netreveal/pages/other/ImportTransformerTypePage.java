package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class ImportTransformerTypePage extends CommonNetRevealPage<ImportTransformerTypePage> {
    public static ImportTransformerTypePage initImportTransformerTypePage() {
        return new ImportTransformerTypePage().get();
    }

    @FindBy(xpath = "//span[contains(@id, 'Next')]")
    private WebElement nextButton;

    @FindBy(xpath = "//label[contains(@class, 'upload')]")
    private WebElement fileUpload;

    public void clickNextButton() {
        waits.waitForElementToBeClickableAndClick(nextButton);
    }

    public String getFileUploadButtonCaption() {
        waits.waitForElementVisibility(fileUpload);
        return fileUpload.getText().trim();
    }
}
