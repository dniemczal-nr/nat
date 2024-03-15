package com.netreveal.support.helperRecords;

import java.util.List;

public record Role(String role, String domain, String orgunit) {

    public Role(List<String> roleDefinition) {
        this(roleDefinition.get(0), roleDefinition.get(1), roleDefinition.get(2));
    }
}
