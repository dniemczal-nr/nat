package com.util;

import com.frameworkium.core.ui.pages.BasePage;

public class MultipleWindowHelper extends BasePage<MultipleWindowHelper> {

    private static MultipleWindowHelper instance;

    public static MultipleWindowHelper getInstance() {
        if (instance == null) {
            instance = new MultipleWindowHelper();
        }
        return instance;
    }

    private String defaultWindow;

    private MultipleWindowHelper() {
        this.defaultWindow = driver.getWindowHandle();
    }

    public void changeWindowToLastFromAll() {
        for (String handle1 : driver.getWindowHandles()) {
            driver.switchTo().window(handle1);
        }
    }

    public void closeLastWindow() {
        for (String handle1 : driver.getWindowHandles()) {
            driver.switchTo().window(handle1);
        }
        driver.close();
    }

}
