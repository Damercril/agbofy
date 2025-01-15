package com.neiba.tech.services.notifications;

import com.google.i18n.phonenumbers.PhoneNumberUtil;
import com.google.i18n.phonenumbers.Phonenumber;
import com.neiba.tech.core.senders.ISmsSender;
import com.neiba.tech.core.senders.OrangeSMS;
import jakarta.enterprise.context.ApplicationScoped;


@ApplicationScoped
public class SMSNotificationService {

    // send sms phone and message as parameters

    ISmsSender sender;

    public Boolean sendSms(String phone, String message) throws Exception {
        // normalize phone number indicatif is 225
        Phonenumber.PhoneNumber phoneNumber = PhoneNumberUtil.getInstance().parse(phone, "CI");
        phone = PhoneNumberUtil.getInstance().format(phoneNumber, PhoneNumberUtil.PhoneNumberFormat.E164);
        sender = new OrangeSMS();
        // Send
        return sender.send(phone.replaceAll("\\+", ""), message);
    }

    public void sendOtp(String phone, String message) throws Exception {
        sendSms(phone, message);
    }
}
