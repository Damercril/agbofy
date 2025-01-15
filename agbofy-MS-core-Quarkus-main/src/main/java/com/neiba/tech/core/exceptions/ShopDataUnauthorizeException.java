package com.neiba.tech.core.exceptions;

public class ShopDataUnauthorizeException extends Exception{
    public ShopDataUnauthorizeException(String message) {
        super(message);
    }

    public ShopDataUnauthorizeException() {
        super("Vous n'avez pas les droits pour accéder à ces données.");
    }
}
