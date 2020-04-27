package com.netreveal.pages.workflows.alertsWorkflows;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AddNotePage extends CommonNetRevealPage<AddNotePage> {
    public static AddNotePage initAddNotePage() {
        return new AddNotePage().get();
    }

    @FindBy(xpath = "//div[contains(@tabindex,\'-1\')]")
    private WebElement noteWindow;

    @FindBy(xpath = "//textarea[contains(@id,\'AddNote\')]")
    private WebElement noteField;

    public void enterOver4kLengthNoteIntoDialogBoxOnAllAlertPage() {
        for (int i = 0; i < 203; i++) {
            noteField.sendKeys("over 4k chars comment ");
        }
    }

    public void enterLessThen4kLengthNoteIntoDialogBoxOnAllAlertPage() {
        for (int i = 0; i < 148; i++) {
            noteField.sendKeys("less then 4k chars comment ");
        }
    }
}
