package com.kannova.app;
import java.lang.reflect.Method;
public final class AirEditor39aPolicyTest {
    public static void main(String[] args)throws Exception {
        Method m=AirEditor39a.class.getDeclaredMethod("safe",String.class);m.setAccessible(true);
        String[] allowed={"","hello world","https://example.test/search?q=hello","normal URL draft","https://example.test/?page=2",
            "A quick message with punctuation.", "https://example.test/player?id=12345"};
        String[] denied={null,"https://example.test/?access_token=123","https://example.test/?token_name=abc",
            "https://example.test/?%74oken=abc","https://example.test/?%2574oken=abc","https://user:pass@example.test/",
            "https://example.test/#auth=xyz","https://example.test/?code=foo","123456","4242 4242 4242 4242",
            "https://example.test/?signature=abcd","https://example.test/?api_key=123","https://example.test/?session_id=abc",
            new String(new char[1001]).replace('\0','a')};
        for(String s:allowed)if(!Boolean.TRUE.equals(m.invoke(null,(Object)s)))throw new AssertionError("ordinary value rejected");
        for(String s:denied)if(!Boolean.FALSE.equals(m.invoke(null,(Object)s)))throw new AssertionError("unsafe value allowed");
        System.out.println("PASS "+(allowed.length+denied.length)+" native editor transfer eligibility checks (host policy only)");
    }
}
