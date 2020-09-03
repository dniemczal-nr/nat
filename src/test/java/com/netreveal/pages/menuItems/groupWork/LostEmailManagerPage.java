package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.Iterator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.alertId;
import static com.netreveal.support.ScenarioDataContainer.Property.emailDate;

public class LostEmailManagerPage extends CommonNetRevealPage<LostEmailManagerPage> {
    @FindBy(xpath = "(//tr[@role = 'row'])[1]")
    private WebElement columnsRow;

    public static LostEmailManagerPage initLostEmailManagerPage() {
        return new LostEmailManagerPage().get();
    }

    public void saveActiveAlertIdOfFirstEmailWithoutAttachment() {
        scenarioDataContainer.putValue(alertId,
                findFirstEmailThatContainsAlertId(getListOfEmailsWithoutAttachmentsDates(), "active alert test"));
    }

    public void saveInactiveAlertIdOfFirstEmailWithoutAttachment() {
        scenarioDataContainer.putValue(alertId,
                findFirstEmailThatContainsAlertId(getListOfEmailsWithoutAttachmentsDates(), "inactive alert test"));
    }

    public void saveActiveAlertIdOfFirstEmailWithAttachment() {
        scenarioDataContainer.putValue(alertId,
                findFirstEmailThatContainsAlertId(getListOfEmailsWithAttachmentsDates(), "active alert test"));
    }

    public List<String> getListOfEmailsWithoutAttachmentsDates() {
        By xpath = By.xpath(
                "//a[text() = 'Open email']/parent::td/preceding-sibling::td[contains(@class, 'STATUS_DATE')]");
        utils.waitForTableProcessingToFinish();
        List<WebElement> listOfWebElements = driver.findElements(xpath);
        return listOfWebElements.stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getListOfEmailsWithAttachmentsDates() {
        By xpath = By.xpath("//a[text() = 'Open email attached files']"
                + "/parent::td/preceding-sibling::td[contains(@class, 'STATUS_DATE')]");
        utils.waitForTableProcessingToFinish();
        List<WebElement> listOfWebElements = driver.findElements(xpath);
        return listOfWebElements.stream().map(WebElement::getText).collect(Collectors.toList());
    }

    private String findFirstEmailThatContainsAlertId(List<String> emailIdsList, String regex2) {
        By viewEmailXpath;
        By emailPopupXpath =
                By.xpath("//div[@id = 'screenPopupContainer']//span[contains(@class, 'fieldspan_Email_Body')]");
        String emailContent;
        Iterator<String> emailListIterator = emailIdsList.iterator();
        String regex = "[A-Z]{3}\\d{18}";
        Pattern pattern = Pattern.compile(regex);
        Matcher matcher;

        Pattern pattern2 = Pattern.compile(regex2);
        Matcher matcher2;

        while (emailListIterator.hasNext()) {
            String currentEmailDate = emailListIterator.next();
            viewEmailXpath =
                    By.xpath("//td[text()='" + currentEmailDate + "']/following-sibling::td/a/img");
            WebElement linkToCurrentEmail;


            linkToCurrentEmail = driver.findElement(By.xpath("//td[text()='" + currentEmailDate
                    + "']/following-sibling::td/a[contains(text(), 'Open email')]"));

            if (utils.isElementPresent(linkToCurrentEmail)) {
                utils.moveToElement(driver.findElement(viewEmailXpath));
                emailContent = driver.findElement(emailPopupXpath).getText();
                matcher = pattern.matcher(emailContent);
                matcher2 = pattern2.matcher(emailContent);

                if (matcher.find() && matcher2.find()) {
                    System.out.println("\n\n\n     F O U N D  M A T C H E R: \n\n"
                            + matcher.group() + "\nEmail Date: " + currentEmailDate + "\n");
                    scenarioDataContainer.putValue(emailDate, currentEmailDate);
                    return matcher.group();
                }
            }
        }
        return null;
    }

    public void selectCheckboxForSavedEmailId(String emailDate) {
        By xpath = By.xpath("//td[text()='" + emailDate + "']/preceding-sibling::td/input");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public List<String> getListOfColumns() {
        By xpath = By.xpath("//th/div");
        waits.waitForElementVisibility(columnsRow);
        return driver.findElements(xpath).stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public boolean doesEmailBodyColumnContainsHyperlink() {
        return utils.isElementPresent(By.xpath("(//td[contains(@class, 'INFO')]/a)[1]"));
    }
}
