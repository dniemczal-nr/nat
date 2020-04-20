package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class MinorGroupDetailsPage extends CommonNetRevealPage<MinorGroupDetailsPage> {
    public static MinorGroupDetailsPage initMinorGroupDetailsPage() {
        return new MinorGroupDetailsPage().get();
    }

    @FindBy(xpath = "//span[contains(@id,'MinorGroupCases')]")
    private WebElement casesButton;

    @FindBy(xpath = "//table[contains(@id, 'Case')]/tbody")
    private WebElement casesTableBody;

    @FindBy(xpath = "//table[contains(@id, 'Case')]//thead//tr[2]")
    private WebElement caseTableHead;

}
