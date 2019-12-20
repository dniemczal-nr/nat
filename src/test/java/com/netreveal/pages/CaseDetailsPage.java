package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.InvalidArgumentException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CaseDetailsPage extends CommonNetRevealPage<CaseDetailsPage> {
    public static CaseDetailsPage initCasedetailsPage() {
        return new CaseDetailsPage().get();
    }

    @FindBy(id = "load")
    private WebElement processingField;

    @FindBy(xpath = "//div[contains(@id, \"outerSectionAML_CaseDetails\")]")
    private WebElement caseDetailsSection;

    @FindBy(xpath = "//div[contains(@id,\"EIM_CaseKeyAction\")]")
    private WebElement keyActionsSection;

    @FindBy(xpath = "//a[contains(@id,\"AML__CaseDetails_CaseManagement\")]")
    private WebElement caseManagementDiver;

    @FindBy(xpath = "//span[contains(@class, \"pairRight fieldspan_AML__AssignedTo\")]")
    private WebElement assignedTo;

    public void maximizeSection(String section) {
        section = section.toLowerCase();
        switch (section) {
            case "key actions":
                utils.maximiseSection(keyActionsSection);
                break;
            case "case details":
                utils.maximiseSection(caseDetailsSection);
                break;
            default:
                throw new InvalidArgumentException("Can't find section to maximize");
        }
    }

    public void clickKeyActionButton(String buttonText) {
        waits.waitForElementVisibility(keyActionsSection);
        keyActionsSection.findElement(By.xpath("//span[text()='" + buttonText + "']")).click();
    }

    private void openCaseManagementSection() {
        if (utils.isElementPresent(By.xpath("//a[contains(@id,\"AML__CaseDetails_CaseManagement\")]"
                + "//img[contains(@src, \"plus\")]"))) {
            caseManagementDiver.click();
        }
    }

    public String getAssignedToValue() {
        openCaseManagementSection();
        waits.waitForElementVisibility(assignedTo);
        return assignedTo.getText();
    }
}
