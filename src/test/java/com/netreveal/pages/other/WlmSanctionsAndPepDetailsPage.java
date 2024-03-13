package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class WlmSanctionsAndPepDetailsPage extends CommonNetRevealPage<WlmSanctionsAndPepDetailsPage> {

    public static WlmSanctionsAndPepDetailsPage initWlmSanctionsAndPepDetailsPage() {
        return new WlmSanctionsAndPepDetailsPage().get();
    }

    @FindBy(xpath = "//input[contains(@name, 'CREATION_TIMESTAMP')]")
    WebElement createdOnDate;

    @FindBy(xpath = "//input[contains(@name, 'DUE_TIMESTAMP')]")
    WebElement dueDate;

    public String getCreatedOnDate() {
        return createdOnDate.getAttribute("value");
    }

    public String getDueDate() {
        return dueDate.getAttribute("value");
    }
}
