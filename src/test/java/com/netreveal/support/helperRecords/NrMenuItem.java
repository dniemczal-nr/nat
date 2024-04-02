package com.netreveal.support.helperRecords;

import java.util.List;

public record NrMenuItem(String name, boolean isExpected, boolean isSubmenu) {
    public NrMenuItem(String text) {
        this(text, false, false);
    }

    public NrMenuItem(List<String> strings) {
        this(strings.get(0), Boolean.parseBoolean(strings.get(1)), Boolean.parseBoolean(strings.get(2)));
    }
}
