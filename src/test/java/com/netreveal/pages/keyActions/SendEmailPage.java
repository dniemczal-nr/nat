package com.netreveal.pages.keyActions;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class SendEmailPage extends CommonNetRevealPage<SendEmailPage> {
    public static SendEmailPage initNotificationPage() {
        return new SendEmailPage().get();
    }

    @FindBy(xpath = "(//*[contains(@name,\'SUBJECT\')])[2]")
    private WebElement secondSubjectInput;

    @FindBy(xpath = "//*[contains(@name,\'SUBJECT\')]")
    private WebElement firstSubjectInput;

    @FindBy(xpath = "//*[contains(@name,\'USER_EMAIL\')]")
    private WebElement addressInput;

    @FindBy(xpath = "//*[contains(@name,\'MESSAGE_BODY\')]")
    private WebElement emailBody;

    private final String customMessage = "Dear Sir or Madam,\n"
            + "This is auto generated message.\nNext line.\n\nKind Regards.";

    public void sendEmail() {
        returnButtonByName("Send").click();
        dateFromServer.saveDateToCommonContainer();
    }

    public void fillEmailFormFields(List<Map<String, String>> mapList) {
        fillFieldsForListOfValuesByMapAndFieldName(mapList);
    }

    private void fillFieldsForListOfValuesByMapAndFieldName(List<Map<String,
            String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field.toLowerCase()) {
                    case "subject":
                        WebElement element = returnCorrectWebElementIfPresentSubject();
                        waits.waitForElementVisibility(element);
                        element.sendKeys(value);
                        break;
                    case "email address":
                        waits.waitForElementVisibility(addressInput);
                        addressInput.clear();
                        addressInput.sendKeys(value);
                        break;
                    default:
                        System.out.println("Wrong value been passed, correct is : subject, email address");
                        break;
                }
            }
        }
    }

    public void addDefaultEmailMessage() {
        waits.waitForElementVisibility(emailBody);
        emailBody.clear();
        emailBody.sendKeys(customMessage);
    }

    private WebElement returnCorrectWebElementIfPresentSubject() {
        if (utils.isElementPresent(secondSubjectInput)) {
            return secondSubjectInput;
        } else {
            return firstSubjectInput;
        }
    }
}
