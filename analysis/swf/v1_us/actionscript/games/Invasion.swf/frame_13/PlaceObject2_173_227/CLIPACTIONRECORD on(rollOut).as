on(rollOut){
   if(!_parent.pausedPlay)
   {
      _parent.targetCursor._alpha = 0;
      Mouse.show();
      stopDrag();
   }
}
