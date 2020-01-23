package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class WlmCaseDetailsPage extends CommonNetRevealPage<WlmCaseDetailsPage> {
    public static WlmCaseDetailsPage initCaseDetailsPage() {
        return new WlmCaseDetailsPage().get();
    }

    @FindBy(xpath = "//div[@class = 'success']")
    private WebElement workflowActionSuccess;

    public boolean isWorkflowActionSuccessPresent() {
        return utils.isElementPresent(workflowActionSuccess);
    }
}
