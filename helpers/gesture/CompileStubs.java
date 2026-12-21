package com.kannova.app;
abstract class AirControl implements AirPad.Listener {
    native boolean hid();
    native void onScrollXY(float dx,float dy);
    native void op(String op);
}
