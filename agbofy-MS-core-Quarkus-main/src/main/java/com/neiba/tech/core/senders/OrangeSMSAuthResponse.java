package com.neiba.tech.core.senders;


import com.fasterxml.jackson.annotation.JsonProperty;

public class OrangeSMSAuthResponse {
    private String tokenType;
    private String accessToken;
    private long expiresIn;

    @JsonProperty("token_type")
    public String getTokenType() { return tokenType; }
    @JsonProperty("token_type")
    public void setTokenType(String value) { this.tokenType = value; }

    @JsonProperty("access_token")
    public String getAccessToken() { return accessToken; }
    @JsonProperty("access_token")
    public void setAccessToken(String value) { this.accessToken = value; }

    @JsonProperty("expires_in")
    public long getExpiresIn() { return expiresIn; }
    @JsonProperty("expires_in")
    public void setExpiresIn(long value) { this.expiresIn = value; }
}
