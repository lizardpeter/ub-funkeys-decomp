onClipEvent(mouseMove){
   mytan = Math.atan((_parent.mcSight._x - 415) / (600 - _parent.mcSight._y));
   _rotation = mytan * 50;
   _global.t = Math.floor(_root._xmouse / 52) + 1;
   e = Math.floor(_root._ymouse / 120) + 1;
   gotoAndStop(_global.t);
}
