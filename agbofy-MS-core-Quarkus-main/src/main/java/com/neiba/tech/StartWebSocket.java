package com.neiba.tech;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.websocket.*;
import jakarta.websocket.server.PathParam;
import jakarta.websocket.server.ServerEndpoint;
import org.jose4j.json.internal.json_simple.JSONObject;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@ServerEndpoint("/start-websocket/{userType}/{shopId}/{userId}")
@ApplicationScoped
public class StartWebSocket {

    public static final String USER_TYPE_DELIVERYMAN = "DELIVERYMAN";
    public static final String USER_TYPE_CLIENT = "CLIENT";
    public static final String USER_TYPE_CUSTOMER = "CUSTOMER";

    // {userType: [{userId:"ID", session: Session}] }
    static Map<String, List<Map<String, Object>>> sessions = new ConcurrentHashMap<>();

    @OnOpen
    public void onOpen(Session session, @PathParam("userType") String userType, @PathParam("shopId") String shopId, @PathParam("userId") String userId) {
        System.out.println("onOpen> " + userId + ": " + session.getId() + " <" + userType);

        List<Map<String, Object>> userSessionsForType = sessions.get(userType);
        //
        if (userSessionsForType == null) {
            userSessionsForType = new ArrayList<>();
        }

        Map<String, Object> sessionMap = new HashMap<>();
        sessionMap.put("userId", userId);
        sessionMap.put("shopId", shopId);
        sessionMap.put("session", session);
        userSessionsForType.add(sessionMap);

        sessions.put(userType, userSessionsForType);

        Map data = Map.of(
                "userId", userId,
                "userType", userType,
                "action", "online"
        );
        // broadcast(data.toString());
    }

    @OnClose
    public void onClose(Session session, @PathParam("userType") String userType, @PathParam("shopId") String shopId, @PathParam("userId") String userId) {
        System.out.println("onClose> " + userType);
        List<Map<String, Object>> userSessionsForType = sessions.get(userType);
        //
        if (userSessionsForType != null) {
            userSessionsForType.removeIf(sessionMap -> sessionMap.get("userId").equals(userId));
            sessions.put(userType, userSessionsForType);
        }
    }

    @OnError
    public void onError(Session session, @PathParam("userType") String userType, @PathParam("shopId") String shopId, @PathParam("userId") String userId, Throwable throwable) {
        System.out.println("onClose> " + userType);
        List<Map<String, Object>> userSessionsForType = sessions.get(userType);
        //
        if (userSessionsForType != null) {
            userSessionsForType.removeIf(sessionMap -> sessionMap.get("userId").equals(userId));
            sessions.put(userType, userSessionsForType);
        }
    }

    static public void sendEvent(JSONObject json, String userType, List<String> userIds) {
        Map<String, Session> _sessions = sessions.get(userType).stream()
                .filter(sessionMap -> userIds.contains(sessionMap.get("userId")))
                .collect(HashMap::new, (m, v) -> m.put(v.get("userId").toString(), (Session) v.get("session")), HashMap::putAll);
        effectiveSend(json, _sessions);
    }

    private static void effectiveSend(JSONObject json, Map<String, Session> _sessions) {
        if (_sessions == null || _sessions.isEmpty()) return;
        _sessions.forEach((s, session) ->
        {
            session.getAsyncRemote().sendText(json.toJSONString(), result -> {
                if (result.getException() != null) {
                    System.out.println("Unable to send message: " + result.getException());
                } else {
                    System.out.println("---------------------------");
                    System.out.println("Socket Message sent");
                    System.out.println(json.toJSONString());
                    System.out.println("---------------------------");
                }
            });
        });
    }

    static public void sendEvent(JSONObject json, String userType, String shopId) {
        Map<String, Session> _sessions = sessions.get(userType).stream()
                .filter(sessionMap -> sessionMap.get("shopId").equals(shopId))
                .collect(HashMap::new, (m, v) -> m.put(v.get("userId").toString(), (Session) v.get("session")), HashMap::putAll);
        effectiveSend(json, _sessions);
    }

    @OnMessage
    public void onMessage(String message, @PathParam("name") String name) {
        System.out.println("onMessage> " + name + ": " + message);
    }

    static public void broadcastEvent(JSONObject json) {
        Map<String, Session> _sessions = sessions.values().stream().flatMap(List::stream).collect(HashMap::new, (m, v) -> m.put(v.get("userId").toString(), (Session) v.get("session")), HashMap::putAll);

        _sessions.forEach((s, session) ->
        {
            session.getAsyncRemote().sendText(json.toJSONString(), result -> {
                if (result.getException() != null) {
                    System.out.println("Unable to send message: " + result.getException());

                }
            });
        });
    }
}
