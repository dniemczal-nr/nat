package com.netreveal.support.glue;

import com.netreveal.support.helperRecords.Orgunit;
import com.netreveal.support.helperRecords.Role;

import java.util.HashSet;
import java.util.List;

public class TypeConverter {
    public static HashSet<Orgunit> twoDimStrListToOrgunitList(List<List<String>> inputLists) {
        HashSet<Orgunit> orgunits = new HashSet<>();
        for (var row : inputLists) {
            orgunits.add(new Orgunit(row.get(0), row.get(1), row.get(2)));
        }
        return orgunits;
    }

    public static HashSet<Role> twoDimStrListToRoleSet(List<List<String>> inputLists) {
        HashSet<Role> roles = new HashSet<>();
        for (var row : inputLists) {
            roles.add(new Role(row.get(0), row.get(1), row.get(2)));
        }
        return roles;
    }
}
