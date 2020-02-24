package com.netreveal.pages;

import com.util.valuesMaps.MapsOfNames;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class HomePage extends CommonNetRevealPage<HomePage> {
    public static HomePage initHomePage() {
        return new HomePage().get();
    }

    @FindBy(xpath = "//a[text()[normalize-space()=\'Queued Claim Alerts\']]")
    private WebElement queuedAlertsTab;

    @FindBy(xpath = "//tr/td[contains(concat(\' \',normalize-space(@class),\' \'),"
            + "\'cell_CF__QueuedAlerts_AlertId\')]//a")
    private WebElement firstalertInTable;

    @FindBy(xpath = "//a[text()[normalize-space()=\'Next\']]")
    private WebElement nextResultPage;

    @FindBy(xpath = "//a[contains(@title,\'Home\')]")
    private WebElement homePageButton;

    public void clickOnQueuedClaimAlertsTab() {
        waits.waitForElementToBeClickableAndClick(queuedAlertsTab);
    }

    public void saveNotInvestigatedAlert() {
        WebElement element = returnButtonByName("Save");
        waits.waitForElementToBeClickableAndClick(element);
    }

    public void checkNotLockedAlert() {
        int foundCount = 0;
        int row = 1;
        int requiredNumberOfFound = 2;
        while (foundCount < requiredNumberOfFound) {
            while (row <= 20 && foundCount < requiredNumberOfFound) {
                waits.waitForElementVisibility(firstalertInTable);
                if (!isAlertLocked(row)) {
                    foundCount++;
                    clickOnCheckboxByRow(row);
                    saveAlertIdByRow(row,foundCount + "");
                }
                row++;
            }
            if (foundCount < requiredNumberOfFound) {
                row = 1;
                nextResultPage.click();
            }
        }
    }

    public void checkNotLockedAlertWithStatus(String status) {
        int foundCount = 0;
        int row = 1;
        int requiredNumberOfFound = 2;
        while (foundCount < requiredNumberOfFound) {
            while (row <= 20 && foundCount < requiredNumberOfFound) {
                waits.waitForElementVisibility(firstalertInTable);
                if (!isAlertLocked(row) && isInCorrectStatus(status,row + "")) {
                    foundCount++;
                    clickOnCheckboxByRow(row);
                    saveAlertIdByRow(row,foundCount + "");
                }
                row++;
            }
            if (foundCount < requiredNumberOfFound) {
                row = 1;
                nextResultPage.click();
            }
        }
    }

    public void clickNotLockedAlertWithStatus(String status) {

    }

    private boolean isAlertLocked(int rowNumber) {
        String path = "(//tr[td[contains(@class,\'cell_CF__QueuedAlerts_AlertId\')]])["
                + rowNumber + "]//td[img[contains(@alt,\'Row locked\')]]";
        try {
            utils.isElementPresent(driver.findElement(By.xpath(path)));
            return true;
        } catch (Exception e) {
            System.out.println("Alert is not locked on row number " + rowNumber);
            return false;
        }
    }

    private boolean isInCorrectStatus(String status, String rowId) {
        String path = "(//tr[td[contains(@class,\'cell_CF__QueuedAlerts_AlertId\')]])["
                + rowId + "]//td[contains(@class,\'cell_CF__QueuedAlerts_StatusCode\')]"
                + "[contains(.,\'" + status + "\')]";
        try {
            utils.isElementPresent(driver.findElement(By.xpath(path)));
            return true;
        } catch (Exception e) {
            System.out.println("Alert with status "
                    + status + " is not present on row number " + rowId);
            return false;
        }
    }

    private void clickOnCheckboxByRow(int rowNumber) {
        String path = "(//td/*[contains(@type,\'checkbox\')])["
                + rowNumber + "]";
        driver.findElement(By.xpath(path)).click();
    }

    private void clickOnAlertByRow(int rowNumber) {
        System.out.println("Click attempt on alert in row " + rowNumber);
        String path = "(//td[contains(@class,\'cell_CF__QueuedAlerts_AlertId\')]//a)["
                + rowNumber + "]";
        driver.findElement(By.xpath(path)).click();
    }

    private void clickOnAssignToMeAlertByRow(int rowNumber) {
        System.out.println("Click attempt on alert in row " + rowNumber);
        String path = "(//tr//td//a[contains(.,\'Assign to me\')])["
                + rowNumber + "]";
        driver.findElement(By.xpath(path)).click();
    }

    private void saveAlertIdByRow(int rowNumber,String namePart) {
        WebElement element = driver.findElement(By.xpath("(//td[contains(@class,\'cell_CF__QueuedAlerts_AlertId\')]/*)"
                + "[" + rowNumber + "]"));
        waits.waitForElementVisibility(element);
        commonDataContainer.putValue("alert_" + namePart, element.getText());
    }

    public void fillCloseNotInvestigateFields(List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                WebElement element = mapFunction.returnWebElementByNameValueAndMap(field,
                        MapsOfNames.MAP_OF_CLOSE_NOT_INVESTIGATED_FIELDS);
                if (doesElementHaveDropdown(element)) {
                    selectElementByVisibleText(element, value);
                } else {
                    enterValueToFieldOnPage(value, element);
                }
            }
        }
    }

    public void clickOnFirstNotLockedWithStatus(String status) {
        int foundCount = 0;
        int row = 1;
        int requiredNumberOfFound = 1;
        while (foundCount < requiredNumberOfFound) {
            while (row <= 20 && foundCount < requiredNumberOfFound) {
                waits.waitForElementVisibility(firstalertInTable);
                if (!isAlertLocked(row) && isInCorrectStatus(status,row + "")) {
                    foundCount++;
                    saveAlertIdByRow(row,foundCount + "");
                    clickOnAlertByRow(row);
                }
                row++;
            }
            if (foundCount < requiredNumberOfFound) {
                row = 1;
                nextResultPage.click();
            }
        }
    }

    public void clickAssignToMeWithStatus(String status) {
        int foundCount = 0;
        int row = 1;
        int requiredNumberOfFound = 1;
        while (foundCount < requiredNumberOfFound) {
            while (row <= 20 && foundCount < requiredNumberOfFound) {
                waits.waitForElementVisibility(firstalertInTable);
                if (!isAlertLocked(row) && isInCorrectStatus(status,row + "")) {
                    foundCount++;
                    saveAlertIdByRow(row,foundCount + "");
                    clickOnAssignToMeAlertByRow(row);
                }
                row++;
            }
            if (foundCount < requiredNumberOfFound) {
                row = 1;
                nextResultPage.click();
            }
        }
    }
}
