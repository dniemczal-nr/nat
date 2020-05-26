package com.netreveal.pages;

import com.netreveal.support.EimSearchDisclosures;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimSearchDisclosuresPage extends CommonNetRevealPage<EimSearchDisclosuresPage> {

    @FindBy(xpath = "//table[contains(@id, 'Disclosures')]//tbody")
    private WebElement matchingDisclosures;

    @FindBy(xpath = "//select[contains(@id, 'STATUS')]")
    private WebElement disclosureStatus;

    @FindBy(xpath = "//span[text()='Search']")
    private WebElement searchButton;

    @FindBy(xpath = "//a[text()='Next']")
    private WebElement nextPageButton;

    public static EimSearchDisclosuresPage initEimSearchDisclosuresPage() {
        return new EimSearchDisclosuresPage().get();
    }

    public void fillSearchForm(EimSearchDisclosures eimSearchDisclosures) {
        waits.waitForElementToBeClickable(disclosureStatus);
        utils.selectElementByVisibleText(disclosureStatus, eimSearchDisclosures.getDisclosureStatus());
        searchButton.click();
    }

    public void openFirstNotLockedCase() {
        waits.waitForElementVisibility(matchingDisclosures);
        if (utils.isElementPresent(matchingDisclosures.findElement(By.xpath("//tr[not(descendant::img) "
                + "and contains(@id, 'row')][1]")))) {
            matchingDisclosures.findElement(By.xpath("//tr[not(descendant::img) and contains(@id, 'row')][1]"
                    + "//td[contains(@class, 'caseName')]//a")).click();
        } else {
            waits.waitForElementToBeClickableAndClick(nextPageButton);
            utils.waitForTableProcessingToFinish();
            openFirstNotLockedCase();
        }
    }

    public void openCaseByDisclosureId(String disclosureId) {

    }
}