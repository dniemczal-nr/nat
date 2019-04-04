package com.netreveal.pages.menuItems.ApplicationBuilder;

import com.netreveal.pages.CommonNetRevealPage;

public class DependencyGraphPage extends CommonNetRevealPage {
    public static DependencyGraphPage initDependencyGraphPage() {
        return (DependencyGraphPage) new DependencyGraphPage().get();
    }
}
