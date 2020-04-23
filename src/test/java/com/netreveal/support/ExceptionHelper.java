package com.netreveal.support;

import com.netreveal.support.customExceptions.*;

public class ExceptionHelper {

    public static void elementNotFoundInDropdown(String text) {
        throw new ValueNotFoundInDropdown(text);
    }

    public static void noSuccessPromptExc(String text) {
        throw new NoSuccessPromptException(text);
    }

    public static void noPromptExc(String text) {
        throw new NoPromptException(text);
    }

    public static void navigationItemNotFoundExc(String text) {
        throw new NavigationItemNotFoundException(text);
    }

    public static void wrongTestValueExc(String text) {
        throw new WrongTestValueException(text);
    }

    public static void valueNotFoundInList(String text) {
        throw new ValueNotFoundException(text);
    }

    public static void valueNotFoundInList() {
        throw new ValueNotFoundException();
    }

    public static void entityInStatusNotFoundException(String text) {
        throw new EntityInStatusNotFoundException(text);
    }

}
