package com.netreveal.support.glue;

import com.netreveal.support.helperRecords.Group;
import com.netreveal.support.helperRecords.Orgunit;

import java.util.HashSet;
import java.util.List;

public class TypeConverter {
    public static HashSet<Orgunit> twoDimStrListToOrgunitList(List<List<String>> inputLists) {
        HashSet<Orgunit> orgunits = new HashSet<>();
        for (var row : inputLists) {
            orgunits.add(new Orgunit(row.get(0), row.get(1), row.get(2), row.get(3)));
        }
        return orgunits;
    }

    public static HashSet<Group> twoDimStrListToGroupSet(List<List<String>> inputLists) {
        HashSet<Group> groups = new HashSet<>();
        for (var row : inputLists) {
            groups.add(new Group(row.get(0), row.get(1), row.get(2), row.get(3)));
        }
        return groups;
    }
}
