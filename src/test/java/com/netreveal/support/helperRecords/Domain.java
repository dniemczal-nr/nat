package com.netreveal.support.helperRecords;

import java.util.List;

public record Domain(String parentDomain, String domainName) {

    public Domain(List<String> strings) {
        this(strings.get(0), strings.get(1));
    }
}