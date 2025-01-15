package com.neiba.tech.core.commons;


import javax.crypto.Cipher;
import java.io.File;
import java.math.BigInteger;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.security.*;
import java.security.interfaces.RSAPrivateKey;
import java.security.interfaces.RSAPublicKey;
import java.security.spec.PKCS8EncodedKeySpec;
import java.security.spec.X509EncodedKeySpec;
import java.text.Normalizer;
import java.text.SimpleDateFormat;
import java.time.Instant;
import java.time.OffsetDateTime;
import java.time.ZoneOffset;
import java.util.Base64;
import java.util.Date;
import java.util.Locale;
import java.util.Random;

public class Utilities {
    final static int otpLength = 4;

    public static String hashData(String otp) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] messageDigest = md.digest(otp.getBytes(StandardCharsets.UTF_8));
            BigInteger no = new BigInteger(1, messageDigest);
            StringBuilder hashtext = new StringBuilder(no.toString(16));
            while (hashtext.length() < 32) {
                hashtext.insert(0, "0");
            }
            return hashtext.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException(e);
        }
    }

    public static String MD5(String s) {
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            byte[] b = messageDigest.digest(s.getBytes(StandardCharsets.UTF_8));
            BigInteger bigint = new BigInteger(1, b);
            return String.format("%032X", bigint);
        } catch (NoSuchAlgorithmException e) {
            System.err.println("No such algorithm");
        }
        return null;
    }

    public String MD5(String... s) {
        try {
            String code = String.join("", s);
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            byte[] b = messageDigest.digest(code.getBytes(StandardCharsets.UTF_8));
            BigInteger bigint = new BigInteger(1, b);
            return String.format("%032X", bigint);
        } catch (NoSuchAlgorithmException e) {
            System.err.println("No such algorithm");
        }
        return null;
    }

    public static final String upper = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";

    public static final String lower = upper.toLowerCase(Locale.ROOT);

    public static final String digits = "0123456789";

    public static final String alphanum = upper + lower + digits;
    public static final String PRIVATE_KEY = "-----BEGIN PRIVATE KEY-----\n" + "MIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQDQwNvjGnhaxDgO\n" + "oHwoJxBlvsm9ypD4KoPRJRM1+RfRltPaP3LoHmAySpt3zeL1xIVau3T5nChyZOGt\n" + "Dud65bORTIAAQueHncDyfcv6W+hjHknumXKC4eeqLg99/VE/s6r1NyR4jTjPj0E4\n" + "X86nGqi+k1OZ6Q4HDWHt1zA6PLSbBxiCqbFipTaztEJsaWNeMA8FaQIYFc5Pkecy\n" + "Z+MrQtcMx6pxJHI+LpikjJvVvDzn/k5NXJzLiOu0Hme40y4JMTzG8LyqaKWw2/Ah\n" + "eti/z4CjR2YfFSm3BGZWaGZGuMIJowMP9IwOsxsQt2DQph3YzjELdOUVkWg6xVef\n" + "/BpXUOjlAgMBAAECggEAHbppVgUuAJcS+JpINBukDSlHZ5zSWlULopwqCTSo/LMD\n" + "BoCkp4Oz5VWUoFIUsTVEXHB3rxha9jeBn/iQZIMTuGxxihf9CuYfVSkvBD9Ub9Ef\n" + "bDg0A4mSSTz3/dQ2XuECRpuMuRI7deuLuTCDqG52e3VVoYR79+si+BD+ED0W50Cw\n" + "g/UB5pWqlxx6DqOJRKSkQBa1tJlx4Iq56fYzJrgWOsdFIhsaiaRxNQPfzZmdfiZ2\n" + "VcYsKBaaGsaE3vpIfGMpCvuUzbsyj+upuS8DdU+V817J4XTscekJngQ08orjmXYD\n" + "lwlWMnTr9wicgcvo6mFMNXyCplVlDaF3exbcY4r93QKBgQDyxAQKp9ZxYb7icWNl\n" + "spSXkvtWdvr+gz/5Dt0M81VuiB9tog8PmZCyK5J4CbkTyoluaRJzbTA5rXT784hc\n" + "01IIHOEYZtqC6SuVvoUC0LbCl3TWksdDRrn4eV4AVtfszLPpj8WkocUf4lzs5/pd\n" + "NXqY275iuWub9ZhjbOAdCVm+wwKBgQDcIiyw3McA4DTQmmZ2kyuHjjczc7RndNur\n" + "PykoNSaEnBiCVSAQsMTFp37SUXIVSjkJlART7prnsf9B+1oHJV53j6EbPqUyMTRF\n" + "hFJkjwmDBNzQADMTpafI7ZXg4hXuw+znYrLOalkU/lX3iDeYo0QNnkL/6McZuwav\n" + "xmyQev6PNwKBgH+/pHzS+2ao0CErF+oxQj5NC1PhwoziFm0CZFJnTkKfASLZD+He\n" + "pqULhsUCINGIWC+wvRPelm0TmSbobY6jaVx5jf4gScZv2w6utiHYIQRfXQ15KcB+\n" + "XGijvVKiYHfs9JPoo1HSCwCPRuUn4bjg5oW/xP0Ao97rK2jOp1TAUeivAoGBAL9b\n" + "jdHo+a0POZokvfFRmcNqox289RQCB3rjmtly6prYPo39hbQ8lbDkG2CkoDFVpiNn\n" + "YiO8BThoCObIosgXefkhCAFxAZWSJEhR8HWtyaz1KyY9JilsFWCa93DX2A0IkAXM\n" + "THcXB30yYnSdGwc61cuoycFADuOVKwjdyj4GTQcdAoGBANcobeoOfilUSECWGEzd\n" + "1Uyd7FxhbvQZNmnItb7YZxZTPlPlNeXT6uC2UGd+2naMRyoNdKmuHb7Pg8zeryhH\n" + "eI/ECYiuT6WH6ckSRv37ZNBTYNv7xDBps37cPuUP1qUe0aH+lp5YBEE04xPeX8SG\n" + "br0ShQnpYX7ogbsgMMsJRJtR\n" + "-----END PRIVATE KEY-----";
    public static final String PUBLIC_KEY = "-----BEGIN PUBLIC KEY-----\n" + "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA0MDb4xp4WsQ4DqB8KCcQ\n" + "Zb7JvcqQ+CqD0SUTNfkX0ZbT2j9y6B5gMkqbd83i9cSFWrt0+ZwocmThrQ7neuWz\n" + "kUyAAELnh53A8n3L+lvoYx5J7plyguHnqi4Pff1RP7Oq9TckeI04z49BOF/Opxqo\n" + "vpNTmekOBw1h7dcwOjy0mwcYgqmxYqU2s7RCbGljXjAPBWkCGBXOT5HnMmfjK0LX\n" + "DMeqcSRyPi6YpIyb1bw85/5OTVycy4jrtB5nuNMuCTE8xvC8qmilsNvwIXrYv8+A\n" + "o0dmHxUptwRmVmhmRrjCCaMDD/SMDrMbELdg0KYd2M4xC3TlFZFoOsVXn/waV1Do\n" + "5QIDAQAB\n" + "-----END PUBLIC KEY-----";

    public static String generateOTPCode() {
        Random randomGenerator = new Random();
        //Integer randomInt = 10000 + randomGenerator.nextInt(Integer.parseInt(getAppParameters("otp.max.value")));
        Integer randomInt = randomGenerator.nextInt(100000) + 1;
        //Integer randomInt = randomGenerator.nextInt(Integer.parseInt(getAppParameters("otp.max.value")));
        String generated = randomInt.toString();
        if (generated.length() < otpLength) {
            for (int i = 0; i <= (otpLength - generated.length()); i++) {
                generated += "0";
            }
        } else {
            generated = generated.substring(0, otpLength);
        }
        return generated;
    }

    public static String generateOTPCode(int length) {
        Random randomGenerator = new Random();
        //Integer randomInt = 10000 + randomGenerator.nextInt(Integer.parseInt(getAppParameters("otp.max.value")));
        Integer randomInt = randomGenerator.nextInt(100000) + 1;
        //Integer randomInt = randomGenerator.nextInt(Integer.parseInt(getAppParameters("otp.max.value")));
        String generated = randomInt.toString();
        if (generated.length() < length) {
            for (int i = 0; i <= (length - generated.length()); i++) {
                generated += randomGenerator.nextInt(10);// add random int between 0 and 9
            }
        } else {
            generated = generated.substring(0, otpLength);
        }
        return generated;
    }


    public static String generateOperationCode(int length) {
        Random random = new SecureRandom();
        if (length < 1) throw new IllegalArgumentException();
        char[] symbols = alphanum.toCharArray();
        char[] buf = new char[length];
        for (int idx = 0; idx < buf.length; ++idx)
            buf[idx] = symbols[random.nextInt(symbols.length)];
        return new String(buf);
    }


    public static String formatDate(String format, Date date) {
        SimpleDateFormat formater = null;
        formater = new SimpleDateFormat(format);
        return formater.format(date);
    }

    public static PublicKey getPublicKey() throws Exception {

        return readPublicKey(PUBLIC_KEY);
    }

    public static String signDataBase64(String data) throws Exception {

        //Getting the public key from the key pair
        PublicKey publicKey = readPublicKey(PUBLIC_KEY);

        //Creating a Cipher object
        Cipher cipher = Cipher.getInstance("RSA/ECB/PKCS1Padding");
        //Initializing a Cipher object
        cipher.init(Cipher.ENCRYPT_MODE, publicKey);
        //Add data to the cipher
        byte[] input = data.getBytes();
        cipher.update(input);
        //encrypting the data
        byte[] cipherText = cipher.doFinal();
        return Base64.getEncoder().encodeToString(cipherText);
    }

    public static String decodeDataBase64(String qrcodeBase64Data) throws Exception {
        //Getting the public key from the key pair

        //Creating a Cipher object
        Cipher cipher = Cipher.getInstance("RSA/ECB/PKCS1Padding");

        //Initializing the same cipher for decryption
        cipher.init(Cipher.DECRYPT_MODE, readPrivateKey(PRIVATE_KEY));

        byte[] cipher64 = Base64.getDecoder().decode(qrcodeBase64Data);
        //Decrypting the text
        byte[] decipheredText = cipher.doFinal(cipher64);
        return new String(decipheredText);
    }

    public static RSAPublicKey readPublicKey(String key) throws Exception {

        String publicKeyPEM = key.replace("-----BEGIN PUBLIC KEY-----", "").replaceAll(System.lineSeparator(), "").replace("-----END PUBLIC KEY-----", "");

        byte[] encoded = Base64.getDecoder().decode(publicKeyPEM);

        KeyFactory keyFactory = KeyFactory.getInstance("RSA");
        X509EncodedKeySpec keySpec = new X509EncodedKeySpec(encoded);
        return (RSAPublicKey) keyFactory.generatePublic(keySpec);
    }

    public static RSAPublicKey readPublicKey(File file) throws Exception {
        String key = new String(Files.readAllBytes(file.toPath()), Charset.defaultCharset());

        String publicKeyPEM = key.replace("-----BEGIN PUBLIC KEY-----", "").replaceAll(System.lineSeparator(), "").replace("-----END PUBLIC KEY-----", "");

        byte[] encoded = Base64.getDecoder().decode(publicKeyPEM);

        KeyFactory keyFactory = KeyFactory.getInstance("RSA");
        X509EncodedKeySpec keySpec = new X509EncodedKeySpec(encoded);
        return (RSAPublicKey) keyFactory.generatePublic(keySpec);
    }

    public static RSAPrivateKey readPrivateKey(String key) throws Exception {

        String privateKeyPEM = key.replace("-----BEGIN PRIVATE KEY-----", "").replaceAll(System.lineSeparator(), "").replace("-----END PRIVATE KEY-----", "");

        byte[] encoded = Base64.getDecoder().decode(privateKeyPEM);

        KeyFactory keyFactory = KeyFactory.getInstance("RSA");
        PKCS8EncodedKeySpec keySpec = new PKCS8EncodedKeySpec(encoded);
        return (RSAPrivateKey) keyFactory.generatePrivate(keySpec);
    }

    public static RSAPrivateKey readPrivateKey(File file) throws Exception {
        String key = new String(Files.readAllBytes(file.toPath()), Charset.defaultCharset());

        String privateKeyPEM = key.replace("-----BEGIN PRIVATE KEY-----", "").replaceAll(System.lineSeparator(), "").replace("-----END PRIVATE KEY-----", "");

        byte[] encoded = Base64.getDecoder().decode(privateKeyPEM);

        KeyFactory keyFactory = KeyFactory.getInstance("RSA");
        PKCS8EncodedKeySpec keySpec = new PKCS8EncodedKeySpec(encoded);
        return (RSAPrivateKey) keyFactory.generatePrivate(keySpec);
    }

    public static String removeAccents(String input) {
        // Normaliser la chaîne en utilisant la forme de compatibilité
        String normalizedString = Normalizer.normalize(input, Normalizer.Form.NFKD);

        // Supprimer les caractères diacritiques (accents)
        String nonAccentedString = normalizedString.replaceAll("\\p{M}", "");

        return nonAccentedString;
    }

    public static OffsetDateTime ofInstant(Instant instant) {
        return OffsetDateTime
                .ofInstant(instant, ZoneOffset.UTC);
    }
}