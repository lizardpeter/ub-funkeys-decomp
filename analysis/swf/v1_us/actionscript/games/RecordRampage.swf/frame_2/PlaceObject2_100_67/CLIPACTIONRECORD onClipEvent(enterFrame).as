onClipEvent(enterFrame){
   if(_parent.ImPaused)
   {
      _visible = false;
      stopDrag();
      Mouse.show();
   }
   else
   {
      _visible = true;
      _X = _global.mySkeetShoot._xmouse;
      _Y = _global.mySkeetShoot._ymouse;
   }
}
