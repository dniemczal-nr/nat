package com.netreveal.common.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.common.support.Waits;

public abstract class AbstractHomePage extends BasePage<AbstractHomePage> {

    public abstract AbstractHomePage getHomePage();

    public abstract AbstractMainMenuPage goToMainMenuSection();

    protected Waits waits = new Waits();
}
