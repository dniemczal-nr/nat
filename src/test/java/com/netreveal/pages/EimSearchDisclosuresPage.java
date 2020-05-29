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

    @FindBy(xpath = " //input[contains(@id, 'CreatedBy')]")
    private WebElement createdBy;

    public static EimSearchDisclosuresPage initEimSearchDisclosuresPage() {
        return new EimSearchDisclosuresPage().get();
    }

    public void fillSearchForm(EimSearchDisclosures eimSearchDisclosures) {
        waits.waitForElementToBeClickable(disclosureStatus);
        utils.selectElementByVisibleText(disclosureStatus, eimSearchDisclosures.getDisclosureStatus());
        utils.fillTextField(createdBy, eimSearchDisclosures.getCreatedBy());
        searchButton.click();
    }

    /**
     * In progress
     */
    public void openFirstNotLockedCase() {
        waits.waitForElementVisibility(matchingDisclosures);
        boolean found = false;
        for (int i = 1; i < 21; i++) {
            if (utils.isElementPresent(matchingDisclosures.findElement(By.xpath("//tr[not(descendant::img) "
                    + "and contains(@id, 'row')][" + i + "]")))) {
                matchingDisclosures.findElement(By.xpath("//tr[not(descendant::img) and contains(@id, 'row')]"
                        + "[" + i + "]//td[contains(@class, 'caseName')]//a")).click();
                waits.waitForElementVisibility(By.xpath("//h1[contains(text(), \"Case\")]"));
                if (utils.isElementPresent(By.xpath("//div[@class='warning']"))) {
                    driver.findElement(By.xpath("//img[contains(@src, \"back.png\")]")).click();
                } else {
                    found = true;
                    break;
                }
            }
        }
        if (!found) {
            waits.waitForElementToBeClickableAndClick(nextPageButton);
            utils.waitForTableProcessingToFinish();
            openFirstNotLockedCase();
        }
    }

    public void openCaseByDisclosureId(String disclosureId) {
        waits.waitForElementVisibility(matchingDisclosures);
        matchingDisclosures.findElement(By.xpath("//td[contains(@class, 'DisclosureID') and text()='" + disclosureId
                + "']/../td[contains(@class, 'case')]//a")).click();
    }
}