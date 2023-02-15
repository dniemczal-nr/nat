package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public class CardDetailsPage extends CommonNetRevealPage<CardDetailsPage> {

    public static CardDetailsPage initCardDetailsPage() {
        return new CardDetailsPage().get();
    }

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstAlertRow;

    @FindBy(xpath = "//a[contains(@id,'MainActionButton')]/img")
    private WebElement mainActionButton;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//img[@alt='MainActionButton']")
    private WebElement mainActionHover;

    @FindBy(xpath = "//span[@class=' cs-icon cs-icon-chevron-right']")
    private WebElement goToNextPage;

    @FindBy(xpath = "//input[contains(@id,'Score')]")
    private WebElement scoreField;

    @FindBy(xpath = "//span[contains(@id,'LinkCardToCurrentAlert')]/img")
    private WebElement linkAccountToCurrentAlertIcon;

    @FindBy(xpath = "//img[@src='/netreveal/imgs/CreateItem.png']")
    private WebElement linkCardToCaseButton;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    @FindBy(xpath = "//input[contains(@name,'CASE_IDENTIFIER')]")
    private WebElement caseIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstCaseName;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Alert')]")
    private WebElement alertsSection;

    public void navigateToTab(String tab) {
        String path = "//a[contains(@id,'tab')][contains(text(),'" + tab + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public boolean isRememberedAlertDescriptionPresent() {
        int i = 2;
        Boolean found = false;
        while (!found) {
            waits.waitForElementVisibility(firstAlertRow);
            String nextPagePath = "//a[contains(@aria-controls,'interactiveListTable')][contains(text(),'" + i + "')]";
            String path = "//td[contains(@class,'DESCRIPTION')][contains(text(),'"
                    + scenarioDataContainer.getValue("sampleText") + "')]";
            waits.waitForElementVisibility(alertsSection);
            found = utils.isElementPresent(By.xpath(path));
            if (found) {
                break;
            } else if (utils.isElementPresent(By.xpath(nextPagePath))) {
                waits.waitForElementToBeClickableAndClick(By.xpath(nextPagePath));
                String currentPagePath = "//a[contains(@class,'disabled')][contains(text(),'" + i + "')]";
                waits.waitForElementVisibility(By.xpath(currentPagePath));
            } else {
                break;
            }
            i++;
        }
        return found;
    }

    public void clickMainActionButtonWithOption(String option) {
        Actions actions = new Actions(driver);
        actions.moveToElement(mainActionHover)
                .build()
                .perform();
        String path = "//img[@alt='" + option + "']";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void fillRequiredToCreateNewAlertFields() {
        waits.waitForElementVisibility(descriptionField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(continueButton);
        scoreField.sendKeys("5");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isRememberedAlertIdPresent() {
        int i = 2;
        Boolean found = false;
        while (!found) {
            waits.waitForElementVisibility(firstAlertRow);
            String nextPagePath = "//a[contains(@aria-controls,'interactiveListTable')][contains(text(),'" + i + "')]";
            String path = "//td[contains(@class,'ALERT_IDENTIFIER')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("alertId") + "')]";
            waits.waitForElementVisibility(alertsSection);
            found = utils.isElementPresent(By.xpath(path));
            if (found) {
                break;
            } else if (utils.isElementPresent(By.xpath(nextPagePath))) {
                waits.waitForElementToBeClickableAndClick(By.xpath(nextPagePath));
                String currentPagePath = "//a[contains(@class,'disabled')][contains(text(),'" + i + "')]";
                waits.waitForElementVisibility(By.xpath(currentPagePath));
            } else {
                break;
            }
            i++;
        }
        return found;
    }

    public void clickLinkCardToCurrentAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkAccountToCurrentAlertIcon);
    }

    public boolean isRememberedCaseNamePresent() throws InterruptedException {
        String caseName = scenarioDataContainer.getValue("caseName");
        System.out.println(caseName);
        boolean found = false;
        boolean nextPagePresent = utils.isElementPresent(goToNextPage);
        while (nextPagePresent) {
            if (caseName.length() > 25) {
                String displayedCaseName = caseName.substring(0, 25);
                String path = "//td[contains(@class,'Case_Name')]//span[contains(text(),'" + displayedCaseName + "')]";
                System.out.println(path);
                found = utils.isElementPresent(By.xpath(path));
            } else {
                String path = "//td[contains(@class,'Case_Name')]//span[contains(text(),'" + caseName + "')]";
                System.out.println(path);
                found = utils.isElementPresent(By.xpath(path));
            }
            if (found) {
                return true;
            }
            goToNextPage.click();
            waits.waitForProcessingToFinish(processingTable);
            nextPagePresent = utils.isElementPresent(goToNextPage);
        }
        if (caseName.length() > 25) {
            String displayedCaseName = caseName.substring(0, 25);
            String path = "//td[contains(@class,'Case_Name')]//span[contains(text(),'" + displayedCaseName + "')]";
            System.out.println(path);
            found = utils.isElementPresent(By.xpath(path));
        } else {
            String path = "//td[contains(@class,'Case_Name')]//span[contains(text(),'" + caseName + "')]";
            System.out.println(path);
            found = utils.isElementPresent(By.xpath(path));
        }
        return found;
    }

    public void clickLinkCardToCaseButton() {
        waits.waitForElementToBeClickable(linkCardToCaseButton);
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].click();", linkCardToCaseButton);
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(caseNameField);
        caseNameField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
        scenarioDataContainer.putValue("caseName", utils.getTextWithUniqueTimestamp("BEAST text"));
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void findCaseById(String caseId) {
        waits.waitForElementVisibility(caseIdField);
        caseIdField.clear();
        caseIdField.sendKeys(caseId);
        searchButton.click();
    }

    public void getFirstCaseName() {
        String caseName = firstCaseName.getText();
        String selectedCaseName = caseName.substring(7);
        scenarioDataContainer.putValue("caseName", selectedCaseName);
    }

    public void selectFirstCase() {
        waits.waitForElementToBeClickableAndClick(firstCaseName);
    }
}