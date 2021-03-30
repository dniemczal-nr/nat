package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimCaseContentPage extends CommonNetRevealPage<EimCaseContentPage> {

    @FindBy(xpath = "//table[contains(@id, 'CaseDiscContent_listTable')]")
    private WebElement disclosuresTable;

    public static EimCaseContentPage initEimCaseContentPage() {
        return new EimCaseContentPage().get();
    }

    public int getRowsFromDisclosuresTable() {
        waits.waitForElementVisibility(disclosuresTable);
        utils.waitForTableProcessingToFinish();
        return disclosuresTable.findElements(By.xpath(".//tr[not(contains(@class, 'Header'))]")).size();
    }

    public void clickOnEditOrReworkAction() {
        waits.waitForElementVisibility(disclosuresTable);
        By xpath = By.xpath("//a[text() = 'Edit' or text() = 'Rework']");
        waits.waitForElementToBeClickableAndClick(xpath);
    }
}
