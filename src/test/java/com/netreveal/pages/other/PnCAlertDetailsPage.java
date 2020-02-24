package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CommonDataContainer;
import com.util.valuesMaps.MapOfKeyActions;
import com.util.valuesMaps.MapsOfClassesAuditLog;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class PnCAlertDetailsPage extends CommonNetRevealPage<PnCAlertDetailsPage> {
    public static PnCAlertDetailsPage initPnCAlertDetailsPage() {
        return new PnCAlertDetailsPage().get();
    }

    @FindBy(xpath = "//tr//span[normalize-space(@class)="
            + "\'pairRight fieldspan_GI_AlertDetails_AlertManagement_AlertID\']")
    private WebElement alertId;

    @FindBy(xpath = "//td[contains(.,\'Case:\')][contains(@class,\'sectionDetailRow\')]//a")
    private WebElement caseId;

    @FindBy(xpath = "//div[@id=\"outerSectionEIM_AlertKeyAction\"]"
            + "//div[contains(concat(\' \',normalize-space(@class),\' \'),\' collapsibleButtons \')]/a[1]")
    private WebElement firstAction;

    @FindBy(xpath = "//a[span[img[contains(@alt,\'Alert Audit Log\')]]]")
    private WebElement auditLog;

    @FindBy(xpath = "//input[contains(@name,\'DUE_DATE\')]")
    private WebElement dueDate;

    //change to xpath
    @FindBy(id = "GI__uUnlinkAlertFromCase(Linked)_spanicon")
    private WebElement unlinkButton;

    @FindBy(xpath = "//a[*[text()[normalize-space()=\'Subjects\']]]")
    private WebElement subjectsIcon;

    @FindBy(xpath = "//a[contains(@title,\'Alert Tasks\')]")
    private WebElement tasksIcon;

    @FindBy(xpath = "//a[contains(@title,\'Create new task\')]")
    private WebElement newTasksIcon;

    public void selectAlertAction(String action) {
        performKeyAction(mapFunction.returnWebElementByKeyActionNameFromMapOrAllMapValues(
                MapOfKeyActions.MAP_OF_ALERTS,action));
    }

    private void performKeyAction(WebElement element) {
        waits.waitForElementVisibility(element);
        new Actions(driver).pause(3000)
                .moveToElement(firstAction)
                .pause(3000)
                .moveToElement(element)
                .click(element)
                .build()
                .perform();
    }

    public void goToAuditLog() {
        utils.resetPageIfDead();
        waits.waitForElementToBeClickableAndClick(auditLog);
    }

    public void saveAlertId() {
        waits.waitForElementVisibility(alertId);
        commonDataContainer.putValue("alertid", alertId.getText());
    }

    public void saveCaseIdToCommonDataContainer() {
        CommonDataContainer  cDC = CommonDataContainer.getInstance();
        cDC.putValue("caseid",caseId.getText());
    }

    public void clickOnUnlinkInKA() {
        waits.waitForElementToBeClickableAndClick(unlinkButton);
    }

    public void goToCaseLinkedToAlert() {
        waits.waitForElementToBeClickableAndClick(caseId);
    }

    public void clickOnSubjectsIcon() {
        waits.waitForElementToBeClickableAndClick(subjectsIcon);
    }

    public void clickOnTasksIcon() {
        waits.waitForElementToBeClickableAndClick(tasksIcon);
    }

    public void clickOnNewTasksIcon() {
        waits.waitForElementToBeClickableAndClick(newTasksIcon);
    }

    public boolean checkIsColumnDisplayedByName(String name) {
        try {
            JavascriptExecutor js = ((JavascriptExecutor) driver);
            js.executeScript("window.scrollTo(0, document.body.scrollHeight)");
            driver.findElement(By.xpath("//td[contains(@class,\'mainScreenTableCell opened_vertical\')]"
                    + "[contains(.,\'Investigations\')]"
                    + "//th[contains(@class,"
                    + MapsOfClassesAuditLog.ALERT_INVESTIGATIONS_HEADER.get(name) + ")]"));
            return true;
        } catch (Exception e) {
            System.out.println("Element with column named " + name + " could not be found");
            return false;
        }

    }

    /**
     *
     * @param mapList
     */

    public void changeAndSaveDueDate(List<Map<String, String>> mapList) {
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", dueDate);
        waits.waitForElementVisibility(dueDate);
        for (Map<String, String> aList : mapList) {
            String value = aList.get("value");
            if (value != null) {
                dueDate.clear();
                System.out.println(">>> date due " + value);
                ((JavascriptExecutor) driver).executeScript("document.evaluate(\"//input[contains(@name,\'DUE_DATE\')]"
                        + "\", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.value=\'"
                        + value + "\'");
                WebElement saveButton = driver.findElement(By.xpath(""
                        + "//a[descendant::span[text()[normalize-space()=\'Save\']]]"));
                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", saveButton);
                waits.waitForElementToBeClickableAndClick(saveButton);
            }
        }
    }
}