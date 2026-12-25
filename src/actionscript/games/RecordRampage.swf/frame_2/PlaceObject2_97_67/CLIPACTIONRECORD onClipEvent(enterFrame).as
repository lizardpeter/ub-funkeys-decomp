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
      _X = _root._xmouse;
      _Y = _root._ymouse;
   }
}
