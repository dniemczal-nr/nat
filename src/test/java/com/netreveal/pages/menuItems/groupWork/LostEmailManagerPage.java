package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.Iterator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public class LostEmailManagerPage extends CommonNetRevealPage<LostEmailManagerPage> {

    public static LostEmailManagerPage initLostEmailManagerPage() {
        return new LostEmailManagerPage().get();
    }

    public void saveAlertIdOfFirstEmailWithoutAttachment() {
        scenarioDataContainer.putValue(alertId,findFirstEmailWithoutAttachemntThatContainsAlertId(getListOfEmailIds()));
    }

    public List<String> getListOfEmailIds() {
        By xpath = By.xpath("//a[contains(@title, 'Email ID')]");
        utils.waitForTableProcessingToFinish();
        List<WebElement> listOfWebElements = driver.findElements(xpath);
        return listOfWebElements.stream().map(WebElement::getText).collect(Collectors.toList());
    }

    private String findFirstEmailWithoutAttachemntThatContainsAlertId(List<String> emailIdsList) {
        By emailIdXpath;
        By viewEmailXpath;
        By noAttachmentsMessageXpath = By.xpath("//div[@id = 'NORD_Attached_Files']//div[text() = 'no rows found']");
        By emailPopupXpath =
                By.xpath("//div[@id = 'screenPopupContainer']//span[contains(@class, 'fieldspan_Email_Body')]");
        String emailContent;
        Iterator<String> emailListIterator = emailIdsList.iterator();
        //String regex = "[A-Z]{3}\\d{17}";
        String regex = "\\D\\d{9,}";
        Pattern pattern = Pattern.compile(regex);
        Matcher matcher;

        while (emailListIterator.hasNext()) {
            viewEmailXpath =
                    By.xpath("//a[text()='" + emailListIterator.next() + "']/parent::td/following-sibling::td/a/img");
            emailIdXpath = By.xpath("//a[text()='" + emailListIterator.next() + "']");
            waits.waitForElementToBeClickableAndClick(emailIdXpath);
            utils.waitForTableProcessingToFinish();

            if (utils.isElementPresent(noAttachmentsMessageXpath)) {
                utils.moveToElement(driver.findElement(viewEmailXpath));
                emailContent = driver.findElement(emailPopupXpath).getText();
                matcher = pattern.matcher(emailContent);
                if (matcher.find()) {
                    System.out.println("\n\n\n     F O U N D  M A T C H E R: \n\n"
                            + matcher.group() + "\n");
                    return matcher.group();
                }
            }

        }
        return null;
    }
}
