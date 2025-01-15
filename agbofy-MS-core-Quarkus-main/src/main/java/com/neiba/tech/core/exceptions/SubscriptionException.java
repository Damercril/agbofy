package com.neiba.tech.core.exceptions;

public class SubscriptionException extends Exception{
    Integer code;
    public SubscriptionException(String msg, Integer code) {
        super(msg);
        this.code = code;
    }

    public SubscriptionException() {
        super("Une erreur est survenue lors de l'abonnement. Veuillez réessayer plus tard.");
    }
}
