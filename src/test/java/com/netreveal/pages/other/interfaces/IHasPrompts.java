package com.netreveal.pages.other.interfaces;

import org.openqa.selenium.WebElement;

public interface IHasPrompts {

    boolean isElementPresentHasText(WebElement element, String textValue);

    boolean checkIsSuccessPromptVisible();

}
