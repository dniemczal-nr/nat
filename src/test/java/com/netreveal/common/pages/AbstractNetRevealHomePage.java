package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;

public abstract class AbstractNetRevealHomePage extends BasePage<AbstractNetRevealHomePage> {

    public abstract AbstractNetRevealHomePage getNetRevealHomePage();

    public abstract AbstractNetRevealMainMenuPage goToMainMenuSection();
}
