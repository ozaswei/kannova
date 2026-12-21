package com.kannova.app;

final class AirCoords {
    private AirCoords(){}
    static float local(float value,int from,int to) {
        if (to<=1) return 0;
        if (from<=0 || !Float.isFinite(value) || value<0) return to*.5f;
        return Math.max(0,Math.min(to-1f,(value/from)*to));
    }
}
