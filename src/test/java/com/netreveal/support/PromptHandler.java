package com.netreveal.support;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.WebElement;

public class PromptHandler extends BasePage<PromptHandler> {

    private Waits waits = new Waits();

    public PromptHandler(){
    }

    public static boolean isElementPresentHasText(WebElement element, String textValue) {
        return element.getText().contains(textValue);
    }
}
