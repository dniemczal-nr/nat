package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;

public abstract class AbstractHomePage extends BasePage<AbstractHomePage> {

    public abstract AbstractHomePage getHomePage();

    public abstract AbstractMainMenuPage goToMainMenuSection();
}
