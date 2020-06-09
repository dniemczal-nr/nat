package com.netreveal.pages.workflowsRelatedPages;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.EimSubmitDisclosure;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.stream.Collectors;

public class EimApproveDisclosurePage extends CommonNetRevealPage<EimApproveDisclosurePage> {

    @FindBy(xpath = "//select[contains(@id, 'REASON_CODE')]")
    private WebElement reasonDropdown;

    @FindBy(xpath = "//textarea[contains(@id, 'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id, 'Approve')]")
    private WebElement approveButton;

    public static EimApproveDisclosurePage initEimApproveDisclosurePage() {
        return new EimApproveDisclosurePage().get();
    }

    public void selectReason(String option) {
        waits.waitForElementVisibility(reasonDropdown);
        utils.selectElementByVisibleText(reasonDropdown, option);
    }

    public void enterCommentAndSubmit(String text) {
        waits.waitForElementToBeClickable(commentField);
        commentField.sendKeys(text);
        waits.waitForElementToBeClickableAndClick(approveButton);
    }

    public void fillActionCommentForm(EimSubmitDisclosure eimSubmitDisclosure) {
        waits.waitForElementVisibility(reasonDropdown);
        utils.selectElementByVisibleText(reasonDropdown, eimSubmitDisclosure.getReason());
        utils.fillTextField(commentField, eimSubmitDisclosure.getComment());
        waits.waitForElementToBeClickableAndClick(approveButton);
    }

    public List<String> getReasonDropdownOptions() {
        waits.waitForElementToBeClickable(reasonDropdown);
        return new Select(reasonDropdown).getOptions()
                .stream()
                .map(WebElement::getText)
                .filter(element -> !element.isEmpty())
                .collect(Collectors.toList());
    }

    public boolean isCommentTextareaVisible() {
        return utils.isElementPresent(commentField);
    }
}
