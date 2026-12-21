package com.kannova.app;
import java.util.Random;
final class AirCoordsTest {
    static void check(boolean ok) {if (!ok) throw new AssertionError();}
    public static void main(String[] args) {
        check(AirCoords.local(-1,1920,616)==308);
        check(AirCoords.local(1920,1920,616)==615);
        check(AirCoords.local(0,1920,616)==0);
        check(AirCoords.local(960,1920,944)==472);
        check(AirCoords.local(Float.NaN,1920,616)==308);
        check(AirCoords.local(Float.POSITIVE_INFINITY,1920,616)==308);
        check(AirCoords.local(540,0,111)==55.5f);
        check(AirCoords.local(540,1080,0)==0);
        Random rng=new Random(39);
        for(int i=0;i<20000;i++) {
            int a=100+rng.nextInt(8000), b=50+rng.nextInt(8000);
            float x=rng.nextFloat()*a;
            float local=AirCoords.local(x,a,b);
            check(local>=0 && local<=b-1);
            check(Math.abs(local/b - x/a)<=1.0001f/b);
            check(AirCoords.local(x+.5f,a,b)>=local);
        }
        System.out.println("PASS 8 Air pointer edge cases and 20,000 scaled coordinate samples");
    }
}
