package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.MultipleWindowHelper;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

public class NarrativePage extends CommonNetRevealPage<NarrativePage> {
    public static NarrativePage initNarrativePage() {
        return new NarrativePage().get();
    }

    private static final String narrativeText = "Short test text for test.";

    public void performSpellCheck() {
        MultipleWindowHelper mwh = MultipleWindowHelper.getInstance();
        WebElement element = driver.findElement(By.xpath("//*[contains(@alt,\'Check Spelling\')]"));
        waits.waitForElementToBeClickableAndClick(element);
        mwh.changeWindowToLastFromAll();
    }

    public void enterNarrative() {
        WebElement element = driver.findElement(By.xpath("//*[contains(@name,\'CASE_NARRATIVE\')]"));
        waits.waitForElementVisibility(element);
        element.sendKeys(narrativeText);
    }

    public void save() {
        WebElement element = driver.findElement(By.xpath("//a[contains(.,\'Save\')]"));
        waits.waitForElementToBeClickableAndClick(element);
    }

    public void acceptPopUpAndGetBackToMainTab() {
        MultipleWindowHelper mwh = MultipleWindowHelper.getInstance();
        mwh.changeWindowToLastFromAll();
        mwh.closeLastWindow();
        mwh.changeWindowToLastFromAll();
    }
}
