package com.netreveal.pages.workflows.createCase;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateCaseStep2Page extends CommonNetRevealPage<CreateCaseStep2Page> {
    public static CreateCaseStep2Page initCreateCaseStep2Page() {
        return new CreateCaseStep2Page().get();
    }

    @FindBy(id = "WLM_CreateCaseStep2__EIM_CreateCaseStep2AML_DueDate")
    private WebElement dueDateInput;

    @FindBy(id = "Save")
    private WebElement saveButton;

    public void enterDueDate(String date) {
        waits.waitForElementVisibility(dueDateInput);
        dueDateInput.sendKeys(date);
    }

    public void clickSaveButton() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}
