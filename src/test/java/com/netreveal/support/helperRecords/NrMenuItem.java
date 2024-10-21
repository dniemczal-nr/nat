package com.netreveal.support.helperRecords;

import java.util.List;
import java.util.Objects;

public final class NrMenuItem {
    private final String name;
    private final boolean isExpected;
    private final boolean isSubmenu;

    NrMenuItem(String name, boolean isExpected, boolean isSubmenu) {
        this.name = name;
        this.isExpected = isExpected;
        this.isSubmenu = isSubmenu;
    }

    public String name() {
        return name;
    }

    public boolean isExpected() {
        return isExpected;
    }

    public boolean isSubmenu() {
        return isSubmenu;
    }

    @Override
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || obj.getClass() != this.getClass()) {
            return false;
        }
        var that = (NrMenuItem) obj;
        return Objects.equals(this.name, that.name)
                && this.isExpected == that.isExpected
                && this.isSubmenu == that.isSubmenu;
    }

    @Override
    public int hashCode() {
        return Objects.hash(name, isExpected, isSubmenu);
    }

    @Override
    public String toString() {
        return "NrMenuItem["
                + "name=" + name + ", "
                + "isExpected=" + isExpected + ", "
                + "isSubmenu=" + isSubmenu + ']';
    }

    public NrMenuItem(String text) {
        this(text, false, false);
    }

    public NrMenuItem(List<String> strings) {
        this(strings.get(0), Boolean.parseBoolean(strings.get(1)), Boolean.parseBoolean(strings.get(2)));
    }
}
