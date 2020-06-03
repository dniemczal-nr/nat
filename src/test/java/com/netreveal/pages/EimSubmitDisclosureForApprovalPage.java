package com.netreveal.pages;

import com.netreveal.support.pages.EimSubmitDisclosure;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.stream.Collectors;

public class EimSubmitDisclosureForApprovalPage extends CommonNetRevealPage<EimSubmitDisclosureForApprovalPage> {

    @FindBy(xpath = "//select[contains(@id, 'SUPERVISOR')]")
    private WebElement approverDropDown;

    @FindBy(xpath = "//select[contains(@id, 'REASON')]")
    private WebElement reasonDropDown;

    @FindBy(xpath = "//textarea[contains(@id, 'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id, 'Perform')]")
    private WebElement performButton;

    public static EimSubmitDisclosureForApprovalPage initPage() {
        return new EimSubmitDisclosureForApprovalPage().get();
    }

    public List<String> getUsersFromApproverDropdown() {
        waits.waitForElementVisibility(approverDropDown);
        return new Select(approverDropDown).getOptions()
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public void fillActionCommentForm(EimSubmitDisclosure eimSubmitDisclosure) {
        waits.waitForElementVisibility(approverDropDown);
        utils.selectElementByVisibleText(approverDropDown, eimSubmitDisclosure.getApprover());
        utils.selectElementByVisibleText(reasonDropDown, eimSubmitDisclosure.getReason());
        utils.fillTextField(commentField, eimSubmitDisclosure.getComment());
        waits.waitForElementToBeClickableAndClick(performButton);
    }
}
