package com.netreveal.pages;

import com.netreveal.support.pages.EimSubmitDisclosure;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.stream.Collectors;

public class EimFileDisclosurePage extends CommonNetRevealPage<EimFileDisclosurePage> {

    @FindBy(xpath = "//select[contains(@id, 'REASON')]")
    private WebElement reasonDropdown;

    @FindBy(xpath = "//textarea[contains(@id, 'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[text()= 'Perform']")
    private WebElement performButton;

    public static EimFileDisclosurePage initPage() {
        return new EimFileDisclosurePage().get();
    }

    public void fillActionCommentForm(EimSubmitDisclosure eimSubmitDisclosure) {
        waits.waitForElementVisibility(reasonDropdown);
        utils.selectElementByVisibleText(reasonDropdown, eimSubmitDisclosure.getReason());
        utils.fillTextField(commentField, eimSubmitDisclosure.getComment());
        waits.waitForElementToBeClickableAndClick(performButton);
    }

    public List<String> getReasonDropdownOption() {
        waits.waitForElementToBeClickable(reasonDropdown);
        return new Select(reasonDropdown).getOptions()
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public boolean isCommentTextareaVisible() {
        return utils.isElementPresent(commentField);
    }

}
