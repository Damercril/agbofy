package com.neiba.tech.data.models;


import com.neiba.tech.core.annotations.RethinkTable;
import com.neiba.tech.data.enums.OTP_OPERATION_TYPE;
import com.rethinkdb.model.MapObject;

import java.time.OffsetDateTime;

@RethinkTable(tableName = "otps")
public class Otp extends BaseEntityModel {
    private String code;
    private String userId;
    private OTP_OPERATION_TYPE operationType;
    private OffsetDateTime usedAt;
    private OffsetDateTime expiresAt;

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public OTP_OPERATION_TYPE getOperationType() {
        return operationType;
    }

    public void setOperationType(OTP_OPERATION_TYPE operationType) {
        this.operationType = operationType;
    }

    public OffsetDateTime getUsedAt() {
        return usedAt;
    }

    public void setUsedAt(OffsetDateTime usedAt) {
        this.usedAt = usedAt;
    }

    public OffsetDateTime getExpiresAt() {
        return expiresAt;
    }

    public void setExpiresAt(OffsetDateTime expiresAt) {
        this.expiresAt = expiresAt;
    }

    @Override
    public MapObject<Object, Object> getDataRepresentation() {
        return super.getDataRepresentation()
                .with("userId", userId)
                .with("operationType", operationType)
                .with("usedAt", usedAt)
                .with("expiresAt", expiresAt)
                .with("code", code);
    }
}
