package com.netreveal.pages.Alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateAlertStepOnePage extends CommonNetRevealPage<CreateAlertStepOnePage> {
    public static CreateAlertStepOnePage initCreateAlertStepOnePage() {
        return new CreateAlertStepOnePage().get();
    }

    @FindBy(xpath = "//div[@id='EIM_ChangeAlertType_1__EIM_AlertDetails_1']//descendant::textarea[1]")
    private WebElement alertDescription;

    @FindBy(xpath = "//td[@class='sectionDetailRow  row-2 col-0  first-col']//descendant::select[1]")
    private WebElement typeSubtype;

    @FindBy(xpath = "//td[@class='sectionDetailRow  row-2 col-1  ']//descendant::select[1][1]")
    private WebElement organizationUnit;

    @FindBy(xpath = "//a[@class='textbutton right']//descendant::span[1]")
    private WebElement save;

    public void fillAlertDescription(String description) {
        waits.waitForElementVisibility(alertDescription);
        alertDescription.sendKeys(description);
    }

    public void clickNextPageButton() {
        waits.waitForElementToBeClickableAndClick(save);
    }
}