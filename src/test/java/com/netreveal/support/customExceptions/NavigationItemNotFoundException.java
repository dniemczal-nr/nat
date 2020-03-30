package com.netreveal.support.customExceptions;

public class NavigationItemNotFoundException extends RuntimeException {

    /**
     * 
     */
    private static final long serialVersionUID = 1L;

    public NavigationItemNotFoundException(String message) {
        super("Could not find navigation element \n" + message);
    }

}
