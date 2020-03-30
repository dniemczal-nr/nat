package com.netreveal.support;

import com.netreveal.support.customExceptions.NavigationItemNotFoundException;
import com.netreveal.support.customExceptions.NoSuccessPromptException;
import com.netreveal.support.customExceptions.ValueNotFoundInDropdown;
import com.netreveal.support.customExceptions.WrongTestValueException;

public class ExceptionHelper {

    public static void elementNotFoundInDropdown(String text) {
        throw new ValueNotFoundInDropdown(text);
    }

    public static void noSuccessPromptExc(String text) {
        throw new NoSuccessPromptException(text);
    }

    public static void navigationItemNotFoundExc(String text) {
        throw new NavigationItemNotFoundException(text);
    }

    public static void wrongTestValueExc(String text) {
        throw new WrongTestValueException(text);
    }

}
