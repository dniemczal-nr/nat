package com.netreveal.support.helperRecords;

public record NrMenuItem(String name, boolean isSubmenu) {
    public NrMenuItem(String text) {
        this(text, false);
    }
}
