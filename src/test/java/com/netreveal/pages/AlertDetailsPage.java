package com.netreveal.pages;

public abstract class AlertDetailsPage<T extends AlertDetailsPage<T>> extends CommonNetRevealPage<T> {

    public abstract boolean isButtonOnToolbarVisible(String buttonName);

}
