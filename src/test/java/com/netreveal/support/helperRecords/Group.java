package com.netreveal.support.helperRecords;

import java.util.List;

public record Group(String group, String domain, String orgunit, String role) {

    public Group(List<String> groupDefinition) {
        this(groupDefinition.get(0), groupDefinition.get(1), groupDefinition.get(2), groupDefinition.get(3));
    }
}
