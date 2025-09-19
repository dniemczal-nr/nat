package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class FintracStrHomePage extends CommonNetRevealPage<FintracStrHomePage> {

    public static FintracStrHomePage initFintracStrHomePage() {
        return new FintracStrHomePage().get();
    }

    @FindBy(xpath = "(//td[contains(@class, 'cell_DSTR_EditAction')]//a)[1]")
    private WebElement firstEditDisclosureActionButton;

    @FindBy(xpath = "//div[contains(@class, 'warning')]//p[contains(text(), 'CFG-80024')]")
    private WebElement lockedEntryWarningMessage;

    @FindBy(xpath = "//h1[contains(text(), 'FINTRAC STR Disclosure:')]")
    private WebElement disclosurePageTitle;

    public void clickFirstUnlockedEditDisclosureActionButton() {
        int i = 0;
        boolean isDisclosureOpened = false;

        while (!isDisclosureOpened) {
            i++;
            String editDisclosureXpath = String.format("(//td[contains(@class, 'cell_DSTR_EditAction')]//a)[%d]", i);
            waits.waitForElementToBeClickableAndClick(By.xpath(editDisclosureXpath));
            if (utils.isElementPresent(disclosurePageTitle)) {
                isDisclosureOpened = true;
            } else {
                try {
                    waits.waitForElementVisibility(lockedEntryWarningMessage);
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
    }

    public boolean clickEditDisclosureButtonRelatedToCaseId(String caseId) throws InterruptedException {
        String xpath = String.format("//span[contains(text(), '%s')]//ancestor::td[contains(@class, 'CaseId')]"
                + "//following-sibling::td[contains(@class, 'EditAction')]//a", caseId);
        By nextPageButton = By.xpath("//a[@title='Go To Next Page']");

        while (utils.isElementPresent(nextPageButton)) {
            if (utils.isElementPresent(By.xpath(xpath))) {
                waits.waitForElementToBeClickableAndClick(By.xpath(xpath));
                return true;
            }
            utils.waitForTableProcessingToFinish();
            driver.findElement(By.xpath("//a[@title='Go To Next Page']")).click();
            waits.waitForSeconds("2");
        }
        // Check last page (after "next" button is gone)
        if (utils.isElementPresent(By.xpath(xpath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(xpath));
            return true;
        }
        return false; // Not found anywhere
    }

    public boolean clickEditDisclosureButtonRelatedToRememberedCaseId() throws InterruptedException {
        String xpath = String.format("//span[contains(text(), '%s')]//ancestor::td[contains(@class, 'CaseId')]"
                + "//following-sibling::td[contains(@class, 'EditAction')]//a", scenarioDataContainer
                .getValue("caseId"));

        By nextPageButton = By.xpath("//a[@title='Go To Next Page']");

        while (utils.isElementPresent(nextPageButton)) {
            if (utils.isElementPresent(By.xpath(xpath))) {
                waits.waitForElementToBeClickableAndClick(By.xpath(xpath));
                return true;
            }
            utils.waitForTableProcessingToFinish();
            driver.findElement(By.xpath("//a[@title='Go To Next Page']")).click();
            waits.waitForSeconds("2");
        }
        // Check last page (after "next" button is gone)
        if (utils.isElementPresent(By.xpath(xpath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(xpath));
            return true;
        }
        return false; // Not found anywhere
    }
}
